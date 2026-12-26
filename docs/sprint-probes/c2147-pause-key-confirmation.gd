extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 g.start_level()
 g._process(1.0)
 key(KEY_P)
 assert(g.paused)
 var destination := "restart" if args[1] == "landscape" else "menu"
 g.request_discard(destination)
 var selected: Button = g.fresh_button if destination == "restart" else g.menu_button
 selected.grab_focus()
 var prompt: String = g.message.text
 var elapsed: float = g.elapsed
 var count: int = g.history.size()
 key(KEY_P)
 for i in range(5): await process_frame
 print("P shortcut: ", destination, " paused=", g.paused, " confirmation=", g.discard_pending, " elapsed=", g.elapsed)
 assert(g.running and g.elapsed == elapsed and g.level == 2 and g.pieces.size() == 2 and g.history.size() == count)
 assert(g.paused == after)
 if after: assert(g.discard_pending == destination and g.message.text == prompt and selected.has_focus())
 else: assert(g.discard_pending.is_empty())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2147-pause-key-confirmation-%s-%s.png" % [args[0],args[1]]) == OK)
 if after:
  key(KEY_ESCAPE)
  assert(g.paused and g.discard_pending.is_empty() and g.action.has_focus())
  key(KEY_P)
  assert(not g.paused and g.elapsed == elapsed)
  key(KEY_P)
  assert(g.paused and g.elapsed == elapsed)
 quit()

func key(code: Key):
 for pressed in [true, false]:
  var event := InputEventKey.new()
  event.keycode = code
  event.pressed = pressed
  root.push_input(event)
