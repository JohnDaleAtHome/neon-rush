extends SceneTree
# Step 97 probe: jump buffer, jump arc, slide timing.
# Gravity 26 (19 on story L1). Buffer 0.12s: an airborne tap within 0.12s of
# landing re-jumps on touchdown; earlier taps expire. Slide 0.65s, grounded only,
# beams exempt while sliding grounded.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "easy", lvl = 1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.level = lvl
 g.options.sound = false
 g.options.light = true
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func frames(n, dt = 0.05):
 for i in range(n): g._process(dt)
func drop(kind):
 var item = MeshInstance3D.new()
 var shape = BoxMesh.new()
 shape.size = Vector3(1.0, 1.2, 0.4)
 item.mesh = shape
 item.position = Vector3(g.LANES[g.lane], 1.2, -3.0)
 g.add_child(item)
 item.set_meta("kind", kind)
 g.entities.append(item)
func _init(): call_deferred("run")
func run():
 # S1: airborne tap buffers instead of jumping
 await boot("easy")
 g.input_action(0)
 frames(6)
 g.input_action(0)
 check("S1 airborne tap buffers", abs(g.jump_buffer - 0.12) < 0.001 and g.velocity < 9.0)
 # S2: buffered tap inside the window re-jumps on landing (gravity 26: lands ~0.69s)
 await boot("easy")
 g.input_action(0)
 frames(11) # 0.55s airborne (h 0.33, still rising frames left before touchdown at 0.60s)
 g.input_action(0) # buffered 0.05s before touchdown
 frames(2) # landing frame consumes the buffer (jb 0.02 left)
 check("S2 buffer fires on landing", abs(g.velocity - 9.0) < 0.001)
 # S3: an early airborne tap expires before landing
 await boot("easy")
 g.input_action(0)
 frames(6) # 0.30s airborne
 g.input_action(0) # buffer decays by 0.42s, landing at ~0.69s
 frames(10)
 check("S3 expired buffer does not re-jump", g.height == 0.0 and abs(g.velocity) < 0.001)
 # S4: jump arc apex with gravity 26 (~1.56m)
 await boot("easy")
 g.input_action(0)
 var apex = 0.0
 for i in range(16):
  g._process(0.05)
  apex = maxf(apex, g.height)
 check("S4 apex near 1.34m (semi-implicit Euler)", apex > 1.25 and apex < 1.45)
 # S5: story L1 gentler gravity 19 jumps higher (~2.13m)
 await boot("story", 1)
 g.input_action(0)
 apex = 0.0
 for i in range(22):
  g._process(0.05)
  apex = maxf(apex, g.height)
 check("S5 dunes apex near 1.91m (semi-implicit Euler)", apex > 1.82 and apex < 2.0)
 # S6: slide ducks under beams
 await boot("story", 1)
 drop("beam")
 frames(2)
 g.input_action(2) # slide before the beam arrives
 frames(20)
 check("S6 sliding under a beam is safe", g.hearts == 99)
 # S7: standing into a beam costs a heart
 await boot("story", 1)
 drop("beam")
 frames(20)
 check("S7 beam hits a standing runner", g.hearts == 98)
 # S8: slide requires ground contact
 await boot("story", 1)
 g.input_action(0)
 frames(4)
 g.input_action(2)
 check("S8 no slide while airborne", abs(g.slide_time) < 0.001)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
