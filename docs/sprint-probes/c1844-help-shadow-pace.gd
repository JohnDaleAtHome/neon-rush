extends SceneTree
func _init(): call_deferred("run")
func run():
 var h = load("res://scripts/visuals/how_to_play.gd").new()
 root.add_child(h)
 await process_frame
 var modes: String = h.SECTIONS[4][1]
 var track: String = h.SECTIONS[5][1]
 print("CHASE_HAS_PACE=", modes.contains("It shrinks 1.1m a second. Unblocked hits pull the Shadow 4.5m closer; a treat pushes it back 1.4m."))
 print("COMET_HAS_PACE=", track.contains("The shadow creeps in 1.1m a second. Unblocked hits draw it 4.5m closer."))
 print("STALE_QUIET=", not modes.contains("It shrinks over time."))
 quit()
