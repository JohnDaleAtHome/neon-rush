extends SceneTree
func _init(): call_deferred("run")
func add_treat(g):
 var item = g.box(Vector3.ONE, Vector3(0,0.8,-0.1), Color.WHITE)
 item.set_meta("kind", "orb")
 g.entities.append(item)
func frame(g, initial: int, same_frame: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 249.9
 g.dist_mark = 2
 g.collected = initial
 if same_frame: add_treat(g)
 g._process(0.025)
 var first: String = g.status_label.text
 if not same_frame:
  add_treat(g)
  g._process(0.025)
 return [first,g.status_label.text,g.collected,g.dist_goal_announced]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.reduced_motion = true
 g.options.sound = false
 var together := frame(g,6,true)
 var after := frame(g,6,false)
 var complete := frame(g,9,true)
 print("LIVE DISTANCE GOAL HUD: together=",together," after=",after," complete=",complete)
 var ok := together == ["250M DONE - 3 TREATS TO GO","250M DONE - 3 TREATS TO GO",7,true] and after == ["250M DONE - 4 TREATS TO GO","250M DONE - 3 TREATS TO GO",7,true] and complete == ["CHAIN 1 / 3 - 4.0s","CHAIN 1 / 3 - 4.0s",10,true]
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
