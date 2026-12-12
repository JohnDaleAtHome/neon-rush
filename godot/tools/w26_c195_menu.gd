extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats["normal"] = {"best": 99999, "distance": 999, "treats": 99, "seconds": 90, "runs": 30, "golds": 12}
 g.refresh_mode_bests()
 g.mode_select.select(2)
 await process_frame
 for i in range(g.mode_select.item_count):
  var t = g.mode_select.get_item_text(i)
  if t.begins_with("CLASSIC"): print("PICKER=", t, " len=", t.length())
 root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0])
 quit(0)
