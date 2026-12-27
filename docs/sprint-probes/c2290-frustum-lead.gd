extends SceneTree
# C2290 probe: how much warning time a hazard gives at each run speed. The cue
# is a Label3D riding the hazard, so the lead is however long the hazard is on
# screen before it reaches the player. Measured from the real camera frustum
# rather than assumed: scan z from -60 to 0 and take the farthest point inside.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(20): await process_frame
 var cam: Camera3D = g.camera
 print("camera z=%.2f fov=%.1f far=%.1f" % [cam.global_position.z, cam.fov, cam.far])
 for lane_i in range(3):
  var entry := 0.0
  for zi in range(600, 0, -1):
   var z := -float(zi) / 10.0
   if cam.is_position_in_frustum(Vector3([-2.2, 0.0, 2.2][lane_i], 0.9, z)):
    entry = -z
    break
  var row := "lane %d entry_z=%.1f" % [lane_i, entry]
  for speed in [10.0, 12.0, 16.0, 19.0, 23.0, 32.0, 38.0]:
   row += "  %.0fm/s=%.2fs" % [speed, entry / speed]
  print(row)
 quit(0)
