extends SceneTree
# W21 performance pass: frame budget at phone size.
# This suite runs headless in the batch, where the dummy renderer reports
# zero draw calls, so it enforces the STRUCTURAL drivers of render cost:
# per-world prop counts and the light-quality stripping ratio. The rendered
# counter budgets (draw calls / primitives at 390x844) are enforced by
# tools/perf_probe.gd, which fails on breach - re-run it rendered whenever
# scenery or props change. Measured basis Dec 1
# (docs/w21-render-measurements.json):
#   meadow 149 props, 282 calls / 222k prim (heaviest world)
#   meadow light 60 calls / 23k prim (quality escape hatch)
# Prop caps are the measured counts plus ~15% headroom.
const PROP_CAPS := {"meadow": 171, "dunes": 120, "grove": 120, "sea": 120, "comet": 120, "palace": 140}

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(8): await process_frame
 g.options.light = false
 var names = ["meadow", "dunes", "grove", "sea", "comet", "palace"]
 var full_meadow = 0
 for w in range(6):
  g.apply_world(w)
  await process_frame
  var props = g.scene_props.size()
  if w == 0: full_meadow = props
  assert(props <= PROP_CAPS[names[w]], "%s props %d <= %d" % [names[w], props, PROP_CAPS[names[w]]])
 # the light-quality escape hatch keeps stripping most dressing
 g.options.light = true
 g.apply_world(0)
 await process_frame
 var light_meadow = g.scene_props.size()
 assert(light_meadow < full_meadow * 0.7, "light meadow props %d well below full %d" % [light_meadow, full_meadow])
 print("PASS test_render_budget")
 quit()
