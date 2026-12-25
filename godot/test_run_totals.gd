extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
 g.import_legacy_totals({"totals":{"runs":30,"distance":5000,"orbs":120}})
 assert(g.totals.runs == 30 and g.totals.treats == 120)
 g.mode = "story"
 g.level = 0
 g.start_level()
 g.distance = 20
 g.collected = 2
 g.elapsed = 3
 g.record_story_attempt("discarded")
 g.record_story_attempt("discarded")
 assert(g.totals.runs == 31 and g.totals.distance == 5020 and g.totals.treats == 122 and g.totals.seconds == 3)
 var payload = {"records":g.stats.duplicate(true),"history":g.history.duplicate(true),"totals":g.totals.duplicate(),"totals_scope":g.totals_scope}
 assert(g.apply_stats_data(payload))
 assert(g.totals.runs == 31)
 g.open_stats()
 var labels: Array[String] = []
 collect_labels(g.popup_stack.back(), labels)
 var text := "\n".join(labels)
 assert("Includes totals from before the game update\n31 recorded attempts\n5,020m · 122\u00a0treats\nRun time: 3s" in text)
 assert(g.totals_scope == payload.totals_scope and g.totals == payload.totals)
 g.popup_stack.back().free()
 assert(g.apply_stats_data({"records":{},"history":[]}))
 assert(g.totals.runs == 0 and "this engine update" in g.totals_scope)
 # An older save with nonzero totals has no trustworthy start date. Applying
 # it must clear a date from an earlier payload, and another run must not
 # label those existing attempts as today's.
 g.add_run_totals()
 assert(g.totals.get("since") == g.daily_date(), "the first tracked attempt establishes a start date")
 var fresh = {"records":{},"history":[],"totals":g.totals.duplicate()}
 assert(g.apply_stats_data(fresh))
 assert(g.totals.get("since") == g.daily_date(), "a known start date round-trips")
 assert(g.apply_stats_data({"records":{},"history":[],"totals":{"runs":7,"distance":400}}))
 assert(not g.totals.has("since"), "a restored save must not inherit another save's date")
 g.add_run_totals()
 assert(g.totals.runs == 8 and not g.totals.has("since"), "an eighth run must not invent the first run's date")
 print("PASS legacy totals, one-attempt increments, backup restore and honest missing-baseline scope")
 quit()

func collect_labels(node: Node, labels: Array[String]):
 if node is Label: labels.append(node.text)
 for child in node.get_children(): collect_labels(child, labels)
