extends SceneTree

var game
var ui
var checks=0
var failed=false

func _initialize():
	call_deferred("run")

func verify(ok: bool, description: String):
	checks+=1
	if not ok:
		failed=true
		push_error("PROLOGUE TEST: "+description)

func frame():
	await process_frame
	await process_frame

func find_btn(n: Node, text: String) -> Button:
	for child in n.get_children():
		if child is Button and child.text==text:
			return child
		var nested=find_btn(child,text)
		if nested:return nested
	return null

func tap(n: Node, text: String) -> bool:
	var btn=find_btn(n,text)
	if not btn or btn.disabled:
		verify(false,"Button unavailable: "+text)
		return false
	btn.pressed.emit()
	return true

func run():
	await process_frame
	game=root.get_node("Game")
	game.test_mode=true
	game.meta=game.fresh_meta()
	ui=load("res://scenes/main.tscn").instantiate()
	root.add_child(ui)
	await frame()
	ui.prepare_shift()
	await frame()
	verify(ui.guided_prologue and ui.story_page==0 and ui.story_data.size()==4,"fresh starts 1/4")
	verify(find_btn(ui.page,"1/4")==null,"counter is not interactive")
	verify(not "first-shift" in game.meta.stories and game.meta.coins==0,"no early unlock or reward")
	for i in range(4):
		verify(game.texture(ui.story_data[i].image)!=null,"panel art "+str(i+1))
	tap(ui.page,"다음 ›")
	tap(ui.page,"다음 ›")
	verify(ui.story_page==2 and game.meta.prologuePage==2,"panel changes committed")
	tap(ui.page,"닫기")
	verify(ui.current_screen=="lobby","close goes to lobby, never battle")
	ui.prepare_shift()
	verify(ui.story_page==2,"reopens at saved panel")
	tap(ui.page,"‹ 이전")
	verify(ui.story_page==1 and game.meta.prologuePage==1,"previous updates bookmark")
	# An old save may have recorded the reward just by opening.
	game.meta.stories=["first-shift"]
	game.meta.coins=8
	ui.finish_story()
	verify(ui.current_screen=="story","finish before last is rejected")
	tap(ui.page,"다음 ›")
	tap(ui.page,"다음 ›")
	tap(ui.page,"전투 시작")
	await frame()
	verify(ui.current_screen=="battle" and game.meta.prologueComplete and game.meta.coins==8,"legacy early reward is not duplicated")
	verify(ui.tutorial_step==0 and ui.battle.paused,"welcome tutorial")
	tap(ui.modal,"계속하기")
	tap(ui.modal,"계속하기")
	for i in range(5):verify(ui.battle.summon(),"summon "+str(i+1))
	await frame()
	verify(ui.tutorial_step==3 and is_instance_valid(ui.modal),"five summons reach merge lesson")
	tap(ui.modal,"계속하기")
	verify(not ui.battle.merge(1,0) and not ui.battle.paused,"wrong direction does not consume merge")
	verify(ui.battle.merge(0,1),"guided merge succeeds")
	await create_timer(.75).timeout
	tap(ui.modal,"계속하기")
	tap(ui.modal,"계속하기")
	verify(not ui.battle.merge(0,1),"guided merge fails as planned")
	await create_timer(.75).timeout
	tap(ui.modal,"계속하기")
	tap(ui.modal,"계속하기")
	verify(game.meta.tutorialComplete and not ui.battle.teaching and not ui.battle.paused,"tutorial releases real battle")
	var saved_battle=ui.battle
	game.meta.tutorialComplete=false
	saved_battle.summons=3
	ui.begin_shift_tutorial()
	verify(ui.tutorial_step==2 and not ui.battle.paused,"resume 3/5 continues summons")
	saved_battle.summons=5
	ui.begin_shift_tutorial()
	await frame()
	verify(ui.tutorial_step==3 and is_instance_valid(ui.modal),"resume 5/5 shows merge coach")
	ui.close_popup()
	game.meta.tutorialComplete=true
	game.remove_run()
	ui.show_lobby()
	ui.prepare_shift()
	verify(not ui.guided_prologue and ui.story_page==0,"existing tutorial-complete saves retain random story path")
	ui.show_lobby()
	game.meta=game.fresh_meta()
	ui.prepare_shift()
	for i in range(3):tap(ui.page,"다음 ›")
	tap(ui.page,"전투 시작")
	verify(game.meta.coins==5 and game.meta.stories==["first-shift"],"fresh completion unlocks and awards five coins once")
	ui.queue_free()
	await frame()
	print("DEFENSE PROLOGUE CHECKS ",checks," failed=",failed)
	quit(1 if failed else 0)
