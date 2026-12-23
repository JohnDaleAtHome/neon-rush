extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.toggle_pause()
 var restart: String = g.fresh_button.text
 var leave: String = g.menu_button.text
 g.request_discard("restart")
 var restart_confirm: String = g.fresh_button.text
 g.request_discard("menu")
 var leave_confirm: String = g.menu_button.text
 var keep: String = g.action.text
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(5) as Label
 assert(list.get_child(4).text == "TOUCH")
 var step := body.text.split("\n")[-1]
 assert(keep in step and restart_confirm in step and leave_confirm in step)
 assert((restart in step and leave in step) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y - sc.size.y + 22))
 for i in range(6): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED runtime labels in Help: ", step)
 quit()
