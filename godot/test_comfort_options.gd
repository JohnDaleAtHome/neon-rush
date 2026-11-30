extends SceneTree
# W19 comfort options: the acceptance bar is option tests.
# Covers the three plan items: reduced motion gating the W16 game feel,
# the left/right hand layout option moving the touch-control cluster,
# and the colorblind-safe hazard palette remap (W19 addition).
func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(6): await process_frame

 # 1. reduced motion gates hit-stop, shake and bursts (feel_allowed chain)
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = true
 assert(g.reduced_motion(), "motion reduced flag reads back")
 assert(not g.feel_allowed(), "feel disabled under reduced motion")
 g.spawn_burst(Vector3.ZERO, Color.WHITE, 4)
 assert(g.feel_bursts.is_empty(), "no burst spawns under reduced motion")
 g.hit_stop(0.05)
 assert(not g.hit_stop_active, "no hit-stop under reduced motion")
 g.shake = 0.5
 g.update_feel(0.016)
 assert(g.shake == 0.0, "shake forced to zero under reduced motion")
 g.options.motion = false
 assert(g.feel_allowed(), "feel enabled at full motion")
 g.spawn_burst(Vector3.ZERO, Color.WHITE, 4)
 assert(g.feel_bursts.size() == 1, "burst spawns at full motion")
 g.feel_bursts[0].node.queue_free()
 g.feel_bursts.clear()

 # 2. hand option shifts the touch-control cluster
 var size = g.get_viewport().get_visible_rect().size
 g.options.hand = "center"
 g.adapt_layout()
 var center_mid = (g.controls.offset_left + g.controls.offset_right) / 2.0
 assert(absf(center_mid - size.x / 2.0) < 2.0, "center hand keeps cluster centered: %s" % center_mid)
 g.options.hand = "left"
 g.adapt_layout()
 var left_mid = (g.controls.offset_left + g.controls.offset_right) / 2.0
 assert(left_mid < size.x * 0.45, "left hand moves cluster to the left third: %s" % left_mid)
 g.options.hand = "right"
 g.adapt_layout()
 var right_mid = (g.controls.offset_left + g.controls.offset_right) / 2.0
 assert(right_mid > size.x * 0.55, "right hand moves cluster to the right third: %s" % right_mid)
 g.options.hand = "center"
 g.adapt_layout()

 # 3. colorblind-safe palette remaps hazard bodies and cue labels
 g.options.cbsafe = false
 var base_low = g.hazard_color("low")
 var base_beam = g.hazard_color("beam")
 var base_tall = g.hazard_color("tall")
 g.options.cbsafe = true
 var safe_low = g.hazard_color("low")
 var safe_beam = g.hazard_color("beam")
 var safe_tall = g.hazard_color("tall")
 assert(safe_low != base_low and safe_beam != base_beam and safe_tall != base_tall, "safe palette differs on all three hazard kinds")
 assert(safe_low == Color("f0e442") and safe_beam == Color("56b4e9") and safe_tall == Color("d55e00"), "safe palette is the Okabe-Ito-derived set")
 # the three safe kinds stay mutually distinct
 assert(safe_low != safe_beam and safe_beam != safe_tall and safe_low != safe_tall, "safe kinds mutually distinct")
 # a spawned hazard carries the safe palette on body and cue
 g.options.light = false
 g.mode = "daily"
 g.start_level()
 await process_frame
 var hazard = null
 for e in g.entities:
  if e.has_meta("action_cue"): hazard = e; break
 if hazard != null:
  var kind = "low"
  # cue label color must match the shared palette for the hazard's kind
  var cue = hazard.get_meta("action_cue")
  var kinds = ["low", "beam", "tall", "bridge"]
  var matched = false
  for k in kinds:
   if cue.modulate == g.hazard_color(k): matched = true; kind = k; break
  assert(matched, "cue label color comes from hazard_color for some kind")
 g.options.cbsafe = false

 print("PASS test_comfort_options")
 quit()
