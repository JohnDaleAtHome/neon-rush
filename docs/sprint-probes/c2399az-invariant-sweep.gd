extends SceneTree
# C2399az: a cheap invariant sweep over real gameplay, driven by random inputs.
# Checks the things a card or a HUD row can quietly get wrong while playing:
# a score that goes backwards, a distance that turns negative or NaN, a heart
# count outside the run's own range, or entities piling up across a run.
# It does NOT check the message label: the game empties it between cues, which
# is normal. Run it with xvfb-run at any size; it needs no screenshot.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 var bad := 0
 for run_i in range(6):
  seed(900+run_i); g.rng.seed=900+run_i
  g.mode="story"; g.level=run_i % 5; g.pieces=g.PIECES.slice(0,run_i % 5); g.start_level(); g.stop_audio()
  var last_score := 0.0
  var n := 0
  while n < 1400 and g.running:
   # Keep the run alive so a whole chapter is exercised; the heart range is
   # therefore checked against the topped-up value, not the run's own 3.
   if g.hearts <= 1: g.hearts = 3
   if g.rng.randf() < 0.06: g.input_action(g.rng.randi_range(1,3))
   g._process(1.0/60.0); n += 1
   if n % 20 == 0: await process_frame
   if g.hearts < 0 or g.hearts > 3:
    print("VIOLATION hearts=%d run=%d step=%d" % [g.hearts, run_i, n]); bad += 1
   if g.distance < 0 or is_nan(g.distance):
    print("VIOLATION distance=%s run=%d step=%d" % [str(g.distance), run_i, n]); bad += 1
   if g.score < last_score - 0.001:
    print("VIOLATION score dropped %s -> %s run=%d step=%d" % [str(last_score), str(g.score), run_i, n]); bad += 1
   last_score = g.score
   if g.entities.size() > 200:
    print("VIOLATION entities=%d run=%d step=%d" % [g.entities.size(), run_i, n]); bad += 1
  print("run %d level %d steps=%d dist=%d score=%d msg=%s" % [run_i, g.level+1, n, int(g.distance), int(g.score), String(g.message.text).substr(0,40)])
 print("TOTAL VIOLATIONS ", bad)
 quit(0)
