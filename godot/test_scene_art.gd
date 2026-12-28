extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 for level in range(6):
  g.apply_world(level)
  assert(g.env_world.environment.sky.sky_material is ShaderMaterial)
  assert(g.ground.material_override is ShaderMaterial)
  assert(g.moons[0].material_override is ShaderMaterial)
  assert(g.moon_glows.size() == 3)
  assert(g.moons[0].material_override.get_shader_parameter("lunar_height") != null)
 for size in [Vector2(1280,720),Vector2(390,844),Vector2(844,500)]:
  g.layout_moons(size)
  for moon in g.moons:
   var screen = g.camera.unproject_position(moon.position)
   if size.x>size.y and size.y<650:
    assert(screen.y < g.camera.unproject_position(Vector3(0,0,-250)).y)
   else: assert(screen.y > 235)
 assert(g.scenery.get_child_count() == 16)
 for tree in g.scenery.get_children():
  assert(absf(tree.position.x) >= 6.5)
  # C2399as: the trees keep their nodes but their meshes draw as four batches,
  # each holding one instance per tree.
  assert(tree.get_child_count() == 0)
 assert(g.scenery_batches.size() == 4)
 for b in g.scenery_batches:
  assert(b.multimesh.instance_count == 16)
  assert(b.followers.size() == 16)
 g.apply_world(5)
 # C2399ao: the columns and caps draw as two multi-meshes, so the node count is
 # the thirty lanterns; the shoulder clearance is checked on the batch data too.
 assert(g.scene_props.size() == 30)
 for prop in g.scene_props: assert(absf(prop.position.x) >= 5.19)
 var batched_instances := 0
 for b in g.batched_props:
  for i in range(b.base_x.size()):
   assert(absf(b.base_x[i]) >= 5.19)
   batched_instances += 1
 assert(batched_instances == 120) # C2399ar: columns, caps and the thirty lantern globes
 g.options.stars = false
 g.apply_options()
 for moon in g.moons: assert(not moon.visible)
 g.options.stars = true
 g.running = true
 g.apply_options()
 for moon in g.moons: assert(moon.visible)
 g.show_beat("Menu","A long narrative paragraph","START")
 for moon in g.moons: assert(not moon.visible)
 g.apply_options()
 for moon in g.moons: assert(not moon.visible)
 g.apply_world(0)
 for moon in g.moons: assert(not moon.visible)
 g.start_level()
 for moon in g.moons: assert(moon.visible)
 g.toggle_pause()
 for moon in g.moons: assert(not moon.visible)
 g.toggle_pause()
 for moon in g.moons: assert(moon.visible)
 g.apply_world(0)
 g.options.stars = true
 g.options.light = false
 g.apply_options()
 assert(g.sky_stars.visible)
 for moon in g.moons: assert(moon.visible)
 g.options.light = true
 g.apply_options()
 assert(not g.sky_stars.visible)
 for moon in g.moons: assert(moon.visible)
 g.options.stars = false
 g.apply_options()
 assert(not g.sky_stars.visible)
 for moon in g.moons: assert(not moon.visible)
 # The moving streak is part of the sky option, independent of bonus stars.
 g.options.motion_system = false
 g.options.sound = false
 for flags in [[true,false,false], [false,false,false], [true,true,false], [true,false,true]]:
  g.options.stars = true
  g.options.light = false
  g.options.motion = false
  g.apply_options()
  g.shoot_star_next = 0.01
  g._process(0.02)
  assert(is_instance_valid(g.shoot_star), "full motion with sky on still spawns the ambient streak")
  var streak: ColorRect = g.shoot_star
  g.options.stars = flags[0]
  g.options.light = flags[1]
  g.options.motion = flags[2]
  g.apply_options()
  var allowed: bool = flags[0] and not flags[1] and not flags[2]
  assert(streak.visible == allowed, "the new option hides any already-visible streak")
  g.clear_ambient_star()
  g.shoot_star_next = 0.01
  g._process(0.02)
  assert(is_instance_valid(g.shoot_star) == allowed, "only full-motion sky on can start a streak")
  g.clear_ambient_star()
 # Start outside both supported screen shapes and keep the same horizontal speed.
 g.options.stars = true
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 # Phase color washes remain visible without tinting labels or catching touches.
 g.flash_phase(Color(1.0, 0.65, 0.35))
 g.update_feel(1.0 / 60.0)
 assert(g.phase_flash.visible and is_equal_approx(g.phase_flash.color.a, 0.34 * 29.0 / 30.0))
 assert(g.phase_flash.get_index() < g.hud.get_index() and g.phase_flash.get_index() < g.dimmer.get_index())
 assert(g.phase_flash.mouse_filter == Control.MOUSE_FILTER_IGNORE)
 g.update_feel(0.5)
 assert(not g.phase_flash.visible)
 g.flash_gold_beat()
 g.update_feel(0.2)
 assert(g.gold_flash.visible and is_equal_approx(g.gold_flash.color.a, 0.2))
 assert(g.dimmer.get_index() < g.gold_flash.get_index() and g.gold_flash.get_index() < g.panel.get_index())
 assert(g.gold_flash.mouse_filter == Control.MOUSE_FILTER_IGNORE)
 g.update_feel(0.5)
 assert(not g.gold_flash.visible)
 for dim in [Vector2i(390,844), Vector2i(1082,500)]:
  root.size = dim
  for i in range(3): await process_frame
  g.shoot_star_next = 0.01
  g._process(0.02)
  var streak: ColorRect = g.shoot_star
  assert(is_instance_valid(streak) and g.shoot_star_from.x == root.get_visible_rect().size.x + 40.0)
  assert(streak.get_index() < g.dimmer.get_index() and streak.get_index() < g.pause_button.get_index(), "sky draws behind HUD and cards")
  assert(streak.mouse_filter == Control.MOUSE_FILTER_IGNORE, "sky cannot intercept controls")
  if dim.x > dim.y:
   assert(g.shoot_star_to.y <= root.get_visible_rect().size.y * 300.0 / 844.0, "short-landscape streak stays in the sky for the whole pass")
  else:
   assert(is_equal_approx(g.shoot_star_to.y - g.shoot_star_from.y, 130.0), "portrait arc is unchanged")
  var trail: Vector2 = g.shoot_star_from - g.shoot_star_to
  assert(absf(angle_difference(streak.rotation, trail.angle())) < 0.01, "the streak trails its actual path in both viewport shapes")
  var old_x := streak.position.x
  g._process(0.15)
  assert(absf(old_x - streak.position.x - 85.0) < 0.05, "viewport changes the path length, not the travel speed")
  var next_streak: float = g.shoot_star_next
  g.toggle_pause()
  assert(g.shoot_star == null and not streak.visible, "the Pause card clears a streak already in flight")
  g._process(0.1)
  assert(g.shoot_star == null and g.shoot_star_next == next_streak, "the streak clock stops while paused")
  g.toggle_pause()
  g._process(0.1)
  assert(g.shoot_star == null and g.shoot_star_next < next_streak, "Resume continues the normal streak interval")
 g.options.stars = false
 g.apply_options()
 g.open_settings()
 var list = g.popup_stack.back().get_child(0).get_child(0)
 var sky_note := ""
 for child in list.get_children():
  if child is Label and child.text.begins_with("Off: hides moons and sky stars."):
   sky_note = child.text
 assert(sky_note.split("\n") == PackedStringArray([
  "Off: hides moons and sky stars.",
  "Moons only: leave on and turn on Fewer visual effects.",
  "Guardian bonus stars still appear."
 ]))
 # The open-sky Moonbridge (Classic/Chase) has lantern rails; chapters and Light do not.
 g.options.light = false
 g.apply_world(-1)
 assert(g.bridge_rail.visible and g.bridge_rail.get_child_count() == 3)
 for piece in g.bridge_rail.get_children(): assert(piece.multimesh.instance_count == 22)
 g.apply_world(0)
 assert(not g.bridge_rail.visible)
 g.options.light = true
 g.apply_world(-1)
 assert(not g.bridge_rail.visible)
 print("PASS six themed shader skies/terrain/lunar relief, independent moons and stars, and Settings guidance")
 quit()
