extends SceneTree
# C2399fv: C2399fu found the mode picker's PopupMenu was never measured by the
# Control sweeps. Every other PopupMenu in the game has the same blind spot, so
# this walks them all - the guide's JUMP TO A SECTION list, the run-history
# filter and anything else - and reports each one's contents against the canvas.
func _init(): call_deferred("run")
var g
func measure(tag: String, pop: PopupMenu, canvas: Vector2):
 if pop == null or pop.item_count == 0: return
 var longest := ""
 var widest := 0.0
 var f: Font = pop.get_theme_font("font")
 var fs: int = pop.get_theme_font_size("font_size")
 for i in range(pop.item_count):
  var t := pop.get_item_text(i)
  var w := f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
  if w > widest: widest = w; longest = t
 var min := pop.get_contents_minimum_size()
 print("   ", tag, ": items=", pop.item_count, " min=", min, " canvas=", canvas.x, " over=", snappedf(min.x - canvas.x, 0.1), " longest='", longest, "' (", snappedf(widest, 0.1), ")")
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.stats = {"story": {"best": 1240, "distance": 320, "treats": 22, "seconds": 180, "runs": 9},
  "chill": {"best": 188, "distance": 210, "treats": 11, "seconds": 95, "runs": 4},
  "hard": {"best": 1465, "distance": 298, "treats": 16, "seconds": 94, "runs": 6},
  "mission": {"best": 870, "distance": 252, "treats": 6, "seconds": 40, "runs": 2},
  "daily": {"best": 300, "distance": 300, "treats": 6, "seconds": 42, "runs": 1},
  "chase": {"best": 2320, "distance": 111, "treats": 2, "seconds": 7, "runs": 1}}
 g.level = 5; g.pieces = g.PIECES.duplicate()
 for dims in [Vector2i(390,844), Vector2i(320,568)]:
  root.size = dims
  for i in range(8): await process_frame
  g.refresh_mode_bests()
  for i in range(3): await process_frame
  var canvas := root.get_visible_rect().size
  print("== canvas ", canvas, " (window ", dims, ")")
  measure("mode picker", g.mode_select.get_popup(), canvas)
  load("res://scripts/visuals/how_to_play.gd").open(g)
  for i in range(8): await process_frame
  for n in root.find_children("*", "PopupMenu", true, false):
   if n is PopupMenu and n.item_count > 0: measure("guide popup", n, canvas)
  g.return_menu()
  for i in range(6): await process_frame
  g.open_stats()
  for i in range(8): await process_frame
  for n in root.find_children("*", "PopupMenu", true, false):
   if n is PopupMenu and n.item_count > 0: measure("stats popup", n, canvas)
  g.return_menu()
  for i in range(6): await process_frame
 print("done")
 quit()
