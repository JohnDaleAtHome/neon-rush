extends SceneTree
# Mode-best capture: seed stats, open the picker state, print + screenshot labels.
# usage: xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_modebest_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats["normal"] = {"best": 777, "distance": 120, "treats": 0, "seconds": 0, "runs": 3}
 g.stats["easy"] = {"best": 210, "distance": 60, "treats": 0, "seconds": 0, "runs": 1}
 if g.has_method("refresh_mode_bests"): g.refresh_mode_bests()
 g.show_beat("THE MEADOW WAKES", "Lanterns burn for the Moon Festival.", "START NORMAL")
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 await process_frame
 var labels = []
 for i in range(g.mode_select.item_count): labels.append(g.mode_select.get_item_text(i))
 print("SHOT labels=", labels)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
