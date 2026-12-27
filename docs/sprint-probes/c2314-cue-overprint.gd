extends SceneTree
# C2314: do two adjacent-lane action words overprint at range, and does the far one dim?
# usage: -s docs/sprint-probes/c2314-cue-overprint.gd
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound = false
 g.mode = "normal"; g.start_level()
 var a := _hazard(g, 1, -40.0)
 var b := _hazard(g, 2, -42.0)
 g.add_cue(a, "low"); g.add_cue(b, "low")
 g.refresh_hazard_cues()
 print("FAR_PAIR near_lane1_a=%.2f far_lane2_a=%.2f" % [_alpha(a), _alpha(b)])
 var shot: String = OS.get_cmdline_user_args()[0] if OS.get_cmdline_user_args().size() > 0 else ""
 if not shot.is_empty():
  for k in range(4): await process_frame
  root.get_viewport().get_texture().get_image().save_png(shot)
  print("SHOT " + shot)
 a.position.z = -10.0; b.position.z = -12.0
 g.refresh_hazard_cues()
 print("NEAR_PAIR near_lane1_a=%.2f far_lane2_a=%.2f" % [_alpha(a), _alpha(b)])
 a.position.z = -40.0; b.position.z = -42.0
 g.entities.erase(b)
 g.refresh_hazard_cues()
 print("FAR_ALONE a=%.2f" % _alpha(a))
 quit(0)
func _hazard(g, lane: int, z: float) -> MeshInstance3D:
 var h := MeshInstance3D.new()
 h.position = Vector3(g.LANES[lane], 0.0, z)
 h.set_meta("kind", "low")
 h.set_meta("lane", lane)
 g.add_child(h)
 g.entities.append(h)
 return h
func _alpha(h) -> float:
 var cue = h.get_meta("action_cue", null)
 return cue.modulate.a if cue is Label3D else -1.0
