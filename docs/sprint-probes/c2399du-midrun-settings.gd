extends SceneTree
# C2399du: a player who opens Settings from the pause card and changes a touch
# setting expects it to apply when they resume, not on the next run. Checks the
# three that change the on-screen controls: Movement buttons (hide/show),
# Taller touch buttons (height), and that a hidden control row leaves the run
# itself untouched.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for i in range(10): g._process(1.0/60.0); await process_frame
 print("run live=", g.running, " controls visible=", g.controls.visible)
 g.options.buttons = false; g.apply_options()
 for i in range(4): g._process(1.0/60.0); await process_frame
 print("buttons off -> controls visible=", g.controls.visible, " running=", g.running)
 g.options.buttons = true; g.apply_options()
 for i in range(4): g._process(1.0/60.0); await process_frame
 print("buttons on  -> controls visible=", g.controls.visible)
 g.options.large = true; g.apply_options()
 for i in range(4): g._process(1.0/60.0); await process_frame
 var tall := 0.0
 for b in g.controls.get_children():
  if b is Button: tall = maxf(tall, b.size.y)
 print("taller buttons -> max button height=", tall)
 g.options.buttons = false; g.options.large = false; g.apply_options()
 for i in range(4): g._process(1.0/60.0); await process_frame
 print("restored -> visible=", g.controls.visible)
 quit(0)
