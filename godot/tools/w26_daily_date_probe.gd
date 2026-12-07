extends SceneTree
# Step 68 probe: daily_date timezone/rollover edges - seed determinism, same-day course
# repeatability, goal completion stamping, HUD label.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func first_waves():
 var out = []
 for w in range(3):
  for e in g.entities: e.queue_free()
  g.entities.clear()
  g.spawn_wave()
  var kinds = []
  for e in g.entities: kinds.append([e.get_meta("kind"), e.get_meta("lane")])
  out.append(kinds)
 return out
func run():
 # ---- unit: seed determinism ----
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var d = g.daily_date()
 var today = Time.get_date_dict_from_system()
 var expect = "%04d-%02d-%02d" % [today.year, today.month, today.day]
 check("u_daily_date_is_local_today", d == expect)
 check("u_seed_deterministic", g.daily_seed() == g.daily_seed())
 check("u_seed_is_hash_of_date", g.daily_seed() == (hash(d) & 0x7fffffff))
 check("u_seed_differs_across_dates", (hash("2026-12-07") & 0x7fffffff) != (hash("2026-12-08") & 0x7fffffff))

 # ---- in-game: same-day course repeatability ----
 g.mode = "daily"; g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 var w1 = first_waves()
 check("g_hud_daily_label", g.progress_label.text.begins_with("DAILY %s" % d.substr(5,5)) and g.progress_label.text.ends_with("/ 300m"))
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 var w2 = first_waves()
 check("g_same_day_same_course", str(w1) == str(w2))

 # ---- in-game: goal completion stamps today ----
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 g.distance = 299.5
 var tries = 0
 while g.running and tries < 120:
  frames(1)
  tries += 1
 check("g_daily_goal_finishes_run", not g.running and g.distance >= 300)
 check("g_stamp_is_today", g.stats.get("daily_last_date","") == d)
 print("STAMP: '", g.stats.get("daily_last_date",""), "' date='", d, "'")
 # midnight-cross quirk (code read): the seed is fixed at start_level but the stamp uses
 # daily_date() at finish time, and the HUD date re-reads daily_date() every frame - so a run
 # crossing local midnight plays the old date's course but is stamped (and labeled) with the new date.
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
func _init(): call_deferred("run")
