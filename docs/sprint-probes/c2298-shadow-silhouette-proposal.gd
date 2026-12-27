extends SceneTree
# C2298 proposal mockup (not a game change): what a Shadow body behind the
# player would look like as the gap closes on Shadow Comet. Draws a plain dark
# capsule at the live gap distance and captures one frame per gap. Nothing here
# touches gameplay; the frames exist so Vic can judge the idea before it is built.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=4; g.start_level()
 for i in range(60*4):
  g._process(1.0/60.0)
  if not g.running: break
  g.shadow_gap = 12.0
  for e in g.entities.duplicate():
   if is_instance_valid(e) and e.get_meta("kind","") in ["low","tall","beam","bridge","bolt","shot"]:
    g.entities.erase(e); e.queue_free()
 var mat := StandardMaterial3D.new()
 mat.albedo_color = Color(0.10, 0.03, 0.16)
 mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
 for gap in [8.0, 4.5, 2.6]:
  var body := MeshInstance3D.new()
  var cap := CapsuleMesh.new()
  cap.radius = 0.55
  cap.height = 1.7
  body.mesh = cap
  body.material_override = mat
  g.add_child(body)
  body.position = Vector3(g.player.position.x, 0.9, g.player.position.z + gap)
  g.shadow_gap = gap
  for k in range(3): await process_frame
  var path := "/tmp/look/c2298-silhouette-%.1fm.png" % gap
  root.get_viewport().get_texture().get_image().save_png(path)
  print("MOCK gap=%.1f saved=%s" % [gap, path])
  body.queue_free()
  for k in range(2): await process_frame
 quit(0)
