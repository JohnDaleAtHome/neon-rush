extends SceneTree
# C2297 probe: how many pixels tall the JUMP/SLIDE/DODGE word is at the moment
# a player has to read it. Measures the real Label3D height on screen at a range
# of distances, for the endless top speed (38 m/s) and Story speed (12 m/s).
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(20): await process_frame
 var cam: Camera3D = g.camera
 var label := Label3D.new()
 label.text = "JUMP"
 label.font_size = 44
 label.pixel_size = 0.008
 label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 g.add_child(label)
 print("label fixed_size=%s pixel_size=%.4f font=%d" % [str(label.fixed_size), label.pixel_size, label.font_size])
 for z in [60.0, 45.0, 34.0, 23.0, 15.0, 8.0, 3.0]:
  label.global_position = Vector3(0, 0.9, -z)
  await process_frame
  var top := cam.unproject_position(label.global_position + Vector3(0, 0.35, 0))
  var bottom := cam.unproject_position(label.global_position - Vector3(0, 0.35, 0))
  var px: float = absf(top.y - bottom.y)
  print("Z %.0fm  word_height_px=%.1f  lead_at_12=%.2fs  lead_at_38=%.2fs" % [z, px, z / 12.0, z / 38.0])
 quit(0)
