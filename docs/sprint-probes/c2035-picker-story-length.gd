extends SceneTree
# C2035: a journey never started showed only the chapter name on the picker.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.level = 0
 g.pieces = []
 g.stats.erase("story")
 g.refresh_mode_bests()
 print(tag, ": story item: ", g.mode_select.get_item_text(0))
 g.mode_select.select(0)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2035-story-length-%s.png" % tag) == OK)
 quit()
