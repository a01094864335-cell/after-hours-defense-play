extends SceneTree
var ui
var failures=[]
func _initialize():call_deferred("run")
func scroll_node(n):
 if n is ScrollContainer:return n
 for c in n.get_children():
  var found=scroll_node(c)
  if found:return found
 return null
func swipe(sc,index):
 var start=root.get_final_transform()*(sc.global_position+Vector2(sc.size.x*.5,sc.size.y*.8))
 var before=sc.scroll_vertical
 var e=InputEventScreenTouch.new();e.index=index;e.pressed=true;e.position=start;Input.parse_input_event(e)
 await process_frame
 for i in range(1,7):
  var m=InputEventScreenDrag.new();m.index=index;m.position=start-Vector2(0,i*20);m.relative=Vector2(0,-20);Input.parse_input_event(m)
  await process_frame
 e=InputEventScreenTouch.new();e.index=index;e.pressed=false;e.position=start-Vector2(0,120);Input.parse_input_event(e)
 await process_frame
 print("SCROLL ",ui.current_screen," finger=",index," before=",before," after=",sc.scroll_vertical)
 if sc.scroll_vertical<=before:failures.append(ui.current_screen+str(index))
func run():
 await process_frame
 var game=root.get_node("Game");game.test_mode=true;game.meta=game.fresh_meta();game.meta.tutorialComplete=true;game.meta.prologueComplete=true
 root.size=Vector2i(390,690)
 Input.emulate_touch_from_mouse=true
 ui=load("res://scenes/main.tscn").instantiate();root.add_child(ui)
 await process_frame
 for index in [0,7]:
  for screen in ["items","roster","archive"]:
   if screen=="items":ui.show_shop(true)
   elif screen=="roster":ui.show_roster()
   else:ui.show_archive()
   await process_frame
   await process_frame
   await swipe(scroll_node(ui.page),index)
 print("SCROLL_FAILURES=",failures)
 ui.queue_free();await process_frame
 quit(0 if failures.is_empty() else 1)
