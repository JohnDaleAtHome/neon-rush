extends SceneTree
func _init(): call_deferred("run")
func run() -> void:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = true
 g.stats.erase("daily")
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.mode = "daily"
 for n in [1319, 1320]:
  g.start_level()
  g.stop_audio()
  g.distance = 260.0
  g.score = float(n)
  g.guard = 0.0
  g.last_hit_kind = "low"
  g.hurt()
  assert(not g.running and g.stats.daily.best == n)
  assert(not g.stats.has("daily_last_date") and not g.stats.has("daily_streak"))
  assert(g.message.text.begins_with("DAILY NOT CLEARED") and g.action.text == "RETRY DAILY")
  assert(("First Daily score!" if n == 1319 else "New Daily best score!") in g.message.text)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(11) as Label
 assert(list.get_child(10).text == "MODES AND GOALS")
 var hint := body.text.split("\n")[-1]
 assert(("even if you crash before 300m" in hint) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - (235 if args[0].contains("844x390") else 298))
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED first and higher Daily scores both bank on 260m crashes, with no clear or streak awarded")
 quit()
