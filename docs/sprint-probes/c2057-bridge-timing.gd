extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.banners = false
 g.mode = "chase"
 g.start_level()
 g.set_process(false)
 g.spawn_time = 999.0
 g.banner_time = 0.0
 g.message.text = ""
 var h = g.box(Vector3(5.6, 0.14, 1.6), Vector3(0, 0.07, -22), Color.WHITE)
 g.decorate_hazard(h, "bridge")
 h.set_meta("kind", "bridge")
 h.set_meta("lane", 1)
 g.add_cue(h, "bridge")
 g.entities.append(h)
 for state in [["whole", -22.0], ["cracked", -12.5], ["gap", -6.0]]:
  h.position.z = state[1]
  g._process(1.0 / 60.0)
  var cue: Label3D = h.get_meta("action_cue")
  print("BRIDGE: ", state[0], " warned=", h.get_meta("warned", false), " collapsed=", h.get_meta("collapsed", false), " cue=", cue.text, " visible=", cue.visible)
  for i in range(5): await process_frame
  await RenderingServer.frame_post_draw
  var name := "/downloads/c2057-bridge-%s-%s.png" % [OS.get_cmdline_user_args()[0], state[0]]
  assert(root.get_texture().get_image().save_png(name) == OK)
 quit()
