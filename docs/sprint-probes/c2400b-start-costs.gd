extends SceneTree
# C2400b: where the remaining start cost is. C2400a made a repeat run of the
# Meadow cheap; this times a first and a repeat start of every world level and
# of the endless modes, so the next perf cycle knows which builder is left.
func _init(): call_deferred("run")
var g
func start_ms() -> float:
 var t0 := Time.get_ticks_usec()
 g.start_level(); g.stop_audio()
 return (Time.get_ticks_usec() - t0) / 1000.0
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = "story"
 for level in range(6):
  g.level = level
  g.pieces = g.PIECES.slice(0, level)
  var first := start_ms()
  for f in range(10): g._process(1.0/60.0); await process_frame
  g.return_menu()
  for i in range(8): await process_frame
  g.level = level
  g.pieces = g.PIECES.slice(0, level)
  var second := start_ms()
  for f in range(10): g._process(1.0/60.0); await process_frame
  g.return_menu()
  for i in range(8): await process_frame
  print("story L%d %s: first=" % [level + 1, g.LEVEL_NAMES[level]], snappedf(first, 0.1), "ms repeat=", snappedf(second, 0.1), "ms saved=", snappedf(first - second, 0.1))
 for mode in ["easy", "normal", "hard", "chase", "daily", "mission"]:
  g.mode = mode; g.level = 0; g.pieces = []
  var a := start_ms()
  for f in range(10): g._process(1.0/60.0); await process_frame
  g.return_menu()
  for i in range(8): await process_frame
  g.mode = mode; g.level = 0; g.pieces = []
  var b := start_ms()
  for f in range(10): g._process(1.0/60.0); await process_frame
  g.return_menu()
  for i in range(8): await process_frame
  print("%s: first=" % mode, snappedf(a, 0.1), "ms repeat=", snappedf(b, 0.1), "ms")
 print("done")
 quit()
