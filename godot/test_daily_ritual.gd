extends SceneTree

func snapshot_kinds(g) -> Array:
 var out = []
 for e in g.entities: out.append(str(e.get_meta("kind")) + "@" + str(snapped(e.position.x, 0.01)) + "," + str(snapped(e.position.z, 0.01)))
 return out

func sample(g, frames: int) -> Array:
 for i in range(frames):
  g.guard = 99.0 # keep the runner alive so the spawn stream is fully sampled
  await process_frame
 return snapshot_kinds(g)

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(6): await process_frame
 assert("daily" in g.mode_names, "daily mode selectable")
 assert(g.DAILY_GOAL > 0, "daily goal set")

 # determinism: two runs on the same day produce the same hazard stream
 g.mode = "daily"; g.start_level()
 var first = await sample(g, 240)
 assert(first.size() > 0, "daily run spawns entities")
 g.start_level()
 var second = await sample(g, 240)
 assert(first == second, "same date seeds the same layout: %d vs %d entities" % [first.size(), second.size()])

 # a different mode does not reuse the daily seed stream
 g.mode = "normal"; g.start_level()
 var normal_run = await sample(g, 240)
 assert(normal_run != first, "endless normal is not pinned to the daily seed")

 # completion: crossing DAILY_GOAL finishes the run and records the date
 g.mode = "daily"; g.start_level()
 for i in range(30):
  g.guard = 99.0
  await process_frame
 for e in g.entities: e.queue_free()
 g.entities.clear()
 g.distance = g.DAILY_GOAL - 0.05
 for i in range(10):
  g.guard = 99.0
  await process_frame
  if not g.running: break
 assert(not g.running, "daily run ends at the goal distance")
 assert(g.stats.get("daily_last_date") == g.daily_date(), "daily completion recorded for today")
 var rec = g.stats.get("daily", {})
 assert(int(rec.get("runs", 0)) >= 1, "daily attempt recorded in stats")
 assert(g.stats.get("story", null) == null, "daily run leaves story progress untouched")

 print("DAILY_RITUAL_TEST_PASS: deterministic seed, goal finish, date + stats recorded")
 quit()
