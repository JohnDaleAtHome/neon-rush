extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var now := Time.get_datetime_string_from_system()
 g.history = [
  {"mode":"normal","score":1240,"distance":640,"treats":88,"seconds":900,"completed_at":now,"gold":true},
  {"mode":"chase","score":2600,"distance":512,"treats":18,"seconds":61,"completed_at":now},
  {"mode":"normal","score":900,"distance":300,"treats":20,"seconds":120,"completed_at":"2026-12-20T08:00:00"}]
 g.stats["normal"] = {"best":1240,"distance":640,"treats":88,"seconds":900,"runs":2}
 g.stats["chase"] = {"best":2600,"distance":512,"treats":18,"seconds":61,"runs":1}
 g.totals = {"runs":3,"distance":1452,"treats":126,"seconds":1081}
 g.totals_scope = "Tracked from this engine update"
 g.totals["since"] = "2026-12-11"
 g.open_stats()
 for i in range(4): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 for child in list.get_children():
  if child is Label and str(child.text).begins_with("RECENT RUNS"):
   print("RECENT:\n" + child.text)
   scroll.scroll_vertical = int(child.position.y) - 40
 print("SCROLL %d" % scroll.scroll_vertical)
 for i in range(3): await process_frame
 await RenderingServer.frame_post_draw
 var path := "/downloads/c2207-recent-%s.png" % args[0]
 assert(root.get_texture().get_image().save_png(path) == OK)
 print("SHOT %s" % path)
 quit()
