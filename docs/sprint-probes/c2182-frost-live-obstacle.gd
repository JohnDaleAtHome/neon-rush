extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var low := args[1] == "portrait"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.buttons = low
 g.mode = "mission"
 g.start_level()
 g.apply_options()
 g.spawn_time = 999.0
 g.mission_cores = 6
 g._process(0.016)
 for i in range(680): g._process(0.016)
 assert(g.mission_phase == 1 and g.banner_time <= 0.0 and g.mission_wake_seconds() == 8)
 var normal := "Arches: SLIDE or Down.\nLow blocks: JUMP or Space." if low else "Arches: swipe down or Down key.\nLow blocks: swipe up or Space."
 assert(g.message.text == normal)
 var kind := "low" if low else "beam"
 var obstacle = g.box(Vector3(1.55, 0.80, 1.0) if low else Vector3(1.55, 0.36, 1.0), Vector3(g.LANES[g.lane], 0.4 if low else 1.65, -7.5), g.hazard_color(kind))
 g.decorate_hazard(obstacle, kind)
 obstacle.set_meta("kind", kind)
 obstacle.set_meta("lane", g.lane)
 g.entities.append(obstacle)
 g._process(0.016)
 var cue := "Low block ahead: JUMP or Space.\nArch: SLIDE or Down." if low else "Arch ahead: swipe down or Down key.\nLow block: swipe up or Space."
 assert(g.message.text == (cue if after else normal), g.message.text)
 print("Frost cue: ", g.message.text.replace("\n", " / "), "; ", g.progress_label.text)
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2182-frost-live-obstacle-%s-%s.png" % [args[0], args[1]]) == OK)
 g.toggle_pause()
 assert(g.message.text.ends_with(cue), g.message.text)
 g.toggle_pause()
 assert(g.message.text == (cue if after else normal), g.message.text)
 var hearts: int = g.hearts
 var bonus: int = g.jump_bonus
 for i in range(50):
  if obstacle.position.z >= -4.2: break
  g._process(0.016)
 g.input_action(0 if low else 2)
 for i in range(50):
  if obstacle.position.z >= 2.2: break
  g._process(0.016)
 assert(g.hearts == hearts and g.jump_bonus - bonus == (20 if low else 0) and g.jump_scored.has(obstacle.get_instance_id()) and g.message.text == normal)
 print("Frost clear: hearts=", g.hearts, ", dodge bonus=", g.jump_bonus - bonus, ", distance m=", int(g.distance))
 quit()
