extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 for i in range(4): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.stars = true
 g.options.light = false
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999
 g.banner_time = 0
 g.stop_audio()
 g.apply_options()
 assert(g.sky_stars.visible and g.moons.all(func(moon): return moon.visible))
 await shot(args[0] + "-both.png")
 g.options.light = true
 g.apply_options()
 assert(not g.sky_stars.visible and g.moons.all(func(moon): return moon.visible))
 await shot(args[0] + "-moons.png")
 g.options.stars = false
 g.apply_options()
 assert(not g.sky_stars.visible and g.moons.all(func(moon): return not moon.visible))
 await shot(args[0] + "-neither.png")
 g.mode="story"
 g.level=5
 g.pieces=g.PIECES.duplicate()
 g.start_level()
 g.spawn_time=999
 g.stop_audio()
 g.begin_finale()
 for i in range(120):
  g._process(0.015)
  if g.entities.any(func(e): return e.visible and e.get_meta("kind", "") == "star"): break
 assert(not g.options.stars and g.options.light and g.finale)
 assert(g.entities.any(func(e): return e.visible and e.get_meta("kind", "") == "star"))
 print("LIVE sky and moons / moons only / neither; visible collectible star with sky off and fewer effects on")
 quit()
