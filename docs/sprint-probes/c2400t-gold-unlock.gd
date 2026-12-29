extends SceneTree
# C2400t: gold accents unlock on the first gold run. Check the unlock lands
# immediately - the settings row enabling, the hint going away and the accent
# applying - rather than after a reload.
func _init(): call_deferred("run")
var g
func gold_row() -> CheckButton:
 for n in g.popup_stack.back().find_children("*", "CheckButton", true, false):
  if n is CheckButton and n.text.begins_with("Gold accents"): return n
 return null
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 print("before: gold_unlocked=", g.gold_unlocked, " options.gold=", g.options.gold)
 g.open_settings()
 for i in range(6): await process_frame
 var row := gold_row()
 print("settings before: text='", row.text, "' disabled=", row.disabled)
 g.return_menu()
 for i in range(6): await process_frame
 # a gold run: 250m and 10 treats in RUSH
 g.mode = "hard"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for f in range(20): g._process(1.0/60.0); await process_frame
 g.distance = 260.0; g.collected = 11
 # the gold check runs in the endless update, not in finish_run: let frames run
 for f in range(12): g._process(1.0/60.0); await process_frame
 print("after gold run: gold_unlocked=", g.gold_unlocked, " run_goal=", g.run_goal, " banner_mentions_gold=", g.message.text.to_lower().contains("gold"))
 print("banner: ", g.message.text.replace("\n", " | "))
 g.finish_run("You crashed into a tall block.")
 for f in range(6): g._process(1.0/60.0); await process_frame
 g.return_menu()
 for i in range(8): await process_frame
 g.open_settings()
 for i in range(6): await process_frame
 row = gold_row()
 print("settings after: text='", row.text, "' disabled=", row.disabled)
 row.button_pressed = true
 row.toggled.emit(true)
 for i in range(4): await process_frame
 print("accent on: options.gold=", g.options.gold, " saved_unlocked=", g.options.get("gold_unlocked", false))
 print("done")
 quit()
