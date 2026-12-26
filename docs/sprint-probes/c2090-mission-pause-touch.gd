extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.buttons = true
 g.mode = "mission"
 g.start_level()
 g.mission_cores = 6
 g._process(0.01)
 assert(g.mission_phase == 1)
 g.mission_time = 11.0
 g.elapsed = 67.9
 g.score = 1284
 g.hearts = 1
 g.update_hud()
 g.toggle_pause()
 g.panel.modulate.a = 1.0
 assert("Arch: SLIDE or Down." in g.message.text)
 g.open_settings()
 var list := g.popup_stack.back().get_child(0).get_child(0) as VBoxContainer
 for child in list.get_children():
  if child is CheckButton and child.text == "Movement buttons": child.button_pressed = false
 list.get_child(1).pressed.emit()
 for i in range(12): await process_frame
 assert(g.paused and g.mission_time == 11.0 and g.score == 1284 and not g.options.buttons)
 print("PAUSE: ", g.message.text.replace("\n", " | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2090-mission-pause-touch-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
