extends SceneTree
# Step 69 probe: speed ramp caps per mode. Ramp applies to easy/normal/hard only;
# daily/chase/mission/story hold their start speed.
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
  g.pieces = ["Moon Dew Vial","Silver Lantern","Sun Blossom","Tide Pearl","Eclipse Key"]
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func run():
 # start speeds
 await boot("easy"); check("g_start_easy_10", absf(g.speed - 10) < 0.01)
 await boot("normal"); check("g_start_normal_14", absf(g.speed - 14) < 0.01)
 await boot("hard"); check("g_start_hard_19", absf(g.speed - 19) < 0.01)
 await boot("daily"); check("g_start_daily_14", absf(g.speed - 14) < 0.01)
 await boot("chase"); check("g_start_chase_14", absf(g.speed - 14) < 0.01)
 await boot("mission"); check("g_start_mission_14", absf(g.speed - 14) < 0.01)
 await boot("story", 0); check("g_start_story_l0_12", absf(g.speed - 12) < 0.01)
 await boot("story", 4); check("g_start_story_l4_16", absf(g.speed - 16) < 0.01)
 # ramp rates: 10 simulated seconds
 await boot("easy"); frames(600); check("g_easy_ramp_02", absf(g.speed - 12.0) < 0.05)
 await boot("normal"); frames(600); check("g_normal_ramp_035", absf(g.speed - 17.5) < 0.05)
 await boot("hard"); frames(600); check("g_hard_ramp_042", absf(g.speed - 23.2) < 0.05)
 # no ramp outside easy/normal/hard
 await boot("daily"); frames(600); check("g_daily_no_ramp", absf(g.speed - 14) < 0.01)
 await boot("chase"); frames(600); check("g_chase_no_ramp", absf(g.speed - 14) < 0.01)
 await boot("story", 1); frames(600); check("g_story_no_ramp", absf(g.speed - 12) < 0.01)
 # caps: run well past cap time (80s)
 await boot("easy"); frames(4800); check("g_easy_caps_23", absf(g.speed - 23) < 0.001)
 frames(600); check("g_easy_cap_holds", absf(g.speed - 23) < 0.001)
 await boot("normal"); frames(4800); check("g_normal_caps_32", absf(g.speed - 32) < 0.001)
 await boot("hard"); frames(4800); check("g_hard_caps_38", absf(g.speed - 38) < 0.001)
 frames(600); check("g_hard_cap_holds", absf(g.speed - 38) < 0.001)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
func _init(): call_deferred("run")
