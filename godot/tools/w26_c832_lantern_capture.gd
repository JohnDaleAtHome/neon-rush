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
 g.level = 1
 g.pieces = g.PIECES.slice(0,1)
 g.start_level()
 g.stop_audio()
 g.running = true
 g.show_beat(g.LEVEL_NAMES[1], "Chang'e's lantern lies in the dunes. Her footprints. I'm on the right path.", "LIFT SILVER LANTERN")
 g.show_story_encounter(1)
 g.stop_audio()
 for i in range(60): await process_frame
 print("ENCOUNTER ok")
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
