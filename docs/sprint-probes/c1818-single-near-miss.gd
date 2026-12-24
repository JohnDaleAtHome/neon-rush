extends SceneTree
func _init(): call_deferred("run")
func near(g, x):
 var h = g.box(Vector3.ONE, Vector3(x,0,0), Color.WHITE)
 h.set_meta("kind","tall")
 g.entities.append(h)
 g._process(0.08)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.reduced_motion = true
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 # Three isolated close dodges, each more than four seconds after the last, so
 # the run has near-miss credit but never a streak of two.
 near(g, 1.4)
 g.elapsed = 5.0
 near(g, 1.4)
 g.elapsed = 10.0
 near(g, 1.4)
 var total: int = g.near_miss_total
 var best: int = g.best_near_miss_streak
 g.score = 285
 g.distance = 88.0
 g.collected = 3
 g.elapsed = 19.0
 g.finish_run("Run ended.")
 var card: String = g.message.text
 print("TOTAL=", total, " BEST=", best, " STREAK=", g.near_miss_streak)
 print("CARD=", card.replace("\n"," | "))
 print("HAS_COUNT=", card.contains("Near misses 3"), " HAS_STREAK_LINE=", card.contains("best streak"))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
