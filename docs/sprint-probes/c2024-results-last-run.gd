extends SceneTree
# C2024: the pause card names the gap to the previous run of the mode; the
# results card should say the same thing when the run ends.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=true; g.options.stars=false
 g.stats["normal"] = {"best": 4200, "distance": 640, "treats": 24, "runs": 12, "seconds": 950}
 g.history = [{"mode":"normal","score":1110,"distance":210,"treats":7,"seconds":80,"completed_at":"2026-12-25T22:10:00","outcome":"Classic run"}]
 g.mode="normal"
 g.start_level()
 g.spawn_time=9999.0
 for i in range(10): g._process(1.0/60.0)
 g.score=1234.0; g.distance=268.0; g.collected=9
 g.finish_run("A tall block ended the run.")
 for i in range(4): await process_frame
 print(tag, ": results card: ", g.message.text.replace("\n"," | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2024-results-last-run-%s.png" % tag) == OK)
 quit()
