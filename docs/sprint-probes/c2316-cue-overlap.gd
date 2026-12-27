extends SceneTree
# C2316: two action words collide when their projected positions are close, whatever
# their distances are. usage: -s docs/sprint-probes/c2316-cue-overlap.gd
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
 print("FAR_PAIR near=%.2f far=%.2f vis=%s/%s" % [_alpha(a), _alpha(b), str(_vis(a)), str(_vis(b))])
 a.position.z = -10.0; b.position.z = -12.0
 g.refresh_hazard_cues()
 print("NEAR_PAIR near=%.2f far=%.2f" % [_alpha(a), _alpha(b)])
 a.position.z = -12.5; b.position.z = -36.5
 g.refresh_hazard_cues()
 print("NEAR_FAR near=%.2f far=%.2f" % [_alpha(a), _alpha(b)])
 a.position.z = -40.0; b.position.z = -46.0; b.set_meta("lane", 1)
 g.refresh_hazard_cues()
 print("FAR_SAME_LANE near=%.2f far=%.2f" % [_alpha(a), _alpha(b)])
 a.position.z = -40.0; b.position.z = -42.0; b.set_meta("lane", 2)
 g.entities.erase(b)
 g.refresh_hazard_cues()
 print("FAR_ALONE a=%.2f" % _alpha(a))
 quit(0)
func _hazard(g, lane: int, z: float) -> MeshInstance3D:
 var h := MeshInstance3D.new()
 h.position = Vector3(g.LANES[lane], 0.0, z)
 h.set_meta("kind", "low"); h.set_meta("lane", lane)
 g.add_child(h); g.entities.append(h)
 return h
func _vis(h) -> bool:
 var cue = h.get_meta("action_cue", null)
 return cue.visible if cue is Label3D else false
func _alpha(h) -> float:
 var cue = h.get_meta("action_cue", null)
 return cue.modulate.a if cue is Label3D else -1.0
