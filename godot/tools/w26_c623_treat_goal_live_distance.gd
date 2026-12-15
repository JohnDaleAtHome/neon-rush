extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = false
 g.options.reduced_motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 243.9
 g.dist_mark = 2
 g.speed = 19.5
 g.collected = 9
 var item = g.box(Vector3.ONE, Vector3(0,0.8,-0.1), Color.WHITE)
 item.set_meta("kind", "orb")
 g.entities.append(item)
 g._process(0.025)
 var first: String = g.status_label.text
 var first_time: float = g.pickup_feedback_time
 for i in range(5): g._process(0.025)
 var later: String = g.status_label.text
 var timer_kept: bool = g.pickup_feedback_time < first_time
 for i in range(12): g._process(0.025)
 var done: String = g.status_label.text
 print("LIVE TREAT GOAL HUD: first=",first," later=",later," done=",done," gold=",g.run_goal," timer_kept=",timer_kept)
 var ok: bool = first == "10 TREATS DONE - 6M TO GO" and later == "10 TREATS DONE - 4M TO GO" and not done.begins_with("10 TREATS DONE - ") and g.run_goal and timer_kept
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
