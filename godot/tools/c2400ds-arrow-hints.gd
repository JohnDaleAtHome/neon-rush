extends SceneTree
# C2400ds: every arrow-bearing control hint after the touch transform, printed so
# a stray glyph or an awkward leftover shows up. Run headless.
var g

func _init(): call_deferred("run")

func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(4): await process_frame
	var samples := [
		"SWIPE/← → UNDER STARS · SAFE TO MISS",
		"Swipe/← → for bonus stars. The bright ring is your lane. Safe to miss.",
		"Bolt aims center. As it nears:\nSide swipe/← → or swipe up/Space.",
		"Swipe right/→ to center",
		"Swipe left/← to center",
		"Bee swarm: swipe sideways/← →. No jump.",
		"Bolt lock-on: swipe sideways/← →.\nOr swipe up/Space as it nears.",
		"swipe left/right or ←/→",
		"SWIPE RIGHT/→ TO CENTER",
		"SWIPE LEFT/← TO CENTER",
		"HELP THE FIREFLY · LEFT/RIGHT · SWIPE/← →",
		"LEFT/RIGHT (← →)",
		"RIGHT/→ to center",
		"LEFT/← TO CENTER",
		"Low blocks: JUMP or Space.",
		"swipe up or press Space",
		"slide under the arch: swipe down or Down key",
		"Swipe up or Space as it nears.",
		"Shield open: lined up. Tap FIRE or press F.",
		"Then tap FIRE or press F.",
		"Dodge bolts. Jump rings. Tap FIRE or press F when the shield opens.",
	]
	var bad := 0
	for s in samples:
		var out: String = g.touch_hint_text(s, true)
		var stray: bool = out.contains("←") or out.contains("→") or out.contains("Space") or out.contains("()")
		if stray: bad += 1
		print("%s  %s  ->  %s" % ["STRAY" if stray else "ok   ", s.replace("\n", " / "), out.replace("\n", " / ")])
	print("arrow hints: %d with a stray key or glyph" % bad)
	g.queue_free(); await process_frame
	quit(0)
