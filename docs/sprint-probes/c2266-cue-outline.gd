extends SceneTree
# C2266 probe: the same frozen frame with and without the action-word outline,
# so the only difference between the two images is the outline itself.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=2; g.start_level()
 for i in range(240): g._process(1.0/60.0)
 var cue: Label3D = null
 for h in g.entities:
  if is_instance_valid(h) and h.has_meta("action_cue"):
   var c: Label3D = h.get_meta("action_cue")
   if c.visible: cue = c; break
 if cue == null:
  print("NO_CUE"); quit(0); return
 g.set_process(false)
 cue.outline_size = 0
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2266-outline-off.png")
 cue.outline_size = 7
 cue.outline_modulate = Color(0.05,0.05,0.06,0.9)
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2266-outline-on.png")
 var p: Vector2 = g.camera.unproject_position(cue.global_position)
 var s: Vector2 = root.get_visible_rect().size
 print("CUE text=%s screen=%.1f,%.1f viewport=%s" % [cue.text, p.x, p.y, str(s)])
 quit(0)
