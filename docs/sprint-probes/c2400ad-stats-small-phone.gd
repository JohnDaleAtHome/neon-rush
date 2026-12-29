extends SceneTree
# C2400ad: THIS BROWSER STATS with a full history on a 320x568 phone. Can the
# player still close it and reach the export buttons after scrolling?
func _init(): call_deferred("run")
func find_scroll(n: Node) -> ScrollContainer:
	if n is ScrollContainer: return n
	for c in n.get_children():
		var r = find_scroll(c)
		if r != null: return r
	return null
func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(12): await process_frame
	root.size = Vector2i(320, 568)
	for i in range(8): await process_frame
	g.options.sound = false
	g.history.clear()
	for i in range(20):
		g.history.append({"mode": ["easy","normal","hard","chase","daily"][i % 5], "score": 1000 + i * 137, "distance": 250 + i * 11, "treats": 4 + (i % 7), "seconds": 30 + i * 3, "completed_at": "2026-12-2%dT19:%02d:00" % [1 + (i % 8), i % 60]})
	g.stats["daily"] = {"best": 902, "distance": 301, "runs": 3, "seconds": 21, "treats": 6, "best_streak": 4}
	g.stats["daily_streak"] = 2
	g.stats["daily_last_date"] = g.daily_date()
	g.open_stats()
	for i in range(10): await process_frame
	var scroll := find_scroll(g.overlay_root)
	if scroll == null:
		print("!! no scroll container found")
		quit(0)
		return
	scroll.scroll_vertical = 0
	for i in range(4): await process_frame
	root.get_viewport().get_texture().get_image().save_png("/tmp/c2400ad-stats-320-top.png")
	print("!! top: scroll=%s content_h=%.0f" % [scroll.get_global_rect(), scroll.get_v_scroll_bar().max_value if scroll.get_v_scroll_bar() else -1.0])
	scroll.scroll_vertical = 100000
	for i in range(4): await process_frame
	root.get_viewport().get_texture().get_image().save_png("/tmp/c2400ad-stats-320-bottom.png")
	print("!! bottom: scroll_y=%d" % scroll.scroll_vertical)
	quit(0)
