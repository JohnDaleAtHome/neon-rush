extends SceneTree
func _init(): call_deferred("run")
func clear_run(g, seconds: float) -> void:
 g.mode = "mission"
 g.start_level()
 g.set_process(false)
 g.mission_phase = 2
 g.boss_hp = 0
 g.elapsed = seconds
 g.finish_run("The Guardian's lights went out.")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.stats.erase("mission")
 clear_run(g, 95.0)
 print("RUN1 card ", g.message.text.replace("\n", " / "))
 print("RUN1 saved ", g.stats.mission.get("fastest", -1))
 clear_run(g, 130.0)
 print("RUN2 card ", g.message.text.replace("\n", " / "))
 print("RUN2 saved ", g.stats.mission.get("fastest", -1))
 clear_run(g, 80.0)
 print("RUN3 card ", g.message.text.replace("\n", " / "))
 print("RUN3 saved ", g.stats.mission.get("fastest", -1))
 print("RECORDS ", g.mode_records_text("mission", g.stats.mission).replace("\n", " / "))
 quit()
