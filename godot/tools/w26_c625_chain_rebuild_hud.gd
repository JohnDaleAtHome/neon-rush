extends SceneTree
func _init(): call_deferred("run")
func add_treat(g):
 var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
 item.set_meta("kind","orb")
 g.entities.append(item)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.reduced_motion = true
 g.options.sound = false
 g.start_level()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = 19.5
 g.chain = 2
 g.chain_time = 0.01
 g._process(0.025)
 var loss: String = g.status_label.text
 add_treat(g)
 g._process(0.025)
 var first: String = g.status_label.text
 add_treat(g)
 g._process(0.025)
 var second: String = g.status_label.text
 print("REBUILT CHAIN HUD: loss=",loss," first=",first," second=",second," treats=",g.collected," chain=",g.chain)
 var ok: bool = loss == "SO CLOSE! CHAIN LOST" and first == loss and second == "CHAIN 2 / 3 - 4.0s" and g.collected == 2 and g.chain == 2
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
