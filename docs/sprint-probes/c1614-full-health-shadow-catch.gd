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
 g.options.buttons = false
 g.refresh_mode_bests()
 var story := OS.get_cmdline_user_args()[1] == "story"
 g.mode = "story" if story else "chase"
 if story:
  g.level = 4
  g.pieces = g.PIECES.slice(0, 4)
 g.start_level()
 g.distance = 282.0
 g.score = 0.0
 g.elapsed = 40.0
 g.guard = 0.0
 g.shield = false
 g.shadow_gap = 2.5
 g.spawn_time = 999.0
 g._process(1.0 / 60.0)
 for i in range(8): await process_frame
 assert(not g.running and "Shadow caught you" in g.message.text and g.hearts == 3 and not g.shield and g.action.text == ("RETRY CHECKPOINT" if story else "RETRY CHASE"))
 assert(OS.get_cmdline_user_args()[2] in g.message.text)
 if story: assert("4 of 5 bridge pieces safe." in g.message.text)
 print("HELP ", g.panel.get_global_rect().end.x, " of ", root.get_visible_rect().size.x, " ", g.message.text.replace("\n", " / "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
