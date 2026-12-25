extends SceneTree
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.level=3
 g.pieces=g.PIECES.slice(0,3)
 g.refresh_mode_bests()
 g.mode_select.select(0)
 for i in range(4): await process_frame
 print(tag, ": story item: ", g.mode_select.get_item_text(0), " | btn width ", g.mode_select.size.x)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2032-story-picker-%s.png" % tag) == OK)
 quit()
