extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.motion = false
 g.options.motion_system = false
 g.options.buttons = OS.get_cmdline_user_args()[1] == "844x390"
 g.mode = "story"
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.start_level()
 g.save_checkpoint()
 g.begin_unlock()
 var wave := OS.get_cmdline_user_args()[2] == "0"
 var hazard = g.entities[0 if wave else 1]
 assert(hazard.get_meta("lane") == (0 if wave else 2))
 g.hearts = 1
 g.input_action(-1 if wave else 1)
 for i in range(162 if wave else 252):
  g._process(1.0 / 60.0)
 assert(g.last_hit_kind == ("low" if wave else "beam"))
 assert(not g.unlock and not g.running and g.hearts == 0 and g.pieces.size() == 3 and g.action.text == "RETRY CHECKPOINT")
 for i in range(8): await process_frame
 print("HELP ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
