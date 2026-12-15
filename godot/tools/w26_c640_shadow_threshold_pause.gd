extends SceneTree
func _init(): call_deferred("run")
func hud_at(g, gap: float) -> Array:
 g.shadow_gap = gap
 g.update_hud()
 var live: String = g.hud.text.get_slice("\n",g.hud.text.count("\n"))
 g.toggle_pause()
 var paused: String = g.message.text.get_slice("\n",1)
 g.toggle_pause()
 return [live,paused,g.shadow_gap]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.reduced_motion = true
 g.options.sound = false
 g.start_level()
 var just_safe := hud_at(g,6.01)
 var just_close := hud_at(g,5.99)
 var closer := hud_at(g,5.12)
 print("SHADOW THRESHOLD PAUSE: safe=",just_safe," edge=",just_close," closer=",closer)
 var ok: bool = just_safe == ["Shadow 6.0m  -  3 HEARTS","Shadow 6.0m behind  /  Hearts 3",6.01] and just_close == ["Shadow 5.9m - TOO CLOSE!  -  3 HEARTS","Shadow 5.9m (too close!)  /  Hearts 3",5.99] and closer == ["Shadow 5.1m - TOO CLOSE!  -  3 HEARTS","Shadow 5.1m (too close!)  /  Hearts 3",5.12]
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
