extends SceneTree
# Step 78 probe: eclipse ring timing (eclipse_rings.gd + main.gd L5 integration).
# Mechanics under test: every RING_EVERY-th closed window from FIRST_WINDOW=2,
# telegraph (1.2s) then launch a full-width ring only a jump clears; an opened
# window cancels the telegraph and consumes the window; invalid inputs rejected.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(lvl):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = lvl
 g.pieces = ["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func _init(): call_deferred("run")
func run():
 var ER = load("res://scripts/eclipse_rings.gd")
 # S1: invalid inputs
 var er = ER.new()
 check("S1 negative dt invalid", er.step(-0.1, true, 2).get("event") == "invalid")
 check("S1 infinite dt invalid", er.step(INF, true, 2).get("event") == "invalid")
 check("S1 negative window invalid", er.step(0.1, true, -1).get("event") == "invalid")
 # S2: no rings before FIRST_WINDOW
 er = ER.new()
 var early = true
 for w in [0, 1]:
  for i in range(40):
   if er.step(0.1, true, w).get("event") in ["telegraph", "launch"]: early = false
 check("S2 no rings before window 2", early)
 # S3: telegraph at window 2, launch after 1.2s, once per window
 er = ER.new()
 check("S3 window 2 telegraphs", er.step(0.1, true, 2).get("event") == "telegraph")
 var launch_at = -1.0
 var t = 0.1
 for i in range(30):
  t += 0.1
  if er.step(0.1, true, 2).get("event") == "launch": launch_at = t; break
 print("S3 launch_at=", launch_at)
 check("S3 launch at 1.2s telegraph", launch_at >= 1.19 and launch_at <= 1.31)
 var again = false
 for i in range(30):
  if er.step(0.1, true, 2).get("event") in ["telegraph", "launch"]: again = true
 check("S3 no relaunch in same window", not again)
 # S4: open window cancels telegraph and consumes it
 er = ER.new()
 er.step(0.1, true, 2) # telegraph
 var r = er.step(0.1, false, 2) # window opens mid-telegraph
 check("S4 open window yields none", r.get("event") == "none")
 var post = false
 for i in range(30):
  if er.step(0.1, true, 2).get("event") in ["telegraph", "launch"]: post = true
 check("S4 consumed window never rings", not post)
 # S5: ring_every spacing
 er = ER.new()
 check("S5 default: windows 2,5,8 ring", er.is_ring_window(2) and er.is_ring_window(5) and er.is_ring_window(8))
 check("S5 default: 3,4,6,7 do not", not er.is_ring_window(3) and not er.is_ring_window(4) and not er.is_ring_window(6) and not er.is_ring_window(7))
 er.ring_every = 2
 check("S5 intense: 2,4,6 ring", er.is_ring_window(2) and er.is_ring_window(4) and er.is_ring_window(6))
 # S6: L5 integration - telegraph, launch, jump clears, grounded is caught
 await boot(5)
 g.boss_clock = 9.7 # int(9.7/4.8) == 2, a ring window
 g.last_open = false
 var telegraphed = false
 var launched = false
 var ring = null
 for i in range(60 * 3):
  g._process(1.0/60.0)
  if g.eclipse_ring_event == "telegraph": telegraphed = true
  if g.eclipse_ring_event == "incoming" and not launched:
   launched = true
   for item in g.entities:
    if item.has_meta("kind") and item.get_meta("kind") == "ring": ring = item
  if launched: break
 check("S6 telegraph fires in ring window", telegraphed)
 check("S6 launch spawns full-width ring", launched and ring != null and ring.get_meta("eclipse_ring", false))
 # jump as the ring arrives: must not hurt
 var hearts0 = g.hearts
 for i in range(60 * 3):
  if is_instance_valid(ring) and ring.position.z >= -3.5 and g.height <= 0.01:
   g.input_action(0)
  g._process(1.0/60.0)
  if not is_instance_valid(ring): break
 check("S6 jump clears the ring", g.hearts == hearts0)
 # grounded run: caught
 await boot(5)
 g.boss_clock = 9.7
 g.last_open = false
 hearts0 = g.hearts
 var caught = false
 for i in range(60 * 5):
  g._process(1.0/60.0)
  if g.hearts < hearts0: caught = true; break
 check("S6 grounded runner is caught by the ring", caught)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
