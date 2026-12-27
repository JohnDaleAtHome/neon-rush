extends SceneTree
# C2313: does the ear sway keep running when the character is frozen for reduced motion?
# usage: -s docs/sprint-probes/c2313-ear-sway.gd -- <reduced:0|1>
func _init(): call_deferred("run")
func run():
 var reduced: bool = OS.get_cmdline_user_args()[0] == "1"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound = false
 g.options.motion = reduced
 g.options.light = false
 g.mode = "story"; g.level = 0; g.start_level()
 g.running = true
 for i in range(60): g._process(1.0/60.0)
 var mod = _find_modifier(g)
 if mod == null:
  print("NO EAR MODIFIER"); quit(0); return
 var skel: Skeleton3D = mod.get_skeleton()
 if skel == null:
  print("NO SKELETON"); quit(0); return
 var idx := skel.find_bone("Ear3.L")
 if idx < 0:
  print("NO EAR BONE"); quit(0); return
 var mp = load("res://scripts/visuals/motion_pref.gd")
 print("character_still=%s" % str(mp.character_still(mod) if mp.has_method("character_still") else "not-in-this-build"))
 var start: Vector3 = skel.get_bone_global_pose(idx).origin
 var maxd := 0.0
 for i in range(90):
  g._process(1.0/60.0)
  await process_frame
  var p: Vector3 = skel.get_bone_global_pose(idx).origin
  maxd = maxf(maxd, (p - start).length())
 print("C2313 reduced=%s early_window=%.5f" % [str(reduced), maxd])
 for i in range(120):
  g._process(1.0/60.0)
  await process_frame
 var late_start: Vector3 = skel.get_bone_global_pose(idx).origin
 var late := 0.0
 for i in range(90):
  g._process(1.0/60.0)
  await process_frame
  late = maxf(late, (skel.get_bone_global_pose(idx).origin - late_start).length())
 print("C2313 reduced=%s late_window=%.5f" % [str(reduced), late])
 quit(0)
func _find_modifier(n: Node):
 if n is SkeletonModifier3D: return n
 for c in n.get_children():
  var r = _find_modifier(c)
  if r != null: return r
 return null
