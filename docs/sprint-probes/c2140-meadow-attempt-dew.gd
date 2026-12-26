extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.buttons = args[1] == "portrait"
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.start_level()
 g.dew = 5
 g.guard = 0.0
 g.hearts = 1
 g.elapsed = 9.0
 g.last_hit_kind = "low"
 g.hurt()
 assert(not g.running and g.action.text == "RETRY CHECKPOINT" and g.pieces.is_empty())
 var expected := "Dew drops: 5 of 6. Retry starts at 0." if args[0] == "after" else "Neon Meadow restarts: 6 dew to the vial."
 assert(expected in g.message.text and "Hay bale:" in g.message.text, g.message.text)
 print("Meadow retry: ", g.message.text.replace("\n", " / "))
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(g.action.has_focus() and is_equal_approx(g.panel.modulate.a, 1.0))
 assert(root.get_texture().get_image().save_png("/downloads/c2140-meadow-attempt-dew-%s-%s.png" % [args[0],args[1]]) == OK)
 g.on_action()
 assert(g.running and g.level == 0 and g.dew == 0 and g.pieces.is_empty())
 print("Actual retry: ", g.dew, " dew, ", g.pieces.size(), " pieces")
 quit()
