extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 for i in range(40): g._process(0.016)
 g.banner_time = 0.0
 g.message.text = ""
 g.status_label.text = ""
 g.progress_label.text = ""
 var target: Node3D
 var desired := "tall" if args[1] == "portrait" else "low"
 for candidate in range(64):
  g.rng.seed = candidate
  g.spawn_wave()
  for item in g.entities:
   if item.get_meta("kind") == desired and item.get_meta("lane") == 2:
    target = item
   else:
    item.queue_free()
  g.entities.clear()
  if is_instance_valid(target): break
 assert(is_instance_valid(target))
 g.entities.append(target)
 target.position.z = -14.0 if desired == "low" else -42.0
 var cue := target.get_meta("action_cue") as Label3D
 g.refresh_hazard_cues()
 assert(cue.visible and cue.text == ("JUMP" if desired == "low" else "DODGE"))
 var old_pos := target.position
 var old_time: float = g.elapsed
 g.toggle_pause()
 assert(cue.visible == not after and target.visible)
 g._process(0.2)
 assert(target.position == old_pos and g.elapsed == old_time)
 for i in range(6): await process_frame
 assert(root.gui_get_focus_owner() == g.action)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2173-paused-hazard-cue-%s-%s.png" % [args[0], args[1]]) == OK)
 g.toggle_pause()
 assert(cue.visible and target.position == old_pos and g.elapsed == old_time)
 print("Paused hazard cue: ", cue.text, "; visible before pause and on resume; paused visibility=", not after)
 quit()
