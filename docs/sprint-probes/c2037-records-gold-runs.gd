extends SceneTree
# C2037: the records block called the count "Gold goals met" while the results
# card and the picker call it gold runs.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false
 g.stats["normal"] = {"best": 4200, "distance": 640, "treats": 24, "runs": 12, "seconds": 950, "golds": 4}
 print(tag, ": records: ", g.mode_records_text("normal", g.stats["normal"]).replace("\n"," | "))
 g.open_stats()
 for i in range(6): await process_frame
 var found := ""
 for n in g.find_children("*", "Label", true, false):
  if str(n.text).begins_with("CLASSIC"):
   found = str(n.text).replace("\n"," | ")
 print(tag, ": popup records: ", found)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2037-records-%s.png" % tag) == OK)
 quit()
