extends SceneTree
# C2400a: a repeat run of the same Meadow reuses the field it already built
# instead of rebuilding it. This measures the start cost twice and proves the
# reused field is exactly the field a fresh build produces (the build is
# deterministic, so the arrays must match element for element).
func _init(): call_deferred("run")
var g
func snapshot() -> Array:
 var out: Array = []
 for b in g.batched_props:
  if not is_instance_valid(b): out.append("freed"); continue
  out.append([b.base_z.duplicate(), b.base_y.duplicate()])
 return out
func same(a: Array, b: Array) -> bool:
 if a.size() != b.size(): return false
 for i in range(a.size()):
  if typeof(a[i]) != TYPE_ARRAY or typeof(b[i]) != TYPE_ARRAY: return false
  var az: PackedFloat32Array = a[i][0]
  var bz: PackedFloat32Array = b[i][0]
  var ay: PackedFloat32Array = a[i][1]
  var by: PackedFloat32Array = b[i][1]
  if az.size() != bz.size() or ay.size() != by.size(): return false
  for k in range(az.size()):
   if az[k] != bz[k] or ay[k] != by[k]: return false
 return true
func start_timed() -> float:
 var t0 := Time.get_ticks_usec()
 g.start_level()
 g.stop_audio()
 return (Time.get_ticks_usec() - t0) / 1000.0
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 root.size = Vector2i(390, 844)
 for i in range(6): await process_frame
 g.mode = "story"; g.level = 0; g.pieces = g.PIECES.duplicate()
 var first := start_timed()
 for f in range(30): g._process(1.0/60.0); await process_frame
 var built := snapshot()
 print("first start ms=", snappedf(first, 0.1), " batches=", g.batched_props.size(), " built_index=", g.props_built_index)
 # scroll the field a little so a reused field would visibly differ if it were
 # not reset
 for f in range(120): g._process(1.0/60.0); await process_frame
 g.return_menu()
 for i in range(8): await process_frame
 var second := start_timed()
 for f in range(30): g._process(1.0/60.0); await process_frame
 var reused := snapshot()
 print("second start ms=", snappedf(second, 0.1), " batches=", g.batched_props.size(), " reused_matches_fresh=", same(built, reused))
 g.return_menu()
 for i in range(8): await process_frame
 # force a real rebuild for the comparison baseline
 g.props_built_index = -1
 var fresh_ms := start_timed()
 for f in range(30): g._process(1.0/60.0); await process_frame
 var fresh := snapshot()
 print("forced rebuild ms=", snappedf(fresh_ms, 0.1), " rebuild_matches_reused=", same(fresh, reused))
 print("done")
 quit()
