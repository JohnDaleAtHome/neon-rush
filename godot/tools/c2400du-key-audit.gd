extends SceneTree
# C2400du: every key name left in a string literal after the touch wording
# transform. Reads main.gd as text, pulls the quoted literals, keeps the ones that
# name a keyboard control, runs them through touch_hint_text and reports what
# still leaks on a device with no keyboard.
# usage: godot --headless --path . --script res://tools/c2400du-key-audit.gd
var g

func _init(): call_deferred("run")

func run():
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(4): await process_frame
	var text := FileAccess.get_file_as_string("res://scripts/main.gd")
	var rx := RegEx.new()
	rx.compile('"((?:[^"\\\\]|\\\\.)*)"')
	var tokens := ["Space", "press F", "Esc", "Down key", "\u2190", "\u2192", "Left/Right"]
	var seen := {}
	var candidates := 0
	var leaks := []
	for m in rx.search_all(text):
		var lit: String = m.get_string(1)
		if lit.length() < 4: continue
		if lit.begins_with("res://") or lit.contains(".png") or lit.contains(".gd") or lit.contains(".svg") or lit.contains(".cfg"): continue
		var has_token := false
		for t in tokens:
			if lit.contains(t): has_token = true
		if not has_token: continue
		candidates += 1
		var out: String = g.touch_hint_text(lit, true)
		var still := false
		for t in tokens:
			if out.contains(t): still = true
		if still and not seen.has(lit):
			seen[lit] = true
			leaks.append(lit)
	print("literals naming a keyboard control: %d, still leaking on touch: %d" % [candidates, leaks.size()])
	for lit in leaks:
		print("  LEAK  %s   ->   %s" % [lit.replace("\n", " / "), g.touch_hint_text(lit, true).replace("\n", " / ")])
	g.queue_free(); await process_frame
	quit(0)
