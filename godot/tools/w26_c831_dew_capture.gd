extends SceneTree
# Render the Meadow chapter-clear beat with the moon-dew vial vignette.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.mode = "story"
 g.level = 0
 g.pieces = g.PIECES.slice(0,0)
 g.start_level()
 g.stop_audio()
 g.running = true
 g.show_beat(g.LEVEL_NAMES[0], "The vial is full. Moon Dew lights the launch pad. Bell's ringing louder. That way, toward the Moon.", "TAKE MOON DEW VIAL")
 g.show_story_encounter(0)
 g.stop_audio()
 for i in range(60): await process_frame
 print("ENCOUNTER ok")
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
