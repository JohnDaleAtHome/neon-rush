extends SceneTree
# C2028: when the previous run IS the saved best, the pause and results cards
# printed the same comparison twice ("120 pts over best." then "120 pts over
# your last run."). One sentence is enough.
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
 g.history = [{"mode":"normal","score":4200,"distance":640,"treats":24,"seconds":95,"completed_at":"2026-12-25T22:10:00","outcome":"Classic run"}]
 g.mode="normal"
 g.start_level()
 g.spawn_time=9999.0
 for i in range(10): g._process(1.0/60.0)
 g.score=4320.0; g.distance=268.0; g.collected=9
 g.update_hud()
 g.toggle_pause()
 print(tag, ": pause: ", g.message.text.replace("\n"," | "))
 g.toggle_pause()
 g.finish_run("A tall block ended the run.")
 for i in range(3): await process_frame
 print(tag, ": results: ", g.message.text.replace("\n"," | "))
 quit()
