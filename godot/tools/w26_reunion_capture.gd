extends SceneTree
func run():
 var args = OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 var RC = load("res://scripts/visuals/reunion_card.gd")
 var rc = RC.new(g)
 g.overlay_root.add_child(rc)
 rc.show()
 rc.arrange()
 for i in range(10): await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 quit(0)
func _init(): call_deferred("run")
