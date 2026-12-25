extends SceneTree
# C2027: the mode picker named a mode's best score only, so a mode whose
# record is a distance (Chase) showed no record at all.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.stats["normal"] = {"best": 4200, "distance": 640, "treats": 24, "runs": 12, "seconds": 950}
 g.stats["chase"] = {"best": 0, "distance": 820, "treats": 12, "runs": 4, "seconds": 200}
 g.refresh_mode_bests()
 for i in range(g.mode_select.item_count):
  print(tag, " item ", i, ": ", g.mode_select.get_item_text(i))
 g.mode_select.select(4)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2027-picker-%s.png" % tag) == OK)
 quit()
