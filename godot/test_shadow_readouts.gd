extends SceneTree
# C1829: locks the Shadow readouts added today - the tracked closest gap, the
# breathing-room count, the HUD treat count in the danger band and the longer
# streak callout - so a later text change cannot quietly drop them.
func _init(): call_deferred("run")
func treat(g):
 var orb = g.box(Vector3.ONE, Vector3(0,1,0), Color.WHITE)
 orb.set_meta("kind","orb")
 g.entities.append(orb)
 g._process(0.01)
func near(g, x):
 var h = g.box(Vector3.ONE, Vector3(x,0,0), Color.WHITE)
 h.set_meta("kind","tall")
 g.entities.append(h)
 g._process(0.08)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 # The closest gap tracks the minimum and starts fresh each run.
 assert(g.closest_shadow_gap == g.SHADOW_INITIAL_GAP and g.shadow_reliefs == 0)
 g.shadow_gap = 8.4
 g._process(0.01)
 assert(g.closest_shadow_gap < 8.4 and g.closest_shadow_gap > 8.3)
 g.shadow_gap = 12.6
 g._process(0.01)
 assert(g.closest_shadow_gap < 8.4, "a wider gap never overwrites the closest one")
 # The danger row names the treats that clear the band.
 g.shadow_gap = 4.2
 g._process(0.01)
 g.update_hud()
 assert("TOO CLOSE! 2 treats" in g.hud.text, g.hud.text)
 g.shadow_gap = 5.9
 g.update_hud()
 assert("TOO CLOSE! 1 treat" in g.hud.text, g.hud.text)
 g.shadow_gap = 7.5
 g.update_hud()
 # C1923: inside the 6-14m band the live HUD also names the seconds until the
 # gap turns dangerous, the same number the pause card gives.
 assert(g.hud.text.ends_with("Shadow 7.5m · TOO CLOSE in 1.4s"), g.hud.text)
 assert(g.hud.text.count("Shadow") == 1, "the countdown stays on the shadow line")
 # The last tenth still warns without rounding to zero or claiming a catch.
 g.shadow_gap = 6.02
 g.update_hud()
 assert(g.hud.text.ends_with("Shadow 6.0m · TOO CLOSE in <0.1s"), g.hud.text)
 g.toggle_pause()
 assert("TOO CLOSE in <0.1s" in g.message.text, g.message.text)
 g.toggle_pause()
 g._process(0.05)
 assert(is_equal_approx(g.shadow_gap, 5.965) and "TOO CLOSE! 1 treat" in g.hud.text)
 # C2192: every state of the shadow row clears the pause button's column, so
 # the treat count that clears the band is never hidden behind it.
 var shadow_font: Font = g.hud.get_theme_default_font()
 var shadow_size: int = g.hud.get_theme_font_size("font_size")
 var shadow_limit: float = g.pause_button.position.x - 12.0 - g.hud.position.x
 for gap in [20.0, 13.9, 12.4, 9.0, 6.02, 5.99, 4.2, 2.6]:
  g.shadow_gap = gap
  g.update_hud()
  var shadow_rows: PackedStringArray = g.hud.text.split("\n")
  var shadow_row: String = str(shadow_rows[shadow_rows.size() - 1])
  var row_width: float = shadow_font.get_string_size(shadow_row, HORIZONTAL_ALIGNMENT_LEFT, -1, shadow_size).x
  assert(row_width <= shadow_limit, "shadow row %s is %.1f wide, over the %.1f it may use" % [shadow_row, row_width, shadow_limit])
 g.shadow_gap = 2.6

 # One treat out of the band counts one breathing room and names the new gap.
 g.shadow_gap = 5.0
 g._process(0.01)
 treat(g)
 assert(g.shadow_reliefs == 1 and g.shadow_gap >= 6.0)
 g.update_hud()
 assert(g.status_label.text.begins_with("TREAT REPELLED SHADOW · ") and g.status_label.text.ends_with("m"), g.status_label.text)
 # The pause card carries both the closest gap and the treat count.
 g.shadow_gap = 4.4
 g._process(0.01)
 g.toggle_pause()
 assert("Closest Shadow 4.2m." in g.message.text, g.message.text)
 assert("2 more treats to clear TOO CLOSE." in g.message.text, g.message.text)
 g.toggle_pause()
 # The results card names the closest gap and the breathing rooms.
 g.hearts = 1
 g.score = 300
 g.distance = 90.0
 g.collected = 4
 g.elapsed = 18.0
 g.finish_run("A tall block took your last heart.")
 var card: String = g.message.text
 assert("Closest Shadow 4.2m" in card, card)
 assert("Closest Shadow 4.2m · breathing room earned 1 time" in card, card)
 # A historical near-catch must not round to the catch threshold, and a
 # near-warning escape must not read as if Shadow never entered the band.
 for example in [[2.531, "2.6m"], [5.991, "5.9m"]]:
  g.start_level()
  g.spawn_time = 999.0
  g.shadow_gap = example[0]
  g._process(0.01)
  var unrounded: float = g.closest_shadow_gap
  assert(g.running and is_equal_approx(unrounded, float(example[0]) - 0.011))
  # C2192: inside the band the cue leads, so the gap trails the treat count.
  assert(example[1] in g.hud.text)
  for i in range(3): treat(g)
  assert(g.shadow_reliefs == 1)
  g.toggle_pause()
  assert(("Closest Shadow " + example[1]) in g.message.text and g.closest_shadow_gap <= unrounded)
  g.toggle_pause()
  g.finish_run("A tall block took your last heart.")
  assert(("Closest Shadow " + example[1]) in g.message.text)
 # C2399u: on a CAUGHT card the closest-gap bit is dropped (C1819), so the
 # breathing-room bit starts the line - it has to read as a sentence there.
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 5.8
 g._process(0.01)
 treat(g)
 assert(g.shadow_reliefs == 1, "one treat inside the band earns a breathing room")
 g.shadow_gap = 2.4
 for i in range(20): g._process(0.01)
 assert("CAUGHT" in g.message.text, g.message.text)
 assert("\nBreathing room earned 1 time" in g.message.text, g.message.text)
 # C1832: the pause card names the Chase distance record, with the gap when
 # the run is within a tenth of it and the record once it passes.
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.stats["chase"] = {"best": 900, "distance": 200, "runs": 4}
 g.score = 400
 g.collected = 4
 g.elapsed = 20.0
 g.shadow_gap = 12.0
 g.distance = 190.0
 g._process(0.01)
 g.toggle_pause()
 assert("11m to beat best distance." in g.message.text, g.message.text)
 g.toggle_pause()
 g.distance = 199.9
 g.toggle_pause()
 assert("2m to beat best distance." in g.message.text, g.message.text)
 g.toggle_pause()
 g.distance = 200.8
 g.toggle_pause()
 assert("Best distance matched · 1m to beat it." in g.message.text and not "Distance record" in g.message.text, g.message.text)
 g.toggle_pause()
 g.distance = 30.0
 g._process(0.01)
 g.toggle_pause()
 assert("Best distance 200m." in g.message.text, g.message.text)
 g.toggle_pause()
 g.distance = 240.0
 g._process(0.01)
 g.toggle_pause()
 assert("Distance record · best 200m." in g.message.text, g.message.text)
 g.toggle_pause()
 g.stats["chase"] = {"distance": 200, "runs": 4}
 g.distance = 190.0
 g.toggle_pause()
 assert("11m to beat best distance." in g.message.text and "Best: 0" not in g.message.text, g.message.text)
 g.toggle_pause()
 # The streak callout holds longer than the first dodge's.
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 near(g, 1.4)
 assert(g.pickup_feedback == "+15 NEAR MISS" and is_equal_approx(g.pickup_feedback_time, 0.9))
 near(g, 1.4)
 assert(g.pickup_feedback == "+15 NEAR MISS x2" and is_equal_approx(g.pickup_feedback_time, 1.2))
 # C2197: a Chase run that survives a close Shadow keeps the closest gap as a
 # record to beat; the catch itself never counts.
 g.mode = "chase"
 g.stats.erase("chase")
 g.start_level()
 g.set_process(false)
 g.closest_shadow_gap = 7.4
 g.shadow_gap = 9.0
 g.finish_run("A tall block ended the run.")
 assert(is_equal_approx(float(g.stats.chase.get("closest", 0.0)), 7.4), str(g.stats.chase))
 g.start_level()
 g.set_process(false)
 g.closest_shadow_gap = 2.6
 g.finish_run("The Shadow caught up.", "CAUGHT")
 assert(is_equal_approx(float(g.stats.chase.get("closest", 0.0)), 7.4), "a catch never sets the record")
 g.start_level()
 g.set_process(false)
 g.closest_shadow_gap = 5.1
 g.shadow_gap = 8.0
 g.finish_run("An arch ended the run.")
 assert(is_equal_approx(float(g.stats.chase.get("closest", 0.0)), 5.1), str(g.stats.chase))
 assert("Closest Shadow survived: 5.1m" in g.mode_records_text("chase", g.stats.chase))
 print("PASS shadow readouts: closest gap, breathing rooms, HUD treat count, streak callout, survived record")
 quit()
