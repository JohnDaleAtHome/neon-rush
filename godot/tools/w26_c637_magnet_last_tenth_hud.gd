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
 g.magnet_time = 1.25
 g.update_hud()
 var ordinary: String = g.status_label.text
 g.magnet_time = 0.04
 g.update_hud()
 var last: String = g.status_label.text
 g._process(0.05)
 var faded: String = g.status_label.text
 print("LAST MAGNET TENTH: ordinary=",ordinary," last=",last," faded=",faded," remaining=",g.magnet_time)
 var ok: bool = ordinary == "MAGNET 1.2s" and last == "MAGNET 0.1s" and faded == "MAGNET FADED" and g.magnet_time == 0.0
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
