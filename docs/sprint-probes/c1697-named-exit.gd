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
 var story := args[1] == "story"
 g.mode = "story" if story else "chase"
 if story:
  g.level = 2
  g.pieces = g.PIECES.slice(0, 2)
 g.start_level()
 for i in range(8): await process_frame
 g.set_process(false)
 g.elapsed = 14.0
 g.distance = 80.0
 g.collected = 3
 g.score = 35.0
 if not story:
  g.shadow_gap = 4.2
  g.hearts = 1
  g.shield = true
 g.update_hud()
 g.toggle_pause()
 g.menu_button.pressed.emit()
 for i in range(8): await process_frame
 var expected := "Exit Story Level 3 to the main menu?" if story else "Exit Chase to the main menu?"
 assert(g.message.text.split("\n")[0] == (expected if args[2] == "after" else "Return to the main menu?"), g.message.text)
 assert(g.running and g.paused and g.action.text == "KEEP RUN")
 assert(g.message.text.ends_with("Checkpoint kept: Cinnamon Grove.\n2 of 5 bridge pieces kept.") if story else ("Keep Run: Shadow close. Grab treats." in g.message.text and g.message.text.ends_with("Exit loses your shield.")))
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.action.pressed.emit()
 assert(g.running and not g.paused and g.elapsed == 14.0 and g.distance == 80.0)
 print("VERIFIED Keep Run returns to the same attempt")
 quit()
