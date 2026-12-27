extends SceneTree
func _init(): call_deferred("run")
func dodge(g, count: int) -> void:
 for i in range(count):
  var hz: Node3D = g.box(Vector3.ONE, Vector3(1.4, 0, 0), Color.WHITE)
  hz.set_meta("kind", "tall")
  g.entities.append(hz)
  g._process(0.08)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.mode = "normal"
 g.stats.erase("normal")
 g.start_level()
 g.spawn_time = 999
 print("RUN1 record ", g.best_near_miss_record)
 dodge(g, 2)
 print("RUN1 after2 feedback ", g.pickup_feedback, " announced ", g.streak_record_announced)
 dodge(g, 1)
 print("RUN1 after3 feedback ", g.pickup_feedback, " streak ", g.near_miss_streak)
 dodge(g, 1)
 print("RUN1 after4 feedback ", g.pickup_feedback, " streak ", g.near_miss_streak)
 g.finish_run("A tall block took your last heart.")
 print("RUN1 saved ", g.stats.normal.get("near_best", -1))
 print("RUN1 card_has_bestyet ", "best yet" in g.message.text, " last ", g.message.text.split("\n")[-1])
 g.start_level()
 g.spawn_time = 999
 print("RUN2 record ", g.best_near_miss_record)
 dodge(g, 2)
 print("RUN2 after2 feedback ", g.pickup_feedback)
 dodge(g, 3)
 print("RUN2 after5 feedback ", g.pickup_feedback, " streak ", g.near_miss_streak)
 g.finish_run("A tall block took your last heart.")
 print("RUN2 saved ", g.stats.normal.get("near_best", -1), " card_has_bestyet ", "best yet" in g.message.text)
 g.start_level()
 g.spawn_time = 999
 print("RUN3 record ", g.best_near_miss_record)
 dodge(g, 3)
 print("RUN3 after3 feedback ", g.pickup_feedback, " announced ", g.streak_record_announced)
 g.finish_run("A tall block took your last heart.")
 print("RUN3 saved ", g.stats.normal.get("near_best", -1), " card_has_bestyet ", "best yet" in g.message.text)
 print("RECORDS ", g.mode_records_text("normal", g.stats.normal).replace("\n", " / "))
 quit()
