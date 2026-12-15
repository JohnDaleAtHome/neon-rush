extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = 19.5
 g.chain = 1
 g.chain_time = 5.0
 var item = g.box(Vector3.ONE, Vector3(0,0.5,-0.1), Color.WHITE)
 item.set_meta("kind", "orb")
 g.entities.append(item)
 g._process(0.025)
 var pops_after_pickup: Array = []
 for pop in g.score_pops: pops_after_pickup.append(pop.node.text)
 g.chain_time = 0.001
 g._process(0.025)
 var pops_after_loss: Array = []
 for pop in g.score_pops: pops_after_loss.append(pop.node.text)
 print("CHAIN LOSS POP: pickup=",pops_after_pickup," loss=",pops_after_loss," chain=",g.chain," feedback=",g.pickup_feedback)
 var ok: bool = pops_after_pickup == ["GO!", "+50", "1 MORE!"] and pops_after_loss == ["GO!", "+50", "SO CLOSE!"] and g.chain == 0 and g.pickup_feedback == "SO CLOSE! CHAIN LOST"
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
