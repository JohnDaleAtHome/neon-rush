extends SceneTree
# Step 33 probe: daily completion marker lifecycle - set on completion, persistence across relaunch.
# Usage: -s w26_daily_rollover_probe.gd -- <phase>   (A: complete daily + save; B: relaunch + read)
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n): g._process(1.0/60.0)
func run():
 var phase = "A"
 var args = OS.get_cmdline_user_args()
 if args.size() > 0: phase = args[0]
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 if phase == "A":
  g.mode="daily"; g.options.sound=false
  g.start_level(); g.stop_audio(); g.rng.seed=g.daily_seed()
  g.distance = g.DAILY_GOAL - 1.0
  step(30)
  print("A: running=",g.running," last_date=",g.stats.get("daily_last_date","<unset>")," today=",g.daily_date()," beat=",g.message.text.find("Daily ritual cleared")>=0)
  g.save_stats()
  # also confirm same-day reseed is identical
  g.start_level(); g.stop_audio()
  print("A: same-day reseed rng state match=", g.rng.seed == (hash(g.daily_date()) & 0x7fffffff))
 else:
  print("B: last_date after relaunch=", g.stats.get("daily_last_date","<unset>"), " daily_record=", g.stats.get("daily",{}))
 quit(0)
