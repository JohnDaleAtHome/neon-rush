extends SceneTree
# Step 39 probe: stats export JSON + CSV (content, escaping, round trip).
var g
func _init(): call_deferred("run")
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.stats["easy"] = {"best":140,"distance":140,"treats":7,"seconds":31,"runs":3}
 g.history = [
  {"mode":"easy","score":140,"distance":140,"treats":7,"seconds":31,"completed_at":"2026-12-04"},
  {"mode":"story","score":100,"distance":100,"treats":3,"seconds":20,"completed_at":"x","level":2,"outcome":"reunion, with \"quotes\"\nand newline"}]
 g.totals = {"runs":9,"distance":700,"treats":20,"seconds":120}
 g.export_stats("JSON")
 g.export_stats("CSV")
 var fj = FileAccess.open("user://neon-rush-stats.json", FileAccess.READ)
 var parsed = JSON.parse_string(fj.get_as_text()) if fj else null
 print("JSON: parses=",parsed is Dictionary," easy_best=",parsed.records.easy.best if parsed else "?"," hist_rows=",parsed.history.size() if parsed else "?"," totals_runs=",parsed.totals.runs if parsed else "?"," fmt=",parsed.get("format_version","?") if parsed else "?")
 var fc = FileAccess.open("user://neon-rush-stats.csv", FileAccess.READ)
 var lines = fc.get_as_text().split("\n") if fc else PackedStringArray()
 print("CSV: lines=",lines.size())
 for l in lines: print("CSVROW: [",l,"]")
 quit(0)
