extends SceneTree
# Step 44 probe: settings toggles apply live via apply_options.
var g
func _init(): call_deferred("run")
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="easy"; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 # large controls
 g.options.large = true; g.apply_options()
 var large_ok = g.controls.offset_top == -110 and g.controls.get_child(0).custom_minimum_size.y == 78
 g.options.large = false; g.apply_options()
 print("LARGE: on=",large_ok," off=",g.controls.offset_top == -88)
 # compact font
 g.options.compact = true; g.apply_options()
 var compact_on = g.hud.get_theme_font_size("font_size") == 14
 g.options.compact = false; g.apply_options()
 print("COMPACT: on=",compact_on," off=",g.hud.get_theme_font_size("font_size") == 17)
 # contrast color
 g.options.contrast = true; g.apply_options()
 var contrast_on = g.hud.get_theme_color("font_color") == Color("ffffb0")
 g.options.contrast = false; g.apply_options()
 print("CONTRAST: on=",contrast_on," off=",g.hud.get_theme_color("font_color") == Color.WHITE)
 # guides visibility
 var guides_before = g.lane_guides.size() > 0
 g.options.guides = false; g.apply_options()
 var guides_hidden = g.lane_guides.all(func(x): return not x.visible) if g.lane_guides.size() > 0 else false
 g.options.guides = true; g.apply_options()
 print("GUIDES: exist=",guides_before," hide=",guides_hidden," show=",g.lane_guides.all(func(x): return x.visible) if g.lane_guides.size() > 0 else false)
 # stars visibility
 g.options.stars = false; g.apply_options()
 var stars_hidden = g.moons.all(func(m): return not m.visible)
 g.options.stars = true; g.apply_options()
 print("STARS: hidden=",stars_hidden," shown=",g.moons.any(func(m): return m.visible))
 # reduced motion freezes the animator
 g.options.motion = true; g.apply_options()
 var frozen = g.animator.speed_scale == 0
 g.options.motion = false; g.apply_options()
 print("MOTION: frozen=",frozen," resumed=",g.animator.speed_scale == 1)
 # runner shape swap
 g.options.shape = "diamond"; g.apply_options()
 var diamond = not g.bunny.visible and g.runner_variant.visible
 g.options.shape = "rabbit"; g.apply_options()
 print("SHAPE: diamond=",diamond," rabbit_back=",g.bunny.visible and not g.runner_variant.visible)
 # light world re-apply flag
 g.options.light = true; g.apply_options()
 print("LIGHT: visual_light_enabled=",g.visual_light_enabled," sky_stars_hidden=",not g.sky_stars.visible)
 quit(0)
