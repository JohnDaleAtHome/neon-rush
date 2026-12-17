extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.history = [{"mode":"story","score":1028,"distance":364,"treats":6,"seconds":30,"completed_at":"2026-11-01T02:00:00","level":2,"outcome":"level complete"},{"mode":"normal","score":10,"distance":5,"treats":0,"seconds":1,"completed_at":"date,quoted","outcome":"a \"quote\"\nand line"}]
 var original = g.history.duplicate(true)
 var csv = g.stats_csv()
 assert(csv.begins_with("mode,score,distance_m,treats,seconds,completed_at,story_level,outcome\n"))
 assert("story,1028,364,6,30,2026-11-01T02:00:00,2,level complete\n" in csv)
 assert("normal,10,5,0,1,\"date,quoted\",,\"a \"\"quote\"\"\nand line\"\n" in csv)
 assert(g.csv_cell("a\rb") == "\"a\rb\"")
 assert(g.csv_cell(0) == "0" and g.csv_cell("") == "")
 assert(g.history == original)
 g.history = []
 assert(g.stats_csv().split("\n").size() == 2)
 g.open_stats()
 await process_frame
 var sc = g.popup_stack.back().get_child(0) as ScrollContainer
 var row: HBoxContainer
 for child in sc.get_child(0).get_children():
  if child is HBoxContainer and child.get_child(0) is Button and child.get_child(0).text == "EXPORT JSON":
   row = child
 assert(row != null and row.get_child(1).text == "EXPORT CSV")
 for size in [Vector2i(320,568), Vector2i(844,390)]:
  root.size = size
  await process_frame
  await process_frame
  var left: Button = row.get_child(0)
  var right: Button = row.get_child(1)
  assert(absf(left.size.x - right.size.x) <= 1 and left.size.y >= 44 and right.size.y >= 44)
  assert(absf(right.get_rect().end.x - row.size.x) <= 1 and not sc.get_h_scroll_bar().visible)
 print("PASS CSV story level/outcome, additive columns, numeric/empty cells, comma/quote/newline escaping and no mutation")
 quit()
