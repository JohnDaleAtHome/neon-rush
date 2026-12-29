extends SceneTree
# C2399dz: where the ~120ms a world-mode start costs actually goes. Times
# apply_world() and its parts on a live scene, twice each, so a one-time cost
# (a resource load) can be told from a per-start cost (material and mesh builds).
func _init(): call_deferred("run")
func ms(f: Callable) -> float:
 var t0 := Time.get_ticks_usec()
 f.call()
 return float(Time.get_ticks_usec() - t0) / 1000.0
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = "story"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for i in range(10):
  g._process(1.0/60.0); await process_frame
 print("apply_world(0) #1 = %.2fms" % ms(func(): g.apply_world(0)))
 print("apply_world(0) #2 = %.2fms" % ms(func(): g.apply_world(0)))
 print("meadow_visual.build_props(0) = %.2fms -> %s" % [ms(func(): g.meadow_build_result = g.meadow_visual.build_props(g, 0)), str(g.get("meadow_build_result"))])
 print("festival_decor.build(0) = %.2fms" % ms(func(): g.festival_decor.build(g, 0)))
 print("build_level_props(0) #1 = %.2fms" % ms(func(): g.build_level_props(0)))
 print("build_level_props(0) #2 = %.2fms" % ms(func(): g.build_level_props(0)))
 print("meadow_visual.apply(0) = %.2fms" % ms(func(): g.meadow_visual.apply(0)))
 print("dunes_visual.apply(0) = %.2fms" % ms(func(): g.dunes_visual.apply(0)))
 print("grove_visual.apply(0) = %.2fms" % ms(func(): g.grove_visual.apply(0)))
 print("sea_visual.apply(0) = %.2fms" % ms(func(): g.sea_visual.apply(0)))
 print("comet_visual.apply(0) = %.2fms" % ms(func(): g.comet_visual.apply(0)))
 print("palace_visual.apply(0) = %.2fms" % ms(func(): g.palace_visual.apply(0)))
 print("layout_moons = %.2fms" % ms(func(): g.layout_moons(g.get_viewport().get_visible_rect().size)))
 print("apply_world(-1) = %.2fms" % ms(func(): g.apply_world(-1)))
 quit(0)
