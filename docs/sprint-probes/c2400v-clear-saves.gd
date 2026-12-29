extends SceneTree
# C2400v: finishing a chapter has to save the piece and the next level, so a
# player who closes the game after a clear comes back where they left off.
func _init(): call_deferred("run")
var g
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = "story"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for f in range(30): g._process(1.0/60.0); await process_frame
 print("start: level=", g.level + 1, " pieces=", g.pieces.size())
 g.dew = g.MEADOW_DEW_GOAL
 for f in range(30): g._process(1.0/60.0); await process_frame
 print("dew met: running=", g.running, " action='", g.action.text, "'")
 g.on_action()
 for f in range(400): g._process(1.0/60.0); await process_frame
 print("after the crossing action: level=", g.level + 1, " pieces=", g.pieces.size(), " running=", g.running)
 print("card: ", g.message.text.replace("\n", " | ").substr(0, 200))
 # what the save says now
 var path := "user://journey.json"
 if FileAccess.file_exists(path):
  var txt := FileAccess.get_file_as_string(path)
  print("journey.json: ", txt)
 else:
  print("journey.json: MISSING")
 g.return_menu()
 for i in range(8): await process_frame
 print("menu: picker='", g.mode_select.get_item_text(0), "' action='", g.action.text, "'")
 print("done")
 quit()
