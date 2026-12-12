extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "chase"; g.options.sound = false
 g.start_level(); g.stop_audio()
 g.spawn_time = 9999
 # pre-goal: c62 goal bar still wins
 g.shadow_gap = 14.0
 g._process(1.0/60.0)
 print("PRE-GOAL: visible=", g.chain_bar.visible, " color=", g.chain_bar.color)
 # post-goal: shadow gap bar
 g.run_goal = true
 g._process(1.0/60.0)
 var w1 = g.chain_bar.size.x
 var c1 = g.chain_bar.color
 # danger window
 g.shadow_gap = 4.0
 g._process(1.0/60.0)
 print("POST-GOAL: w14=", w1, " color14=", c1, " w4=", g.chain_bar.size.x, " color4=", g.chain_bar.color, " visible=", g.chain_bar.visible)
 quit(0)
