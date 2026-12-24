extends SceneTree
func _init(): call_deferred("run")
func run():
 var h = load("res://scripts/visuals/how_to_play.gd").new()
 root.add_child(h)
 await process_frame
 var modes: String = h.SECTIONS[4][1]
 print("HAS_TONE=", modes.contains("a short tone marks the moment it enters the band"))
 print("KEEPS_BANDS=", modes.contains("TOO CLOSE! starts at 6m") and modes.contains("darken from 14m"))
 print("KEEPS_PACE=", modes.contains("It shrinks 1.1m a second."))
 quit()
