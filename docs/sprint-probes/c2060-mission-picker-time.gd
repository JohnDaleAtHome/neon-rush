extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = false
 var index: int = g.mode_names.find("mission")
 g.mode_select.select(index)
 g.mode_select.item_selected.emit(index)
 assert(g.action.text == "START MISSION" and not g.running)
 print("MISSION MENU: ", g.message.text.replace("\n", " | "))
 for i in range(12): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2060-mission-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
