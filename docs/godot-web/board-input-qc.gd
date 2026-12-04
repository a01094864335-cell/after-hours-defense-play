extends SceneTree
var failures=[]
func _initialize():call_deferred("run")
func run():
 await process_frame
 var game=root.get_node("Game");game.test_mode=true;game.meta=game.fresh_meta();game.meta.tutorialComplete=true;game.meta.prologueComplete=true
 print("DEFAULT_EMULATE=",Input.emulate_mouse_from_touch)
 var ui=load("res://scenes/main.tscn").instantiate();root.add_child(ui)
 await process_frame
 ui.start_battle();ui.close_popup();ui.first_shift=null
 await process_frame
 var b=ui.battle;b.set_process(false);b.teaching=false;b.tutorial_mode=false;b.lesson={};b.paused=false
 for touch_id in [-1,0,7,41]:
  var touch=touch_id>=0
  b.board[0]=b.unit("gobi",1);b.board[1]=b.unit("gobi",1);b.selected=-1;b.guaranteed_merge=1
  for i in [0,1]:
   var at=root.get_final_transform()*b.get_global_transform()*b.cell_center(i)
   for down in [true,false]:
    if touch:
     var e=InputEventScreenTouch.new();e.index=touch_id;e.pressed=down;e.position=at;Input.parse_input_event(e)
    else:
     var e=InputEventMouseButton.new();e.button_index=MOUSE_BUTTON_LEFT;e.pressed=down;e.position=at;Input.parse_input_event(e)
    await process_frame
   print("BOARD_INPUT touch=",touch," slot=",i," selected=",b.selected," press=",b.press_cell)
  print("BOARD_MERGED id=",touch_id," result=",b.board[0]==null)
  if b.board[0]!=null:failures.append("tap-"+str(touch_id))
 for touch_id in [-1,0,7,41]:
  var touch=touch_id>=0
  b.board[0]=b.unit("gobi",1);b.board[1]=b.unit("gobi",1);b.selected=-1;b.guaranteed_merge=1
  var a=root.get_final_transform()*b.get_global_transform()*b.cell_center(0)
  var z=root.get_final_transform()*b.get_global_transform()*b.cell_center(1)
  if touch:
   var e=InputEventScreenTouch.new();e.index=touch_id;e.pressed=true;e.position=a;Input.parse_input_event(e)
   await process_frame
   var m=InputEventScreenDrag.new();m.index=touch_id;m.position=z;m.relative=z-a;Input.parse_input_event(m)
   await process_frame
   e=InputEventScreenTouch.new();e.index=touch_id;e.pressed=false;e.position=z;Input.parse_input_event(e)
  else:
   var e=InputEventMouseButton.new();e.button_index=MOUSE_BUTTON_LEFT;e.pressed=true;e.position=a;Input.parse_input_event(e)
   await process_frame
   var m=InputEventMouseMotion.new();m.position=z;m.relative=z-a;m.button_mask=MOUSE_BUTTON_MASK_LEFT;Input.parse_input_event(m)
   await process_frame
   e=InputEventMouseButton.new();e.button_index=MOUSE_BUTTON_LEFT;e.pressed=false;e.position=z;Input.parse_input_event(e)
  await process_frame
  print("BOARD_DRAG id=",touch_id," result=",b.board[0]==null)
  if b.board[0]!=null:failures.append("drag-"+str(touch_id))
 ui.queue_free()
 await process_frame
 print("BOARD_FAILURES=",failures)
 quit(0 if failures.is_empty() else 1)
