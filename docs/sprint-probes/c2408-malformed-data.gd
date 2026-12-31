extends SceneTree
# C2408: malformed and imported data. Every case prints before it runs, so the
# last line printed names the case that threw.
func _init(): call_deferred("run")

func try(label: String, g, data) -> void:
 print("CASE ", label)
 var ok = g.apply_stats_data(data)
 print("  ok=", ok, " daily_last=", g.stats.get("daily_last_date", "<none>"), " streak=", g.stats.get("daily_streak", "<none>"), " history=", g.history.size())

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 try("null record", g, {"records":{"normal":null},"history":[]})
 try("array record", g, {"records":{"normal":[1,2]},"history":[]})
 try("null row", g, {"records":{},"history":[null]})
 try("huge score", g, {"records":{},"history":[{"mode":"normal","score":1e300,"distance":1,"treats":0,"seconds":1}]})
 try("impossible date 13", g, {"records":{"daily_last_date":"2026-13-01","daily_streak":4},"history":[]})
 try("impossible date feb30", g, {"records":{"daily_last_date":"2026-02-30","daily_streak":4},"history":[]})
 try("zero day", g, {"records":{"daily_last_date":"2026-00-00","daily_streak":2},"history":[]})
 try("future date", g, {"records":{"daily_last_date":"2099-01-01","daily_streak":9},"history":[]})
 try("real leap day 2024-02-29", g, {"records":{"daily_last_date":"2024-02-29","daily_streak":1},"history":[]})
 try("not a leap day 2026-02-29", g, {"records":{"daily_last_date":"2026-02-29","daily_streak":1},"history":[]})
 var many := []
 for i in range(60): many.append({"mode":"normal","score":i,"distance":i,"treats":0,"seconds":1,"completed_at":"2026-12-30T10:00:00"})
 try("60 rows", g, {"records":{},"history":many})
 print("  history cap: ", g.history.size(), " first score: ", g.history[0].get("score"))
 print("CASE hostile strings")
 print("  friendly_run_date(''):", g.friendly_run_date(""))
 print("  friendly_run_date('2026-13-45'):", g.friendly_run_date("2026-13-45"))
 print("  friendly_run_date('not-a-date'):", g.friendly_run_date("not-a-date"))
 print("  history_run_stamp('2026-12-30'):", g.history_run_stamp("2026-12-30"))
 print("  history_run_stamp('2026-12-30T99:99:00'):", g.history_run_stamp("2026-12-30T99:99:00"))
 print("  legacy_date({}):", g.legacy_date({}))
 print("  legacy_date('x'):", g.legacy_date("x"))
 print("  legacy_date(1e20):", g.legacy_date(1e20))
 print("  fmt_playtime(-5):", g.fmt_playtime(-5))
 print("  format_hud_elapsed(-5):", g.format_hud_elapsed(-5))
 print("  format_hud_elapsed(359999):", g.format_hud_elapsed(359999))
 print("  valid_utf8 check of a lone byte:", g.valid_utf8_bytes(PackedByteArray([0xB7])))
 print("CASE csv with hostile row")
 g.history = [{"mode":"normal","score":1,"distance":1,"treats":1,"seconds":1,"completed_at":"x","outcome":"a,b\"c\nd"}]
 print("  csv: ", g.stats_csv().replace("\n","\\n"))
 print("CASE mode records hostile")
 print("  ", g.mode_records_text("daily", {"best":"x","runs":-3,"closest":"y"}))
 print("CASE options hostile")
 print("  ", g.validated_options({"swipe":45.0001,"hand":null,"light":1,"motion":"reduce"}))
 print("DONE")
 quit()
