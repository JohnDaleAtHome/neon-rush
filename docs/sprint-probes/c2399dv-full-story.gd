extends SceneTree
# C2399dv: every earlier story probe played one chapter at a time. This plays
# the five chapters back to back in a single session, through the real handoff
# (clear card -> on_action -> five-second crossing -> next chapter), and checks
# the state each chapter STARTS with: level advanced by exactly one, the piece
# just earned is in the list, dew back to 0, hearts back to 3, the clock and the
# distance back at the start. That is the class of bug C2399m found on the Storm
# Sea exit (a readout carried a stale value across a crossing), checked on every
# boundary instead of one.
# The Palace fight and the reunion are covered by c2399by-guardian-win and the
# reunion probe; this stops after the fifth piece.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 var bad := 0
 var chapters := 0
 var seen_level := -1
 for step in range(60000):
  if g.running:
   if g.hearts <= 1: g.hearts = 3
   if g.rng.randf() < 0.05: g.input_action(g.rng.randi_range(1,3))
   # The Meadow only clears on six dew; let real play run first, then hand the
   # vial over so the chapter can clear through its own check.
   if g.level == 0 and g.elapsed > 6.0 and g.dew < 6: g.dew = 6
  g._process(1.0/60.0)
  if step % 30 == 0: await process_frame
  if g.level != seen_level:
   seen_level = g.level
   chapters += 1
   var pieces_ok: bool = g.pieces.size() == g.level
   var clean: bool = g.dew == 0 and g.hearts == 3 and g.elapsed < 0.2 and g.distance < 1.0 and g.running
   print("chapter %d start: level=%d pieces=%d dew=%d hearts=%d elapsed=%.2f dist=%.1f running=%s clean=%s" % [chapters, g.level+1, g.pieces.size(), g.dew, g.hearts, g.elapsed, g.distance, str(g.running), str(clean)])
   if not clean or not pieces_ok: bad += 1
  if not g.running:
   if g.pending_advance:
    g.on_action()   # accept the clear -> the crossing begins
   else:
    print("RUN ENDED WITHOUT A CLEAR at level %d: %s" % [g.level+1, String(g.message.text).substr(0,60)]); bad += 1; break
  if g.level >= 5: break
 print("chapters completed=%d pieces=%d violations=%d" % [chapters, g.pieces.size(), bad])
 quit(0)
