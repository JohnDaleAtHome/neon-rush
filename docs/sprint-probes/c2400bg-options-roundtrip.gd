extends SceneTree
# C2400bg: does every Settings row survive a save and a reload?
# A player flips a toggle, leaves, comes back, and expects it to still be set.
# The probe walks every key in the options dictionary, writes a valid non-default
# value through save_options(), resets the live dictionary to defaults, reads it
# back with load_options(), and reports any key that did not come back.
# sound is skipped on purpose: the game starts muted every visit by design.
func _init(): call_deferred("run")

func flipped(key: String, value):
	match key:
		"volume": return "low"
		"swipe": return 65
		"hand": return "left" if value != "left" else "center"
		"color": return "mint" if value != "mint" else "pink"
		"shape": return "sphere" if value != "sphere" else "rabbit"
		"last_mode": return "chase" if value != "chase" else "story"
	return not bool(value)

func run():
	var g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(10): await process_frame
	var defaults: Dictionary = g.options.duplicate()
	var bad := 0
	var checked := 0
	for key in defaults.keys():
		if key == "sound": continue
		checked += 1
		var want = flipped(key, defaults[key])
		g.options[key] = want
		g.save_options()
		g.options = defaults.duplicate()
		g.load_options()
		var got = g.options.get(key)
		if str(got) != str(want):
			print("!! %s did not persist: wrote %s, read back %s" % [key, str(want), str(got)])
			bad += 1
	print("!! options round-trip: %d checked, %d did not persist" % [checked, bad])
	print("done")
	quit()
