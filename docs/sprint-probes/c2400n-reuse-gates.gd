extends SceneTree
# C2400n: the field reuse has to fall back to a rebuild whenever something the
# build depends on changed. This drives the two option gates the code claims
# (motion, light) plus a level switch, and checks the field is either reused
# exactly or rebuilt exactly - never a stale mix.
func _init(): call_deferred("run")
var g
func snap() -> Array:
 var out: Array = []
 for b in g.batched_props:
  out.append([b.base_z.duplicate(), b.base_y.duplicate()])
 for p in g.scene_props:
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
func start(level: int) -> void:
 g.mode = "story"; g.level = level; g.pieces = g.PIECES.slice(0, level)
 g.start_level(); g.stop_audio()
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 start(0)
 var base := snap()
 print("built props=", g.batched_props.size(), "+", g.scene_props.size())
 # 1. same level, same options -> reuse
 g.return_menu(); for i in range(6): await process_frame
 start(0)
 print("reuse same options: exact=", same(base, snap()), " props=", g.batched_props.size(), "+", g.scene_props.size())
 # 2. motion toggled between runs -> must rebuild, and the rebuilt field must
 #    match a fresh build under the new option
 g.return_menu(); for i in range(6): await process_frame
 g.options.motion = true
 start(0)
 var motion_on := snap()
 print("after motion toggle: props=", g.batched_props.size(), "+", g.scene_props.size(), " changed_from_base=", not same(base, motion_on))
 g.return_menu(); for i in range(6): await process_frame
 start(0)
 print("reuse under motion on: exact=", same(motion_on, snap()))
 g.options.motion = false
 # 3. light mode frees the props entirely
 g.return_menu(); for i in range(6): await process_frame
 g.options.light = true
 start(0)
 print("light on: props=", g.batched_props.size(), "+", g.scene_props.size())
 g.return_menu(); for i in range(6): await process_frame
 g.options.light = false
 start(0)
 print("light off again: props=", g.batched_props.size(), "+", g.scene_props.size(), " exact_vs_base=", same(base, snap()))
 # 4. level switch and back
 g.return_menu(); for i in range(6): await process_frame
 start(1)
 var dunes := snap()
 g.return_menu(); for i in range(6): await process_frame
 start(0)
 print("level switch back: exact_vs_base=", same(base, snap()), " (dunes differed=", not same(dunes, snap()), ")")
 print("done")
 quit()
