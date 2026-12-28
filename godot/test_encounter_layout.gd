extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 3
 g.start_level()
 var hazard=g.box(Vector3.ONE,Vector3(0,0,-3),Color.WHITE)
 hazard.set_meta("kind","low");g.entities.append(hazard)
 g.pending_advance = true
 # C2016: the beat card hides the live HUD, so an in-flight spark goes with it.
 g.spawn_collect_spark(g.player.position)
 assert(g.collect_sparks.size() == 1)
 g.show_beat("Storm Sea","Wake a friend with a kind word.","SPEAK KINDLY TO THE TURTLE")
 assert(g.collect_sparks.is_empty(), "a beat card clears an in-flight pickup spark")
 g.show_story_encounter(3)
 assert(not hazard.visible)
 assert(g.entities.has(hazard))
 assert(not g.player.visible)
 assert(not g.fresh_button.visible and not g.sound_button.visible and not g.options_button.visible and not g.stats_button.visible)
 for size in [Vector2(390,819),Vector2(1280,800),Vector2(844,390)]:
  g.layout_encounter(size)
  var before = g.story_props[0].position
  g.layout_encounter(size)
  assert(g.story_props[0].position.is_equal_approx(before))
 g.options.buttons = false
 g.options.stars = true
 g.on_action()
 assert(not g.controls.visible)
 for moon in g.moons: assert(moon.visible)
 assert(g.player.visible and g.story_props.is_empty() and g.unlock)
 assert(g.entities.size()==2) # Accepted Sea crossing now owns two authored hazards.
 g.options.stars = false
 g.pending_advance = true
 g.show_beat("Piece","Cross","CONTINUE")
 g.begin_unlock()
 for moon in g.moons: assert(not moon.visible)
 assert(not g.controls.visible)
 for stage in range(5):
  g.level=stage;g.start_level()
  var prop=g.box(Vector3.ONE,Vector3(0,0,-3),Color.WHITE)
  prop.set_meta("kind","low");g.entities.append(prop)
  g.show_story_encounter(stage)
  assert(not prop.visible)
 g.start_level()
 assert(g.entities.is_empty())
 g.toggle_pause()
 assert(g.sound_button.visible and g.options_button.visible and g.stats_button.visible)
 g.return_menu()
 assert(g.sound_button.visible and g.options_button.visible and g.stats_button.visible)
 # C2399cb: the dimmer fades in over 0.12s now, so a card is not dimmed on the
 # very frame it appears. Settle the fade before checking the dim level.
 g.update_dimmer_fade(0.5)
 assert(is_equal_approx(g.dimmer.color.a,0.78) and is_equal_approx(g.dim_fade_target,0.78))
 print("PASS dedicated kindness beat, one action, actor visibility, resize idempotence and restored run/menu")
 quit()
