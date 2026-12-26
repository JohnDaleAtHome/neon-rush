extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var live := args[1] == "portrait"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.buttons = live
 g.mode = "story"
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.start_level()
 g.save_checkpoint()
 g.elapsed = g.STORY_DURATIONS[3] - 0.005
 g._process(1.0 / 60.0)
 assert(g.pending_advance and g.action.text == "SPEAK KINDLY TO THE TURTLE")
 g.on_action()
 assert(g.playable_sea_exit())
 g.input_action(-1)
 for i in range(126): g._process(1.0 / 60.0)
 assert(g.playable_sea_exit() and g.lane == 0 and g.hearts == 3 and absf(g.player.position.x - g.LANES[0]) < 0.02)
 g.input_action(1)
 g._process(1.0 / 60.0)
 assert(g.lane == 1 and absf(g.player.position.x) > 1.2)
 var x: float = g.player.position.x
 var time: float = g.unlock_time
 assert(g.progress_label.text.ends_with("MOVING TO CENTER" if after else "PEARL SAVES AT EXIT"), g.progress_label.text)
 print("Sea route: ", g.progress_label.text, "; runner x=", x)
 if live: await capture(args)
 g.toggle_pause()
 assert(("Moving to center" if after else "Center lane clear") in g.message.text and "Pearl saves at the exit." in g.message.text)
 g._process(0.5)
 assert(g.unlock_time == time and g.player.position.x == x and g.pieces.size() == 3)
 if not live: await capture(args)
 g.request_discard("restart")
 assert(g.message.text.ends_with("Keep Run: finish moving to center." if after else "Keep Run: stay in the center."), g.message.text)
 g.on_action()
 for i in range(24): g._process(1.0 / 60.0)
 assert(g.progress_label.text.ends_with("PEARL SAVES AT EXIT") and g.hearts == 3)
 for i in range(190):
  if not g.playable_sea_exit(): break
  g._process(1.0 / 60.0)
 assert(g.level == 4 and g.pieces.size() == 4 and g.stats.story.runs == 1)
 print("Sea route: same clear, hearts and saved Pearl.")
 quit()
func capture(args: PackedStringArray) -> void:
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2181-sea-return-to-center-%s-%s.png" % [args[0],args[1]]) == OK)
