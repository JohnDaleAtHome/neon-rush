extends SceneTree
# C2046 survey: the expanded mode picker at 390x844.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var args: PackedStringArray = OS.get_cmdline_user_args()
 var tag: String = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.stars = false
 g.stats["daily"] = {"best": 3450, "distance": 320, "treats": 12, "seconds": 120, "runs": 9}
 g.stats["daily_streak"] = 3
 g.stats["daily_last_date"] = g.daily_date()
 g.refresh_mode_labels() if g.has_method("refresh_mode_labels") else null
 for i in range(4): await process_frame
 var popup: Popup = g.mode_select.get_popup()
 popup.max_size = Vector2i(0, 0)
 popup.popup()
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2046-picker-%s.png" % tag) == OK)
 for i in range(g.mode_select.item_count):
  print(tag, ": item ", i, ": ", g.mode_select.get_item_text(i))
 print(tag, ": popup size: ", popup.size, " picker width: ", g.mode_select.size.x)
 quit()
