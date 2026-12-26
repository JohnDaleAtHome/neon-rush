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
 g.mode = "story"
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.start_level()
 g.save_checkpoint()
 g.elapsed = g.STORY_DURATIONS[3] - 0.005
 g._process(1.0 / 60.0)
 var after := args[0] == "after"
 assert(g.pending_advance and not g.running and g.pieces.size() == 3)
 assert(g.action.text == "SPEAK KINDLY TO THE TURTLE" and g.action.has_focus())
 assert(("Center lane is clear. Pearl saves at the exit." in g.message.text) == after)
 print("Turtle preview: ", g.message.text.replace("\n", " / "))
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(is_equal_approx(g.panel.modulate.a, 1.0))
 assert(root.get_texture().get_image().save_png("/downloads/c2141-turtle-exit-preview-%s-%s.png" % [args[0],args[1]]) == OK)
 g.on_action()
 assert(g.playable_sea_exit() and g.lane == 1 and g.pieces.size() == 3)
 for i in range(295): g._process(1.0 / 60.0)
 assert(g.level == 3 and g.pieces.size() == 3 and g.hearts == 3)
 for i in range(10): g._process(1.0 / 60.0)
 assert(g.level == 4 and g.pieces.size() == 4 and g.pieces[-1] == "Tide Pearl")
 g.load_checkpoint()
 assert(g.level == 4 and g.pieces.size() == 4)
 print("Turtle crossing: same three pieces before exit, four after; checkpoint reloaded at level ", g.level + 1)
 quit()
