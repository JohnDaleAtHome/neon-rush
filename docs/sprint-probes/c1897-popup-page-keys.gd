extends SceneTree
func _init(): call_deferred("run")
func key(k: int) -> void:
 var e := InputEventKey.new(); e.keycode = k; e.physical_keycode = k; e.pressed = true
 root.push_input(e)
 var r := InputEventKey.new(); r.keycode = k; r.physical_keycode = k; r.pressed = false
 root.push_input(r)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = true; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
 var help = load("res://scripts/visuals/how_to_play.gd")
 help.open(g)
 for i in range(6): await process_frame
 var scroll: ScrollContainer = null
 for c in g.popup_stack.back().get_children():
  if c is ScrollContainer: scroll = c
 print("POPUPS=", g.popup_stack.size(), " scroll=", scroll != null, " range=", scroll.get_v_scroll_bar().max_value - scroll.get_v_scroll_bar().page)
 print("FOCUS=", root.gui_get_focus_owner())
 for pair in [["PAGEDOWN", KEY_PAGEDOWN], ["PAGEDOWN2", KEY_PAGEDOWN], ["END", KEY_END], ["HOME", KEY_HOME]]:
  var before = scroll.scroll_vertical
  key(pair[1])
  for i in range(3): await process_frame
  print(pair[0], " ", before, " -> ", scroll.scroll_vertical)
 quit()
