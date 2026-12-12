extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stats["story"] = {"best": 1200, "distance": 400, "treats": 9, "seconds": 90, "runs": 6, "reunions": 1}
 g.refresh_mode_bests()
 await process_frame
 for i in range(g.mode_select.item_count):
  var t = g.mode_select.get_item_text(i)
  if t.begins_with("STORY"): print("PICKER=", t, " len=", t.length())
 quit(0)
