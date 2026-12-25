extends SceneTree
# C2033: an unplayed Daily showed a bare "DAILY" on the picker.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.refresh_mode_bests()
 print(tag, ": daily item: ", g.mode_select.get_item_text(6))
 g.mode_select.select(6)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2033-daily-picker-%s.png" % tag) == OK)
 quit()
