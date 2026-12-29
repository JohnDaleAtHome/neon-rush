extends SceneTree
# C2400s: the field reuse keeps nodes alive between runs, so a long session of
# starts, menus, mode switches and option flips is where a leak or a stale
# field would show. This runs 40 transitions and checks after each one that the
# prop counts match what that level builds and that nothing accumulates.
func _init(): call_deferred("run")
var g
var rng := RandomNumberGenerator.new()
var first_offset = null
func expected(index: int, light: bool) -> Array:
 if light or index < 0: return [0, 0]
 match index:
  0: return [8, 75]
  1: return [3, 0]
  2: return [0, 0]
  3: return [1, 0]
  4: return [3, 0]
  5: return [3, 30]
 return [-1, -1]
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 rng.seed = 424242
 var bad := 0
 var max_children := 0
 for step in range(40):
  var pick := rng.randi_range(0, 9)
  var light: bool = rng.randf() < 0.15
  g.options.light = light
  var index := -1
  if pick <= 5:
   g.mode = "story"; g.level = pick; g.pieces = g.PIECES.slice(0, pick); index = pick
  elif pick == 6:
   g.mode = "daily"; g.level = 0; g.pieces = []; index = 0
  elif pick == 7:
   g.mode = "mission"; g.level = 0; g.pieces = []; index = 0
  else:
   g.mode = "hard"; g.level = 0; g.pieces = []; index = -1
  g.start_level(); g.stop_audio()
  for f in range(3): g._process(1.0/60.0); await process_frame
  var want := expected(index, light)
  var got := [g.batched_props.size(), g.scene_props.size()]
  if want != [-1, -1] and got != want:
   print("!! step ", step, " mode=", g.mode, " level=", g.level, " light=", light, " expected ", want, " got ", got)
   bad += 1
  # count every batch node actually parented to main, so a stashed-but-not-freed
  # node would show up as an extra
  var batches := 0
  for c in g.get_children():
   # only the tracked prop batches: the scene also holds decorative MultiMeshes,
   # and a batch freed this frame is still a child until the queue drains
   if c is MultiMeshInstance3D and not c.is_queued_for_deletion() and c.get("kind") != null and String(c.get("kind")) != "":
    batches += 1
  # the scene also holds a fixed set of decorative MultiMeshes that carry a
  # kind but are not prop batches, so compare the OFFSET: if it grows, a prop
  # batch is being orphaned or kept alive when it should be freed
  var offset: int = batches - g.batched_props.size()
  if first_offset == null: first_offset = offset
  elif offset != first_offset:
   print("!! step ", step, " batch offset drifted: parented=", batches, " tracked=", g.batched_props.size(), " offset=", offset, " first=", first_offset)
   bad += 1
  max_children = maxi(max_children, g.get_child_count())
  g.return_menu()
  for i in range(4): await process_frame
 print("transitions=40 problems=", bad, " max_children=", max_children)
 print("done")
 quit()
