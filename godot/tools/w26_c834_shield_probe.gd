extends SceneTree
# Cycle 834 probe: shield pickups give text feedback even in reduced motion
# / light mode (parity with the distance marks, c604/c833).
var g
var fails = 0
func _init(): call_deferred("run")
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func drop_shield():
 var s = g.box(Vector3(0.6, 0.6, 0.6), Vector3(g.player.position.x, 1.0, -0.5), Color("6cffb9"))
 s.set_meta("kind", "shield")
 g.entities.append(s)
func run():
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
 # ---- reduced motion: first shield gets text ----
 drop_shield()
 g._process(1.0/60.0)
 check("reduced_shield_text", g.pickup_feedback == "SHIELD UP")
 check("reduced_first_shield_hud", g.status_label.text == "SHIELD UP · BLOCKS 1 HIT")
 check("reduced_shield_time", g.pickup_feedback_time > 0.5)
 check("reduced_shield_held", g.shield)
 # ---- reduced motion: a spare shield names the no-op ----
 g.pickup_feedback = ""
 g.pickup_feedback_time = 0.0
 drop_shield()
 g._process(1.0/60.0)
 check("reduced_spare_text", g.pickup_feedback == "SHIELD HELD")
 check("reduced_spare_hud", g.status_label.text == "SHIELD HELD · NO EXTRA CHARGE")
 # ---- light mode: text too ----
 g.options.motion = false
 g.options.light = true
 g.shield = false
 g.pickup_feedback = ""
 g.pickup_feedback_time = 0.0
 drop_shield()
 g._process(1.0/60.0)
 check("light_shield_text", g.pickup_feedback == "SHIELD UP")
 # ---- full motion: text accompanies the pop ----
 g.options.light = false
 g.shield = false
 g.pickup_feedback = ""
 g.pickup_feedback_time = 0.0
 drop_shield()
 g._process(1.0/60.0)
 check("full_shield_text", g.pickup_feedback == "SHIELD UP")
 print("PROBE fails=", fails)
 quit(fails)
