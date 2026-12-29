extends SceneTree
# C2399fw: the pause card offers SETTINGS and settings offers HOW TO PLAY, so a
# player can reach the guide with a live run frozen behind it. Check the run
# stays frozen the whole way through and comes back still paused.
func _init(): call_deferred("run")
var g
func state(tag: String):
 print("   ", tag, ": running=", g.running, " paused=", g.paused, " elapsed=", snappedf(g.elapsed,0.001), " stack=", g.popup_stack.size())
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 root.size = Vector2i(390,844)
 for i in range(6): await process_frame
 g.mode = "easy"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for f in range(24): g._process(1.0/60.0); await process_frame
 state("running")
 g.toggle_pause()
 for f in range(10): g._process(1.0/60.0); await process_frame
 state("paused")
 g.open_settings()
 for f in range(60): g._process(1.0/60.0); await process_frame
 state("settings open, 1s of frames")
 print("   settings buttons: ", g.popup_stack.back().find_children("*","Button",true,false).map(func(b): return b.text))
 load("res://scripts/visuals/how_to_play.gd").open(g)
 for f in range(120): g._process(1.0/60.0); await process_frame
 state("guide open, 2s of frames")
 var back: Button = null
 for n in g.popup_stack.back().find_children("*", "Button", true, false):
  if n is Button and n.text.begins_with("BACK"): back = n
 if back != null: back.pressed.emit()
 for f in range(20): g._process(1.0/60.0); await process_frame
 state("back to settings")
 print("done")
 quit()
