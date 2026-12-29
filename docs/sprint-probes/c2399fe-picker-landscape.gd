extends SceneTree
# C2399fe: the mode list is the tallest popup the menu opens (seven rows with a
# record in every mode). Check it fits the landscape canvas, where the vertical
# room is smallest.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.stats = {
  "story": {"best": 5200, "runs": 3}, "easy": {"best": 900, "runs": 2},
  "normal": {"best": 4200, "golds": 1, "runs": 4}, "hard": {"best": 6100, "golds": 2, "runs": 5},
  "chase": {"best": 0, "distance": 820, "runs": 3}, "mission": {"best": 3400, "completions": 2, "runs": 4},
  "daily": {"best": 900, "runs": 1}, "daily_last_date": g.daily_date(), "daily_streak": 3,
 }
 g.refresh_mode_bests()
 await process_frame
 g.mode_select.show_popup()
 for i in range(8): await process_frame
 var pop: PopupMenu = g.mode_select.get_popup()
 var canvas := root.get_visible_rect().size
 print("-- picker landscape canvas=", canvas, " popup size=", pop.size, " pos=", pop.position)
 print("   bottom=", pop.position.y + pop.size.y, " right=", pop.position.x + pop.size.x, " inside=", pop.position.x >= 0 and pop.position.y >= 0 and pop.position.y + pop.size.y <= canvas.y + 1 and pop.position.x + pop.size.x <= canvas.x + 1)
 print("   items=", pop.item_count)
 await shot("z27-picker-landscape")
 print("done")
 quit()
