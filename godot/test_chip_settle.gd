extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = false
 g.options.light = false
 for m in ["easy", "normal", "hard", "chase"]:
  g.mode = m
  g.stats.erase(m)
  g.start_level()
  g.score = 120
  g.distance = 60.0
  g.collected = 3
  g.finish_run("test")
  var rows: PackedStringArray = g.hud.text.split("\n")
  var row := str(rows[rows.size() - 1])
  if m == "chase": row = str(rows[rows.size() - 2])
  assert(row.begins_with("Best "), "%s chip settles the best line, got: %s" % [m, g.hud.text.replace("\n", " | ")])
  assert(not row.contains("to beat best") and not row.begins_with("First run"), "%s chip drops the live wording: %s" % [m, row])
  assert(g.message.text.length() > 0 and g.message.text.contains("120"), "%s keeps the results text" % m)
 print("PASS chip settles the best line after a run")
 quit()
