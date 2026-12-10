extends SceneTree
# Magnet-glint probe: orb scale must oscillate only while magnet_time > 0.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.level = 0
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 var orb = g.box(Vector3(0.4, 0.4, 0.4), Vector3(g.LANES[0], 1.0, -30), Color("ffe4b8"))
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
 var dt = 1.0 / 60.0
 var ok = true
 # no magnet: scale stays 1
 for i in range(30): g._process(dt)
 if orb.scale != Vector3.ONE: ok = false; print("FAIL scale moved without magnet: ", orb.scale)
 # magnet on: scale oscillates
 g.magnet_time = 3
 var lo = 2.0; var hi = 0.0
 for i in range(45):
  g._process(dt)
  lo = minf(lo, orb.scale.x); hi = maxf(hi, orb.scale.x)
 print("magnet on: scale range ", lo, " .. ", hi)
 if hi - lo < 0.1: ok = false; print("FAIL no oscillation under magnet")
 # magnet off: back to 1
 g.magnet_time = 0
 g._process(dt)
 if orb.scale != Vector3.ONE: ok = false; print("FAIL scale not reset: ", orb.scale)
 print("PROBE ", "PASS" if ok else "FAIL")
 quit(0 if ok else 1)
