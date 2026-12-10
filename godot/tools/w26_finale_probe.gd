extends SceneTree
# Step 99 probe: finale star storm -> reunion completion path.
# begin_finale clears the field and starts a 5s star storm (spawn every 0.35s,
# non-lethal). Stars caught: +10, finale_stars+1. Done -> story: finish_story
# (reunion beat, NEW JOURNEY, level reset, 'reunion' attempt) or mission finish_run.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "story", lvl = 5):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.level = lvl
 g.pieces = []
 for i in range(lvl): g.pieces.append("Piece %d" % i)
 g.options.sound = false
 g.options.light = true
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 g.stats.clear(); g.history.clear()
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
func frames(n):
 for i in range(n): g._process(0.05)
func drop_star(dx, y = 1.0):
 var star = MeshInstance3D.new()
 var shape = SphereMesh.new()
 shape.radius = 0.3; shape.height = 0.6
 star.mesh = shape
 star.position = Vector3(g.LANES[g.lane] + dx, y, -1.0)
 g.add_child(star)
 star.set_meta("kind", "star")
 g.entities.append(star)
func _init(): call_deferred("run")
func run():
 # S1: begin_finale clears the field and arms the storm
 await boot("story", 5)
 g.guardian_feedback = "HIT!"; g.guardian_feedback_time = 0.9
 g.begin_finale()
 check("S1 finale armed and field cleared", g.finale and g.entities.is_empty())
 check("S1 feedback cleared", g.guardian_feedback == "" and g.guardian_feedback_time == 0.0)
 # S2: stars spawn inside the window
 frames(24) # 1.2s -> ~3 spawns expected
 var stars = 0
 for e in g.entities:
  if e.get_meta("kind") == "star": stars += 1
 check("S2 stars spawning", stars >= 2)
 # S3: catching a star pays +10 and counts
 var s0 = g.score
 drop_star(0.0)
 frames(8)
 check("S3 star caught for +10", int(g.score - s0) >= 10 and g.finale_stars == 1)
 check("S3 starlight feedback", g.pickup_feedback == "+10 STARLIGHT")
 # S4: a missed star costs nothing
 await boot("story", 5)
 g.begin_finale()
 drop_star(5.0)
 frames(20)
 check("S4 missed star is harmless", g.hearts == 99 and g.finale_stars == 0)
 # S5: storm end completes the story with the reunion beat
 await boot("story", 5)
 g.begin_finale()
 frames(110) # 5.5s > 5.0s storm
 check("S5 storm ends the finale", not g.finale)
 check("S5 reunion beat", g.message.text.begins_with("The Mooncake of Reunion") and g.action.text == "NEW JOURNEY")
 check("S5 journey reset", g.level == 0 and g.pieces.is_empty() and not g.running)
 check("S5 reunion attempt recorded", int(g.stats.story.runs) == 1 and g.history[0].get("outcome") == "reunion")
 # S6: mission storm end finishes the run with the mission message
 await boot("mission", 5)
 g.mission_phase = 2
 g.boss_hp = 0
 g.begin_finale()
 frames(110)
 check("S6 mission completes", g.message.text.begins_with("MISSION COMPLETE") and "Mission complete! Mochi gathered" in g.message.text)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
