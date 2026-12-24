extends SceneTree
func _init(): call_deferred("run")
func run() -> void:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.light = true
 g.options.motion = false
 g.options.motion_system = false
 g.start_level()
 g.stop_audio()
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
 assert(g.running and g.paused)
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 assert(g.running and g.paused)
 g.open_settings()
 for i in range(3): await process_frame
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 assert(g.popup_stack.size() == 2)
 assert(("Escape closes one popup at a time" in list.get_child(3).text) == (args[1] == "after"))
 var sc := list.get_parent() as ScrollContainer
 if args[0].contains("844x390"): sc.scroll_vertical = 22
 for i in range(5): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 var escape := InputEventKey.new()
 escape.keycode = KEY_ESCAPE
 escape.pressed = true
 for n in [1,0]:
  g._unhandled_key_input(escape)
  for i in range(3): await process_frame
  assert(g.popup_stack.size() == n and g.paused)
 g._unhandled_key_input(escape)
 assert(g.running and not g.paused)
 print("VERIFIED focus return does not resume; first two Escape presses close Help and Settings in order; third resumes")
 quit()
