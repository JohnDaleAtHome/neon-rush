extends SceneTree
# C2400b: the reuse now covers every level, not just the Meadow. For each story
# level and endless mode: build the field, start again (reuse), and prove the
# reused field is element-exact to the one that was built.
func _init(): call_deferred("run")
var g
func snap() -> Array:
 var out: Array = []
 for b in g.batched_props:
  if not is_instance_valid(b): out.append("freed"); continue
  out.append([b.base_z.duplicate(), b.base_y.duplicate()])
 for p in g.scene_props:
  if not is_instance_valid(p): out.append("freed"); continue
  out.append([p.position, p.rotation, p.scale])
 return out
func same(a: Array, b: Array) -> bool:
 if a.size() != b.size(): return false
 for i in range(a.size()):
  if a[i] is Array and a[i].size() == 2 and a[i][0] is PackedFloat32Array:
   var az: PackedFloat32Array = a[i][0]; var bz: PackedFloat32Array = b[i][0]
   var ay: PackedFloat32Array = a[i][1]; var by: PackedFloat32Array = b[i][1]
   if az.size() != bz.size(): return false
   for k in range(az.size()):
    if az[k] != bz[k] or ay[k] != by[k]: return false
  else:
   if a[i][0] != b[i][0] or a[i][1] != b[i][1] or a[i][2] != b[i][2]: return false
 return true
func one(tag: String, mode: String, level: int):
 g.mode = mode; g.level = level; g.pieces = g.PIECES.slice(0, level)
 var t0 := Time.get_ticks_usec()
 g.start_level(); g.stop_audio()
 var first := (Time.get_ticks_usec() - t0) / 1000.0
 # capture before any frame runs: the field scrolls, so an advanced snapshot
 # would differ for reasons that have nothing to do with the reuse
 var built := snap()
 for f in range(20): g._process(1.0/60.0); await process_frame
 g.return_menu()
 for i in range(8): await process_frame
 g.mode = mode; g.level = level; g.pieces = g.PIECES.slice(0, level)
 var t1 := Time.get_ticks_usec()
 g.start_level(); g.stop_audio()
 var second := (Time.get_ticks_usec() - t1) / 1000.0
 var reused := snap()
 for f in range(20): g._process(1.0/60.0); await process_frame
 print(tag, ": first=", snappedf(first,0.1), "ms repeat=", snappedf(second,0.1), "ms props=", g.batched_props.size(), "+", g.scene_props.size(), " exact=", same(built, reused))
 g.return_menu()
 for i in range(8): await process_frame
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 for level in range(6):
  await one("story L%d %s" % [level + 1, g.LEVEL_NAMES[level]], "story", level)
 for mode in ["easy", "normal", "hard", "chase", "daily", "mission"]:
  await one(mode, mode, 0)
 print("done")
 quit()
