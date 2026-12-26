extends SceneTree
func _init(): call_deferred("run")
func find_scroll(node) -> ScrollContainer:
 for child in node.get_children():
  if child is ScrollContainer: return child
  var found = find_scroll(child)
  if found != null: return found
 return null
func find_label(node, needle: String) -> Label:
 for child in node.get_children():
  if child is Label and needle in child.text: return child
  var found = find_label(child, needle)
  if found != null: return found
 return null
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.stats.daily = {"best": 3450, "distance": 300, "treats": 15, "seconds": 58, "runs": 9, "best_streak": 9}
 g.stats.daily_last_date = g.date_days_ago(1)
 g.stats.daily_streak = 4
 print("RECORD: ", g.mode_records_text("daily", g.stats.daily).replace("\n", " | "))
 g.open_stats()
 for i in range(4): await process_frame
 var popup = g.overlay_root.get_child(-1)
 var scroll := find_scroll(popup)
 var block := find_label(scroll, "Longest distance: 300m")
 print("BLOCK FOUND: ", block != null)
 if block != null:
  scroll.scroll_vertical = int(maxf(0.0, block.global_position.y - scroll.global_position.y + scroll.scroll_vertical - 120.0))
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2083-best-streak-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
