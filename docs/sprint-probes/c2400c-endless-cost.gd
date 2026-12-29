extends SceneTree
# C2400c: C2400a/b made repeat starts cheap for the levels that build props.
# The endless modes still pay ~52-58ms per start and build no props at all
# (build_level_props returns before any work when the index is negative), so
# this attributes that cost: apply_world(-1) as a whole, then its parts.
func _init(): call_deferred("run")
func ms(f: Callable) -> float:
 var t0 := Time.get_ticks_usec()
 f.call()
 return float(Time.get_ticks_usec() - t0) / 1000.0
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = "easy"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for i in range(10):
  g._process(1.0/60.0); await process_frame
 print("apply_world(-1) #1 = %.2fms" % ms(func(): g.apply_world(-1)))
 print("apply_world(-1) #2 = %.2fms" % ms(func(): g.apply_world(-1)))
 print("apply_world(-1) #3 = %.2fms" % ms(func(): g.apply_world(-1)))
 print("build_level_props(-1) = %.2fms" % ms(func(): g.build_level_props(-1)))
 print("build_stars = %.2fms" % ms(func(): g.build_stars()))
 print("layout_moons = %.2fms" % ms(func(): g.layout_moons(g.get_viewport().get_visible_rect().size)))
 for pair in [["meadow", "meadow_visual"], ["dunes", "dunes_visual"], ["grove", "grove_visual"], ["sea", "sea_visual"], ["comet", "comet_visual"], ["palace", "palace_visual"]]:
  var mod = g.get(pair[1])
  if mod != null: print("%s.apply(-1) = %.2fms" % [pair[0], ms(func(): mod.apply(-1))])
 # the whole start, twice, for the number the cycle cares about
 for n in range(2):
  g.return_menu()
  for i in range(8): await process_frame
  g.mode = "easy"; g.level = 0; g.pieces = []
  print("start_level(easy) #%d = %.2fms" % [n + 1, ms(func(): g.start_level())])
  g.stop_audio()
  for i in range(10):
   g._process(1.0/60.0); await process_frame
 print("done")
 quit()
