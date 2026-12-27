extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.history = [
  {"mode":"normal","score":1240,"distance":640,"treats":88,"seconds":900,"completed_at":"2026-12-27T08:10:00","gold":true},
  {"mode":"chase","score":2600,"distance":512,"treats":18,"seconds":61,"completed_at":"2026-12-27T08:40:00"},
  {"mode":"mission","score":900,"distance":640,"treats":22,"seconds":130,"completed_at":"2026-12-27T08:55:00","outcome":"Mission cleared"}
 ]
 g.stats["normal"] = {"best": 1240, "distance": 640, "treats": 88, "runs": 1, "seconds": 900, "golds": 1, "gold_fastest": 100}
 g.open_stats()
 for i in range(20): await process_frame
 var sc: ScrollContainer = null
 for c in g.get_children():
  pass
 for node in g.popup_stack:
  var found: Array = node.find_children("*", "ScrollContainer", true, false)
  if found.size() > 0: sc = found[0]
 if sc != null:
  if args.size() > 1 and args[1] == "top": sc.scroll_vertical = 0
  else: sc.scroll_vertical = int(sc.get_v_scroll_bar().max_value)
 for i in range(6): await process_frame
 print("ROW ", g.history_run_metrics(g.history[0]))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2203-history-%s.png" % args[0]) == OK)
 quit()
