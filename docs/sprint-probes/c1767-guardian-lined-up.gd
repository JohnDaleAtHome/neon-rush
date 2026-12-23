extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.mode = "mission"
 g.start_level()
 g.spawn_time = 999.0
 g.mission_cores = 6
 g._process(1.0 / 60)
 for i in range(1081): g._process(1.0 / 60)
 assert(g.mission_phase == 2)
 for i in range(25): g._process(1.0 / 60)
 assert(g.progress_label.text == "SHIELD CLOSED - LINE UP LEFT")
 g.input_action(-1)
 g.update_hud()
 assert(g.progress_label.text == "LINED UP · WAIT TO FIRE")
 for i in range(130): g._process(1.0 / 60)
 assert(g.progress_label.text == "SHIELD OPEN · FIRE NOW (F)")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 var step := body.text.split("\n")[0]
 assert(("LINED UP means you are in the right lane" in step) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int((list.get_child(16) as Label).position.y) - 5)
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED LINE UP then LINED UP then FIRE NOW in live Mission")
 quit()
