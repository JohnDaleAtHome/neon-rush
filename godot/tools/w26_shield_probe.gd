extends SceneTree
# Step 81 probe: shield pickup respawn timing (easy/normal/hard only).
# Mechanics under test (main.gd): first shield spawns 12s into a run, then every
# 18s; pickup grants shield; shield blocks exactly one hit (guard 0.8, SHIELD
# SAVED YOU); no shield spawns in story/chase/mission/daily.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func boot(m, lvl = -1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 if lvl >= 0:
  g.level = lvl
  g.pieces = ["Moon Dew Vial"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func shield_count():
 var n = 0
 for item in g.entities:
  if item.has_meta("kind") and item.get_meta("kind") == "shield": n += 1
 return n
func _init(): call_deferred("run")
func run():
 # S1/S2: spawn cadence in normal mode - first at ~12s, then every 18s
 await boot("normal")
 var first_spawn = -1.0
 var second_spawn = -1.0
 var t = 0.0
 for i in range(60 * 40):
  var before = shield_count()
  g._process(1.0/60.0)
  t += 1.0/60.0
  if shield_count() > before:
   if first_spawn < 0: first_spawn = t
   elif second_spawn < 0: second_spawn = t; break
 print("S1 first=", first_spawn, " second=", second_spawn)
 check("S1 first shield at about 12s", first_spawn >= 11.5 and first_spawn <= 12.5)
 check("S2 respawn 18s later", second_spawn - first_spawn >= 17.5 and second_spawn - first_spawn <= 18.5)
 # S3: pickup grants shield
 await boot("normal")
 var pickup = null
 for i in range(60 * 15):
  g._process(1.0/60.0)
  for item in g.entities:
   if item.has_meta("kind") and item.get_meta("kind") == "shield": pickup = item
  if pickup: break
 check("S3 shield pickup spawned", pickup != null)
 if pickup:
  # walk the player onto it
  pickup.position = Vector3(g.player.position.x, 1.0, -0.5)
  frames(10)
  check("S3 pickup grants shield", g.shield == true)
 # S4: shield blocks exactly one hit
 await boot("normal")
 g.shield = true
 var h0 = g.hearts
 g.hurt()
 check("S4 shield absorbs the hit", g.hearts == h0 and g.shield == false)
 check("S4 guard after absorb", g.guard > 0.5)
 check("S4 absorb message", g.status_label.text == "SHIELD SAVED YOU")
 g.guard = 0
 g.hurt()
 check("S4 next hit lands (easy/normal/hard ends run)", not g.running)
 # S5: no shield spawns outside easy/normal/hard
 await boot("chase")
 frames(60 * 25)
 check("S5 chase spawns no shields", shield_count() == 0)
 await boot("story", 1)
 frames(60 * 25)
 check("S5 story spawns no shields", shield_count() == 0)
 # S6: status label
 await boot("normal")
 g.shield = true
 frames(2)
 check("S6 SHIELD READY label", g.status_label.text == "SHIELD READY")
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
