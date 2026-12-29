extends SceneTree
# C2400u: Shadow Comet (story 5) keeps a checkpoint. A catch offers RETRY
# CHECKPOINT - check that it restores the pieces the player had, the level, the
# hearts and a clean run state, and that it does not hand back a saved clear.
func _init(): call_deferred("run")
var g
func state(tag: String):
 print("   ", tag, ": running=", g.running, " level=", g.level + 1, " pieces=", g.pieces.size(), "/", g.PIECES.size(), " hearts=", g.hearts, " score=", int(g.score), " distance=", int(g.distance), " paused=", g.paused)
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 # reach Shadow Comet with four pieces held
 g.mode = "story"; g.level = 4; g.pieces = g.PIECES.slice(0, 4)
 g.start_level(); g.stop_audio()
 for f in range(40): g._process(1.0/60.0); await process_frame
 state("comet start")
 g.score = 800; g.distance = 120.0; g.hearts = 2
 for f in range(6): g._process(1.0/60.0); await process_frame
 g.shadow_gap = 2.4
 for f in range(20): g._process(1.0/60.0); await process_frame
 state("caught")
 print("   card: ", g.message.text.replace("\n", " | "))
 print("   action='", g.action.text, "'")
 g.on_action()
 for f in range(10): g._process(1.0/60.0); await process_frame
 state("after retry checkpoint")
 print("done")
 quit()
