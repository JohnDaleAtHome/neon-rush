extends SceneTree
# C2399ew: the mode picker is the one list where every row's separator shows at
# once, so a mixed style is visible in a single glance. Renders the open picker
# with a profile that has a record in every mode and prints each row.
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
  "story": {"best": 5200, "reunions": 0, "runs": 3},
  "easy": {"best": 900, "golds": 0, "runs": 2},
  "normal": {"best": 4200, "golds": 1, "runs": 4},
  "hard": {"best": 6100, "golds": 2, "runs": 5},
  "chase": {"best": 0, "distance": 820, "golds": 0, "runs": 3},
  "mission": {"best": 3400, "completions": 2, "runs": 4},
  "daily": {"best": 0, "runs": 1},
  "daily_last_date": g.daily_date(), "daily_streak": 3,
 }
 g.level = 2; g.pieces = ["a", "b", "c"]
 g.refresh_mode_bests()
 await process_frame
 for i in range(g.mode_select.item_count):
  print("ROW ", i, ": ", g.mode_select.get_item_text(i))
 g.mode_select.show_popup()
 for i in range(6): await process_frame
 await shot("z7-picker-before")
 print("done")
 quit()
