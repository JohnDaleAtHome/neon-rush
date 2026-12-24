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
 var reset_ok: bool = int(g.get("best_near_miss_streak") if g.get("best_near_miss_streak") != null else 0) == 0
 near(g, 1.4); near(g, 1.4); near(g, 1.4)
 var tracked: int = int(g.get("best_near_miss_streak") if g.get("best_near_miss_streak") != null else 0)
 g.score = 320
 g.distance = 96.0
 g.collected = 4
 g.elapsed = 21.0
 g.finish_run("Run ended.")
 var card: String = g.message.text
 print("TRACKED=", tracked, " STREAK=", g.near_miss_streak, " RESET_OK=", reset_ok)
 print("CARD=", card.replace("\n"," | "))
 print("HAS_LINE=", card.contains("Near misses 3 · best streak x3"), " OLD_LINE=", card.contains("Best near-miss streak x3"))
 # A single near miss stays quiet, and a fresh run clears the tracked best.
 g.start_level()
 g.spawn_time = 999.0
 near(g, 1.4)
 g.score = 40; g.distance = 20.0; g.collected = 1; g.elapsed = 6.0
 g.finish_run("Run ended.")
 print("SINGLE_QUIET=", not g.message.text.contains("best streak") and not g.message.text.contains("Near misses"))
 print("RESET_AFTER=", g.get("best_near_miss_streak"))
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.start_level()
  g.spawn_time = 999.0
  near(g, 1.4); near(g, 1.4); near(g, 1.4); near(g, 1.4)
  g.score = 640; g.distance = 180.0; g.collected = 7; g.elapsed = 38.0
  g.finish_run("Run ended.")
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
