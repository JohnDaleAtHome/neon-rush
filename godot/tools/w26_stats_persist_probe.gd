extends SceneTree
# Step 28 probe: stats + gold_unlocked + journey checkpoint persistence across relaunch.
# Usage: godot --path . -s w26_stats_persist_probe.gd -- <phase>
# A: set stats/history/totals + gold + checkpoint, save, quit
# B: relaunch, print loaded values
# C/D: corrupt stats.json / journey.json, relaunch, print
func _init(): call_deferred("run")
func run():
 var phase = "B"
 var args = OS.get_cmdline_user_args()
 if args.size() > 0: phase = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 print("USERDIR=", ProjectSettings.globalize_path("user://"))
 if phase == "A":
  g.stats["easy"] = {"best":140,"distance":140,"treats":7,"seconds":31,"runs":3}
  g.stats["story"] = {"best":0,"distance":0,"treats":0,"seconds":0,"runs":5}
  g.history = [
   {"mode":"easy","score":140,"distance":140,"treats":7,"seconds":31,"completed_at":"2026-12-03"},
   {"mode":"bogus","score":1,"distance":1,"treats":0,"seconds":1,"completed_at":"x"},
   {"mode":"easy","score":-5,"distance":10,"treats":1,"seconds":5,"completed_at":"x"},
   {"mode":"story","score":100,"distance":100,"treats":3,"seconds":20,"completed_at":"x","level":2,"outcome":"reunion"},
   {"mode":"daily","score":300,"distance":300,"treats":9,"seconds":50,"completed_at":"x"}]
  g.totals = {"runs":9,"distance":700,"treats":20,"seconds":120}
  g.gold_unlocked = true
  g.save_stats()
  g.save_options()
  g.level = 2
  g.pieces = ["Moon Dew Vial","Silver Lantern"]
  g.save_checkpoint()
  print("SAVED ok")
 else:
  var e = g.stats.get("easy",{})
  var s = g.stats.get("story",{})
  print("LOADED easy_best=", e.get("best","?"), " story_runs=", s.get("runs","?"),
   " hist_size=", g.history.size(), " modes=", g.history.map(func(r): return r.get("mode","?")),
   " story_row_level=", g.history[1].get("level","?") if g.history.size()>1 else "?",
   " totals_runs=", g.totals.get("runs","?"), " totals_scope=", g.totals_scope.left(12),
   " gold=", g.gold_unlocked, " level=", g.level, " pieces=", g.pieces)
 quit(0)
