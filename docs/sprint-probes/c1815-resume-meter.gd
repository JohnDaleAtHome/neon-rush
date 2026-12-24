extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.options.light = false
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.spawn_time = 999.0
 g.magnet_time = 2.0
 g.pickup_feedback = "MAGNET 2.0s"
 g.pickup_feedback_time = 1.0
 g.update_hud()
 print("PRE bar=", g.chain_bar.visible, " hud_tint=", g.hud.modulate)
 g.toggle_pause()
 g.toggle_pause()
 print("IMMEDIATE_AFTER_RESUME bar=", g.chain_bar.visible, " bar_x=", g.chain_bar.size.x, " hud=", g.hud.text.replace("\n"," | "))
 g.mode = "chase"
 g.start_level()
 g.set_process(false)
 g.shadow_gap = 5.2
 g.update_hud()
 print("CHASE_PRE tint=", g.hud.modulate, " bar=", g.chain_bar.visible)
 g.toggle_pause()
 g.toggle_pause()
 print("CHASE_IMMEDIATE_AFTER_RESUME tint=", g.hud.modulate, " bar=", g.chain_bar.visible)
 quit()
