extends SceneTree
# C2321: does the far-cue dim ease instead of snapping when a nearer word appears?
# usage: -s docs/sprint-probes/c2321-dim-ease.gd
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound = false
 g.mode = "normal"; g.start_level()
 var far := _hazard(g, 1, -40.0)
 g.add_cue(far, "low")
 g.refresh_hazard_cues()
 print("alone alpha=%.2f" % _alpha(far))
 var near := _hazard(g, 2, -14.0)
 g.add_cue(near, "low")
 var samples := []
 for i in range(14):
  g.refresh_hazard_cues()
  samples.append("%.2f" % _alpha(far))
  g._process(1.0/60.0)
  await process_frame
 print("ease samples=" + ",".join(samples))
 g.entities.erase(near)
 var back := []
 for i in range(14):
  g.refresh_hazard_cues()
  back.append("%.2f" % _alpha(far))
  g._process(1.0/60.0)
  await process_frame
 print("restore samples=" + ",".join(back))
 quit(0)
func _hazard(g, lane: int, z: float) -> MeshInstance3D:
 var h := MeshInstance3D.new()
 h.position = Vector3(g.LANES[lane], 0.0, z)
 h.set_meta("kind", "low"); h.set_meta("lane", lane)
 g.add_child(h); g.entities.append(h)
 return h
func _alpha(h) -> float:
 var cue = h.get_meta("action_cue", null)
 return cue.modulate.a if cue is Label3D else -1.0
