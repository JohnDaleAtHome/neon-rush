extends SceneTree
# C2399ft: the mode picker's popup is a PopupMenu, not a Control, so neither the
# overflow sweep nor the text-fit sweep measured it. Its rows carry the longest
# strings in the menu ("MISSION · 3 phases · best 870 pts"), so check the popup
# width and each item's text against the smallest canvas.
func _init(): call_deferred("run")
var g
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 # a profile with records in every mode, the worst case for row length
 g.stats = {"story": {"best": 1240, "distance": 320, "treats": 22, "seconds": 180, "runs": 9},
  "chill": {"best": 188, "distance": 210, "treats": 11, "seconds": 95, "runs": 4},
  "classic": {"best": 465, "distance": 98, "treats": 6, "seconds": 44, "runs": 3},
  "hard": {"best": 1465, "distance": 298, "treats": 16, "seconds": 94, "runs": 6},
  "mission": {"best": 870, "distance": 252, "treats": 6, "seconds": 40, "runs": 2},
  "daily": {"best": 300, "distance": 300, "treats": 6, "seconds": 42, "runs": 1},
  "chase": {"best": 2320, "distance": 111, "treats": 2, "seconds": 7, "runs": 1}}
 g.refresh_mode_bests()
 for dims in [Vector2i(390,844), Vector2i(320,568)]:
  root.size = dims
  for i in range(8): await process_frame
  g.refresh_mode_bests()
  for i in range(4): await process_frame
  var canvas := root.get_visible_rect().size
  var pop: PopupMenu = g.mode_select.get_popup()
  pop.reset_size()
  var f: Font = pop.get_theme_font("font")
  var fs: int = pop.get_theme_font_size("font_size")
  print("== canvas ", canvas, " (window ", dims, ") popup min=", pop.get_contents_minimum_size())
  for i in range(pop.item_count):
   var t := pop.get_item_text(i)
   var w := f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
   print("   ", i, " '", t, "' text=", snappedf(w, 0.1), " fits-canvas=", w <= canvas.x)
  print("   popup min width vs canvas: ", pop.get_contents_minimum_size().x, " vs ", canvas.x, " over=", pop.get_contents_minimum_size().x - canvas.x)
 print("done")
 quit()
