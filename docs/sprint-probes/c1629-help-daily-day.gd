extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc = list.get_parent() as ScrollContainer
 var body = list.get_child(11) as Label
 assert(list.get_child(10).text == "MODES AND GOALS")
 assert(OS.get_cmdline_user_args()[3] in body.text.split("\n")[-1])
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y - sc.size.y + 18))
 for i in range(6): await process_frame
 print("HELP ", body.text.split("\n")[-1])
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
