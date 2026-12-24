extends SceneTree
func _init(): call_deferred("run")
func near(g, x):
 var h = g.box(Vector3.ONE, Vector3(x,0,0), Color.WHITE)
 h.set_meta("kind","tall")
 g.entities.append(h)
 g._process(0.08)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 near(g, 1.4)
 var first: float = g.pickup_feedback_time
 var first_text: String = g.pickup_feedback
 near(g, 1.4)
 print("FIRST=", first, " '", first_text, "'  SECOND=", g.pickup_feedback_time, " '", g.pickup_feedback, "'")
 print("LONGER=", g.pickup_feedback_time > first)
 quit()
