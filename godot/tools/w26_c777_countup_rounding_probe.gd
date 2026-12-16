extends SceneTree
# Sweep the count-up with high-refresh substeps; every displayed point has a source.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.options.sound = false
 var mismatches := 0
 var max_over := 0
 var checked := 0
 for fixture in [[280, 0, 75, 80, 75, 480], [185, 0, 50, 40, 45, 2400], [893, 7, 125, 60, 45, 240]]:
  g.start_level()
  g.score = fixture[0]
  g.collected = fixture[1]
  g.chain_bonus = fixture[2]
  g.jump_bonus = fixture[3]
  g.risk_bonus = fixture[4]
  g.finish_run("Score tally probe")
  var frames: int = fixture[5]
  var dt: float = g.beat_countup_dur / float(frames)
  for frame in range(frames + 1):
   g._process(dt)
   var shown: int = g.beat_countup_args[1]
   var row: String = g.beat_countup_args[6]
   var total := 0
   for token in row.replace("\n", " ").replace("\u00a0", " ").split(" "):
    if token.is_valid_int(): total += int(token)
   if total != shown:
    if mismatches == 0: print("FIRST frame=", frame + 1, " headline=", shown, " sources=", total)
    mismatches += 1
    max_over = maxi(max_over, total - shown)
   checked += 1
  assert(g.beat_countup_args[6] == g.score_breakdown())
 print("COUNTUP frames=", checked, " mismatches=", mismatches, " max_over=", max_over)
 quit(0 if mismatches == 0 or "--baseline" in OS.get_cmdline_user_args() else 1)
