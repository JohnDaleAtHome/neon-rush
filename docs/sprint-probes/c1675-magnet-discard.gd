extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 var chase := args[1] == "chase"
 g.mode = "chase" if chase else "normal"
 g.stats.clear()
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 25.0
 g.distance = 128.0 if chase else 101.0
 g.collected = 4
 g.chain = 2
 g.chain_time = 2.4
 g.score = 2234.0
 if chase:
  g.hearts = 1
  g.shadow_gap = 8.2
  g.shield = true
 g.update_hud()
 g.toggle_pause()
 if chase: g.fresh_button.pressed.emit()
 else: g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 assert(g.running and g.paused and not g.run_goal and g.action.text == "KEEP RUN")
 assert(g.message.text.split("\n")[1] == args[2], g.message.text)
 if chase: assert(g.message.text.ends_with("Restart loses your shield.\nRestart refills to 3 hearts."))
 print("STATUS ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[0]) == OK else 1)
