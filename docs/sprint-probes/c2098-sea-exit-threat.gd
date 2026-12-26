extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.buttons = OS.get_cmdline_user_args()[1] != "arch"
 g.mode = "story"
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.start_level()
 g.save_checkpoint()
 var checkpoint := FileAccess.get_file_as_string("user://journey.json")
 g.begin_unlock()
 var wave := bool(g.options.buttons)
 var frames := 120 if wave else 202
 for i in range(frames): g._process(1.0 / 60.0)
 g.input_action(-1 if wave else 1)
 for i in range(5): g._process(1.0 / 60.0)
 g.toggle_pause()
 g.panel.modulate.a = 1.0
 var hazard := g.entities[0 if wave else 1] as MeshInstance3D
 print("PAUSE at ", hazard.position.z, " in lane ", g.lane, ": ", g.message.text.replace("\n", " | "))
 assert(g.playable_sea_exit() and g.paused and g.hearts == 3 and g.pieces.size() == 3)
 assert(FileAccess.get_file_as_string("user://journey.json") == checkpoint)
 for i in range(10): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2098-sea-exit-threat-%s.png" % "-".join(OS.get_cmdline_user_args())) == OK)
 quit()
