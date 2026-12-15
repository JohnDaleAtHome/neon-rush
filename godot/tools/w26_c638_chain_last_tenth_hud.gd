extends SceneTree
func _init(): call_deferred("run")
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
 g.chain = 2
 g.chain_time = 1.25
 g.update_hud()
 var ordinary: String = g.status_label.text
 g.chain_time = 0.04
 g.update_hud()
 var last: String = g.status_label.text
 g._process(0.05)
 var faded: String = g.status_label.text
 print("LAST CHAIN TENTH: ordinary=",ordinary," last=",last," faded=",faded," remaining=",g.chain_time)
 var ok: bool = ordinary == "CHAIN 2 / 3 - 1.2s" and last == "CHAIN 2 / 3 - 0.1s" and faded == "SO CLOSE! CHAIN LOST" and g.chain_time == 0.0
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
