extends SceneTree
# Cycle 833 probe: 100m distance marks give text feedback even in reduced
# motion / light mode (parity with the 500m marks, c604).
var g
var fails = 0
func _init(): call_deferred("run")
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func run():
 # ---- reduced motion: small 100m mark still gets text ----
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true # reduced motion on
 g.options.light = false
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 g.running = true
 g.distance = 100.4
 g.dist_mark = 0
 g._process(1.0/60.0)
 check("reduced_small_mark_text", g.pickup_feedback == "100m")
 check("reduced_small_mark_time", g.pickup_feedback_time > 0.5)
 # ---- reduced motion: big 500m mark unchanged (cross 250m first so its
 # one-shot goal note does not overwrite the mark in the same frame) ----
 g.distance = 250.4
 g.dist_mark = 2
 g._process(1.0/60.0)
 g.distance = 500.4
 g.dist_mark = 4
 g._process(1.0/60.0)
 check("reduced_big_mark_text", g.pickup_feedback == "500m!")
 # ---- light mode: small mark text too ----
 g.options.motion = false
 g.options.light = true
 g.distance = 320.4
 g.dist_mark = 2
 g._process(1.0/60.0)
 check("light_small_mark_text", g.pickup_feedback == "300m")
 # ---- full motion: text now accompanies the pop ----
 g.options.light = false
 g.distance = 400.4
 g.dist_mark = 3
 g._process(1.0/60.0)
 check("full_small_mark_text", g.pickup_feedback == "400m")
 print("PROBE fails=", fails)
 quit(fails)
