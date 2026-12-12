extends SceneTree
# Mission HUD capture across phases.
# usage: -s tools/w26_c173_hud.gd -- <out-prefix>
func _init(): call_deferred("run")
func run():
 var pre = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "mission"
 g.start_level()
 g.stop_audio()
 if g.run_fade != null: g.run_fade.visible = false
 g.mission_cores = 4
 g.update_hud()
 await process_frame
 print("P0_HUD=", g.hud.text.replace("\n", " | "))
 root.get_viewport().get_texture().get_image().save_png(pre + "-p0.png")
 g.mission_phase = 1
 g.mission_time = 5.0
 g.update_hud()
 await process_frame
 print("P1_HUD=", g.hud.text.replace("\n", " | "))
 root.get_viewport().get_texture().get_image().save_png(pre + "-p1.png")
 quit(0)
