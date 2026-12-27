extends SceneTree

func _init(): call_deferred("run")

func totals_label_of(g) -> Label:
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 for child in list.get_children():
  if child is Label and str(child.text).begins_with("Totals tracked") or child is Label and str(child.text).begins_with("Includes totals"): return child
 return null

func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.totals = {"runs": 42, "distance": 12840, "treats": 380, "seconds": 45600}
 g.totals_scope = "Tracked from this engine update"
 g.totals["since"] = "2026-12-11"
 var now := Time.get_datetime_string_from_system()
 g.history = [
  {"mode":"normal","score":1240,"distance":640,"treats":88,"seconds":900,"completed_at":now},
  {"mode":"chase","score":2600,"distance":512,"treats":18,"seconds":61,"completed_at":now},
  {"mode":"normal","score":900,"distance":300,"treats":20,"seconds":120,"completed_at":"2026-12-20T08:00:00"}]
 g.stats["normal"] = {"best":1240,"distance":640,"treats":88,"seconds":900,"runs":2}
 g.open_stats()
 await process_frame
 await process_frame
 var label := totals_label_of(g)
 assert(label != null, "totals label found")
 print("TODAY CASE:\n" + label.text)
 g.popup_stack.back().free()
 g.history = [{"mode":"normal","score":900,"distance":300,"treats":20,"seconds":120,"completed_at":"2026-12-20T08:00:00"}]
 g.open_stats()
 await process_frame
 await process_frame
 label = totals_label_of(g)
 assert(label != null, "totals label found on the old-only case")
 print("OLD ONLY CASE:\n" + label.text)
 assert(not label.text.contains("Today:"), "no Today line when nothing was played today")
 g.popup_stack.back().free()
 g.history = [
  {"mode":"normal","score":1240,"distance":640,"treats":88,"seconds":900,"completed_at":now},
  {"mode":"chase","score":2600,"distance":512,"treats":18,"seconds":61,"completed_at":now},
  {"mode":"normal","score":900,"distance":300,"treats":20,"seconds":120,"completed_at":"2026-12-20T08:00:00"}]
 g.open_stats()
 await process_frame
 await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var shot_path := "/downloads/c2205-stats-%s.png" % (args[0] if args.size() > 0 else "after")
 await process_frame
 var image := get_root().get_texture().get_image()
 image.save_png(shot_path)
 print("SHOT %s" % shot_path)
 g.queue_free()
 quit()
