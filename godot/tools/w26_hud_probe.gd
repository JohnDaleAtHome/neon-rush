extends SceneTree
# Step 85 probe: HUD/progress label text edges (update_hud across modes).
# Verifies per-mode HUD composition, progress label states, extra-metric font
# compaction, status priority, and the documented L0 dew overshoot (Dec 9 item 10).
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m, lvl = -1):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 if lvl >= 0:
  g.level = lvl
  g.pieces = []
  for i in range(lvl): g.pieces.append("Piece %d" % i)
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func _init(): call_deferred("run")
func run():
 # S1: L0 dew overshoot - HUD raw dew, progress capped (documented cosmetic, Dec 9 item 10)
 await boot("story", 0)
 g.dew = 8
 g.update_hud()
 check("S1 HUD shows raw dew (known item 10)", "Dew 8" in g.hud.text)
 check("S1 progress caps at 6", "DEW 6 / 6" in g.progress_label.text)
 # S2: chase - shadow metric and compact font
 await boot("chase")
 g.update_hud()
 check("S2 chase shows shadow gap", "Shadow 20.0m" in g.hud.text)
 check("S2 extra metric uses font 14", g.hud.get_theme_font_size("font_size") == 14)
 # S3: story L2 progress percent uses the 26s scale
 await boot("story", 2)
 g.elapsed = 13.0
 g.update_hud()
 check("S3 path progress 50%", "PATH TO CINNAMON BLOSSOM: 50%" in g.progress_label.text)
 check("S3 story hud shows level and name", "STORY  3 / 6" in g.hud.text)
 # S4: daily progress line carries the date and goal
 await boot("daily")
 g.distance = 100.0
 g.update_hud()
 check("S4 daily line has date and goal", g.progress_label.text.begins_with("DAILY ") and "m" in g.progress_label.text)
 # S5: endless goal line flips at completion
 await boot("easy")
 g.distance = 100.0; g.collected = 4
 g.update_hud()
 check("S5 earn-gold line", "EARN GOLD: 100 / 250m + 4 / 10 TREATS" in g.progress_label.text)
 g.run_goal = true
 g.update_hud()
 check("S5 goal complete line", g.progress_label.text == "GOAL COMPLETE")
 # S6: sea-exit unlock line on L3
 await boot("story", 3)
 g.unlock = true
 g.unlock_time = 2.5
 g.update_hud()
 check("S6 tide pearl crossing line", "TIDE PEARL FOUND - CROSSING 50%" in g.progress_label.text)
 # S7: status priority - guardian feedback > pickup > shield > magnet > chain
 await boot("story", 5)
 g.shield = true; g.magnet_time = 2.0; g.chain = 1
 g.guardian_feedback = "HIT!"; g.guardian_feedback_time = 1.0
 g.update_hud()
 check("S7 guardian feedback wins", g.status_label.text == "HIT!")
 g.guardian_feedback_time = 0
 g.update_hud()
 check("S7 shield beats magnet and chain", g.status_label.text == "SHIELD READY")
 g.shield = false
 g.update_hud()
 check("S7 magnet beats chain", g.status_label.text.begins_with("MAGNET"))
 # S8: mission HUD and guardian line in phase 2
 await boot("mission")
 g.mission_phase = 2
 g.update_hud()
 check("S8 mission hud", "MISSION  3 / 3" in g.hud.text)
 check("S8 mission guardian line", "Guardian" in g.hud.text)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
