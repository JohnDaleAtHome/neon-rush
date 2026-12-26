extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var classic := args[1] == "portrait"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.motion_system = false
 g.options.motion = false
 g.options.sound = false
 g.options.light = not classic
 g.mode = "normal" if classic else "chase"
 var best := 1234 if classic else 3456
 var shown := "1,234" if classic else "3,456"
 g.stats[g.mode] = {"best": best, "distance": 312, "treats": 12, "seconds": 31, "runs": 2}
 g.start_level()
 g.apply_options()
 g.spawn_time = 999.0
 g.distance = 312.0
 g.elapsed = 30.0
 g.score = best - 30
 g.update_hud()
 assert(("Best %s pts - 312m" % shown) in g.hud.text)
 for i in range(16):
  g._process(0.016)
  if int(g.distance) > 312: break
 assert(int(g.distance) == 313 and int(g.score) < best and g.stats[g.mode].distance == 312)
 var expected := "Distance record · Best " + shown + (" pts" if after else "")
 assert(g.hud.text.split("\n")[2] == expected, g.hud.text)
 print("Distance HUD: ", expected, "; live distance=", int(g.distance), "; live score=", int(g.score))
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2183-distance-record-score-unit-%s-%s.png" % [args[0], args[1]]) == OK)
 g.finish_run("A hit ended the run.")
 assert(g.stats[g.mode].distance == 313 and g.stats[g.mode].best == best and g.stats[g.mode].runs == 3)
 print("Distance save: ", g.stats[g.mode].distance, "m; best score still ", best)
 quit()
