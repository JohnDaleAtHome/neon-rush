extends SceneTree
# Render the Chapter 3 opening hint.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.options.buttons = true
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0,2)
 g.start_level()
 g.stop_audio()
 await process_frame
 await process_frame
 print("STORY CINNAMON ", g.message.text.replace("\n", " | "), " ", g.stats_button.get_global_rect().end.y, "/", root.get_visible_rect().size.y)
 print("MEASURE label=",g.message.get_line_count(), " backing=",g.story_back.get_global_rect()," retry=", g.action.get_global_rect()," y text=",g.message.position.y)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
