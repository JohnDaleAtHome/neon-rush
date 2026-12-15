extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.spawn_time = 999.0
 var jumped := false
 for t in range(210):
  for item in g.entities:
   if not jumped and item.get_meta("guardian_aim", false) and item.position.z > -4.5:
    g.input_action(0); jumped = true
  g._process(1.0/60.0)
  if g.jump_bonus > 0: break
 if not jumped or not g.running or g.hearts != 3 or g.jump_bonus != 20 or g.status_label.text != g.pickup_feedback: quit(1); return
 var bolt: Node3D
 for item in g.entities:
  if item.get_meta("guardian_aim", false): bolt = item; break
 if bolt == null or not bolt.has_meta("action_cue"): quit(1); return
 var cue: Label3D = bolt.get_meta("action_cue")
 print("CLEAR BOLT CUE: frame=",g.elapsed," z=",bolt.position.z," visible=",cue.visible," hearts=",g.hearts," bonus=",g.jump_bonus," feedback=",g.status_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
