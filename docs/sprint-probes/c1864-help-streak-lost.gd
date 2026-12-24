extends SceneTree
func _init(): call_deferred("run")
func run():
 var h = load("res://scripts/visuals/how_to_play.gd").new()
 root.add_child(h)
 await process_frame
 var track: String = h.SECTIONS[5][1]
 print("HAS_NOTICE=", track.contains("that hit's notice ends with the multiplier it cost, like · x3 LOST."))
 print("KEEPS_RESET=", track.contains("Losing a heart in Chase resets the streak"))
 print("KEEPS_POP=", track.contains("From x2 the score pop reads +15 x2"))
 quit()
