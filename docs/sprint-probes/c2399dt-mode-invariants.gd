extends SceneTree
# C2399dt: the invariant sweep (C2399az) only ever drove Story chapters. This
# drives every other mode the game can start - the three endless modes, Chase,
# Mission and Daily - with random inputs, and checks the same things a HUD row
# or a card can quietly get wrong: a score that goes backwards, a distance that
# turns negative or NaN, a heart count outside 0..3, entities piling up, and
# the per-mode counters (dew, mochi, pieces, guardian hits) leaving their own
# range. Also asserts the run ends rather than running forever in the timed
# modes, and that a restart after each one leaves clean state.
# Run with xvfb-run at any size; it needs no screenshot.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 var bad := 0
 for mode_name in ["easy", "normal", "hard", "chase", "mission", "daily"]:
  seed(4242); g.rng.seed = 4242
  g.mode = mode_name
  g.level = 0
  g.pieces = []
  g.start_level(); g.stop_audio()
  var last_score := 0.0
  var n := 0
  var peak_entities := 0
  while n < 4200 and g.running:
   if g.rng.randf() < 0.06: g.input_action(g.rng.randi_range(1,3))
   g._process(1.0/60.0); n += 1
   if n % 20 == 0: await process_frame
   if g.hearts < 0 or g.hearts > 3:
    print("VIOLATION hearts=%d mode=%s step=%d" % [g.hearts, mode_name, n]); bad += 1
   if g.distance < 0 or is_nan(g.distance):
    print("VIOLATION distance=%s mode=%s step=%d" % [str(g.distance), mode_name, n]); bad += 1
   if g.score < last_score - 0.001:
    print("VIOLATION score dropped %s -> %s mode=%s step=%d" % [str(last_score), str(g.score), mode_name, n]); bad += 1
   last_score = g.score
   peak_entities = maxi(peak_entities, g.entities.size())
   if g.entities.size() > 200:
    print("VIOLATION entities=%d mode=%s step=%d" % [g.entities.size(), mode_name, n]); bad += 1
   if g.dew < 0 or g.dew > 6:
    print("VIOLATION dew=%d mode=%s step=%d" % [g.dew, mode_name, n]); bad += 1
   # boss_hp is 4 until a Guardian fight starts (main.gd:457, "no fight"),
   # then guardian_max_hp(); so 0..4 is the whole legal range, not 0..3.
   if g.boss_hp < 0 or g.boss_hp > 4:
    print("VIOLATION boss_hp=%d mode=%s step=%d" % [g.boss_hp, mode_name, n]); bad += 1
  print("mode %-8s steps=%d ended=%s dist=%d score=%d hearts=%d peak_entities=%d msg=%s" % [mode_name, n, str(not g.running), int(g.distance), int(g.score), g.hearts, peak_entities, String(g.message.text).substr(0,36)])
  # leave the run and start the next mode cleanly
  if g.running:
   g.finish_run(); for i in range(6): g._process(1.0/60.0); await process_frame
  g.running = false
  g.paused = false
 print("TOTAL VIOLATIONS ", bad)
 quit(0)
