extends SceneTree

var game
var ui
var checks=0
var failures=[]
var screens=[]
func _initialize():call_deferred("run")
func expect(value: bool,label: String):
	checks+=1
	if not value:failures.append(label);push_error(label)
func wait_frame():
	await process_frame
	await process_frame
func find_node(owner_: Node, pred: Callable):
	if not is_instance_valid(owner_):return null
	if pred.call(owner_):return owner_
	for child in owner_.get_children():
		var found=find_node(child,pred)
		if found:return found
	return null
func btn(owner_: Node, key: String):
	var direct=find_node(owner_,func(n):return n is Button and n.text==key)
	return direct if direct else find_node(owner_,func(n):return n is Button and (n.tooltip_text==key or n.accessibility_name==key))
func tap(owner_: Node,text: String):
	var b=btn(owner_,text)
	expect(is_instance_valid(b) and not b.disabled,"Available action: "+text)
	if b and not b.disabled:b.pressed.emit()
func capture(key: String):
	screens.append(key)
	await wait_frame()
	if DisplayServer.get_name()!="headless":
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://qa/comic-ui/qc-"+key+".png")
func run():
	await process_frame
	game=root.get_node("Game")
	if game==null:quit(1);return
	game.test_mode=true
	game.meta=game.fresh_meta()
	game.meta.coins=2000;game.meta.recruitPoints=10
	game.meta.tutorialComplete=true;game.meta.prologueComplete=true
	ui=load("res://scenes/main.tscn").instantiate()
	root.add_child(ui)
	await wait_frame()
	await capture("lobby")
	tap(ui.page,"설정");await capture("settings")
	tap(ui.modal,"효과음  켜짐");expect(not game.meta.sound,"Sound preference persisted")
	tap(ui.modal,"음악  켜짐");expect(not game.meta.music,"Music preference persisted")
	tap(ui.modal,"저장 데이터 내보내기");await capture("export")
	var export_field=find_node(ui.modal,func(n):return n is TextEdit)
	var backup=export_field.text
	expect(JSON.parse_string(backup).coins==2000 and not export_field.editable,"Export exposes readable backup")
	tap(ui.modal,"닫기");tap(ui.modal,"웹 저장 데이터 가져오기");await capture("import")
	var input=find_node(ui.modal,func(n):return n is TextEdit)
	input.text='{"coins":1,"staff":[],"deck":[],"owned":[],"training":[]}'
	tap(ui.modal,"가져오기");expect(game.meta.coins==2000 and is_instance_valid(ui.modal),"Malformed save rejected without replacement")
	input.text=backup;tap(ui.modal,"가져오기");expect(ui.current_screen=="lobby" and game.meta.coins==2000,"Valid export roundtrip preserves wallet")
	tap(ui.page,"직원 도감");expect(ui.current_screen=="roster","Staff catalog navigable");await capture("roster")
	tap(ui.page,"지원 영웅");await capture("support-roster")
	ui.show_record("gobi");await capture("record")
	tap(ui.page,"편성 해제");expect(game.meta.deck.size()==4,"Can remove staff")
	tap(ui.page,"근무 명단에 추가");expect(game.meta.deck.size()==5,"Can prepare legal deck")
	ui.show_record("merc-banchang");await capture("support-record")
	tap(ui.page,"지정 채용 · 10 포인트 (10/10)");expect(game.owned("merc-banchang") and game.meta.recruitPoints==0,"Target hiring charges once")
	tap(ui.page,"지원 영웅 선택");expect(game.meta.equipped=="banchang","Support equipped")
	ui.show_lobby();tap(ui.page,"훈련소");await capture("training")
	var price=game.training_cost(1);var before=game.meta.coins
	tap(ui.page,"함께 훈련 · %d 코인"%price)
	expect(game.meta.training.staff==2 and game.meta.coins==before-price,"Staff training charges matching price")
	tap(ui.page,"지원 훈련");await capture("support-training")
	tap(ui.page,"함께 훈련 · %d 코인"%price);expect(game.meta.training.merc==2,"Support training moves only support")
	tap(ui.page,"상점");await capture("shop")
	tap(ui.page,"확률 · 보장 규칙 ›");await capture("rates");tap(ui.modal,"알겠어요")
	before=game.meta.coins
	tap(ui.page,"120 코인 · 열기");expect(ui.opening and game.meta.coins==before-120,"Pack charges exactly once")
	await capture("pack")
	tap(ui.modal,"닫기");expect(ui.opening and is_instance_valid(ui.modal),"Cannot lose paid pack by dismissing during opening")
	tap(ui.modal,"바로 확인");await capture("pack-result")
	expect(not ui.opening,"Result shown")
	tap(ui.modal,"확인")
	if ui.current_screen=="story":tap(ui.page,"닫기")
	expect(ui.current_screen=="shop","Recruit exits to shop")
	tap(ui.page,"아이템");await capture("items-shop")
	price=game.content.items.grade.price;before=game.meta.coins
	tap(ui.page,"%d 코인"%price)
	expect(game.meta.items.grade==1 and game.meta.coins==before-price,"Item purchase receipt correct")
	ui.show_lobby();tap(ui.page,"이야기");await capture("archive")
	ui.start_battle();await wait_frame()
	expect(ui.battle.run_support=="banchang","Support carried into start")
	for i in range(5):expect(ui.battle.summon(),"Real summon %d"%i)
	ui.battle.speed=2
	ui._notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	await wait_frame()
	expect(is_instance_valid(ui.modal) and ui.battle.paused and game.has_run(),"Tab blur saves and presents visible pause")
	await capture("pause")
	tap(ui.modal,"저장하고 당직실로");expect(ui.current_screen=="lobby","Save then leave")
	tap(ui.page,"당직 준비");await capture("new-shift-confirm")
	expect(is_instance_valid(ui.modal),"Existing run prompts before new start")
	tap(ui.modal,"저장된 당직 이어하기")
	expect(ui.battle.summons==5 and ui.battle.wave==1 and ui.battle.speed==2,"Run resumes exact board and speed")
	ui.battle.item_mode="grade";ui.battle.save_run()
	var snapshot=game.read_run()
	expect(snapshot.item_mode=="grade","Pending merge card is persisted")
	ui.battle.board[0]=ui.battle.unit("gobi",5);ui.battle.board[1]=ui.battle.unit("gobi",5)
	expect(ui.battle.merge(0,1,1) and game.meta.items.grade==0,"Merge card debits once at use")
	ui.battle.board[0]=ui.battle.unit("gobi",1);ui.battle.board[2]=ui.battle.unit("gobi",1);ui.battle.sp=250
	ui.show_equipment();await capture("equipment");tap(ui.modal,"계속")
	ui.show_items();await capture("items");tap(ui.modal,"닫기")
	for i in range(15):expect(ui.battle.hit_cell(ui.battle.cell_center(i))==i,"Board touch target %d"%i)
	ui.battle.wave=5;ui.battle.prepare_reward()
	await create_timer(2.8).timeout
	await capture("roulette")
	var wave=ui.battle.wave;tap(ui.modal,"보상 받기")
	expect(not ui.battle.reward_pending and ui.battle.wave==wave+1,"Reward advances exactly one wave")
	ui.battle.kills=31;ui.battle.boss_kills=1;before=game.meta.coins
	ui.battle.finish_run()
	ui.battle.finish_run()
	await capture("result")
	expect(game.meta.coins==before+8 and not game.has_run(),"Settlement once and old active save removed")
	expect(game.meta.coins==before+8,"Settlement idempotent")
	tap(ui.page,"당직실로");expect(ui.current_screen=="lobby","Result returns to lobby")
	game.test_files[game.RUN_PATH]={"board":77}
	tap(ui.page,"당직 준비");tap(ui.modal,"저장된 당직 이어하기")
	expect(ui.current_screen=="lobby" and game.has_run(),"Corrupt run returns safely without deleting original")
	game.remove_run()
	# Deterministic economy and settlement regression, repeated from each new run.
	for i in range(10):
		var starting=500+i*40
		game.meta=game.fresh_meta();game.meta.coins=starting
		expect(game.buy_item("grade"),"Repeated item purchase")
		expect(game.train("staff"),"Repeated training")
		var run=load("res://scripts/comic_battle.gd").new()
		root.add_child(run)
		for j in range(5):expect(run.summon(),"Repeated summon")
		var copy=run.snapshot().duplicate(true);run.sp=-1
		expect(run.apply_snapshot(copy) and run.wave==1 and run.sp==copy.sp,"Repeated battle round-trip")
		run.kills=20;run.finish_run();var settled=game.meta.coins;run.finish_run()
		expect(game.meta.coins==settled and not game.has_run(),"Repeated identical settlement blocked")
		run.queue_free()
		await wait_frame()
	ui.queue_free()
	await wait_frame()
	print("E2E_QC ",JSON.stringify({"checks":checks,"failures":failures,"screenCount":screens.size(),"screens":screens}))
	quit(0 if failures.is_empty() else 1)
