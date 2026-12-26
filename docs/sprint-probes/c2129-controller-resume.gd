extends SceneTree
func _init(): call_deferred("run")
func pad(button: JoyButton, down := true):
 var event := InputEventJoypadButton.new()
 event.button_index = button
 event.pressed = down
 root.push_input(event)
func start():
 pad(JOY_BUTTON_START)
 pad(JOY_BUTTON_START, false)
func shot(args, state):
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2129-controller-resume-%s-%s-%s.png" % [args[0],args[1],state]) == OK)
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 for i in range(42): g._process(1.0 / 60.0)
 var meters: float = g.distance
 g.pause_button.grab_focus()
 start()
 assert(g.paused)
 g.open_settings()
 start()
 assert(g.paused and g.popup_stack.size() == 1 and g.distance == meters)
 g.popup_stack.back().queue_free()
 await process_frame
 g.request_discard("restart")
 start()
 assert(g.paused and g.discard_pending == "restart" and g.distance == meters)
 g.on_action()
 assert(not g.paused and g.discard_pending.is_empty())
 start()
 assert(g.paused and g.discard_pending.is_empty())
 g.fresh_button.grab_focus()
 await shot(args, "paused")
 pad(JOY_BUTTON_START, false)
 assert(g.paused)
 start()
 var focused = root.gui_get_focus_owner()
 print("Start again: paused=", g.paused, " distance=", g.distance, " focus=", focused.text if focused else "none")
 assert(g.paused != after and g.distance == meters)
 assert(g.pause_button.has_focus() if after else g.fresh_button.has_focus())
 await shot(args, "second-start")
 if after:
  pad(JOY_BUTTON_DPAD_RIGHT)
  pad(JOY_BUTTON_DPAD_RIGHT, false)
  g._process(1.0 / 60.0)
  assert(g.lane == 2 and g.distance > meters)
 g.return_menu()
 g.open_settings()
 var help = load("res://scripts/visuals/how_to_play.gd").open(g)
 await process_frame
 help.get_parent().scroll_vertical = 125
 await shot(args, "guide")
 quit()
