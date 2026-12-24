extends SceneTree
func _init(): call_deferred("run")
func run():
 var h = load("res://scripts/visuals/how_to_play.gd").new()
 root.add_child(h)
 await process_frame
 var modes: String = h.SECTIONS[4][1]
 print("HAS_BANDS=", modes.contains("TOO CLOSE! starts at 6m, and the screen starts to darken from 14m."))
 print("KEEPS_PACE=", modes.contains("It shrinks 1.1m a second."))
 print("KEEPS_PAUSE=", modes.contains("Pausing shows the run's closest Shadow gap"))
 quit()
