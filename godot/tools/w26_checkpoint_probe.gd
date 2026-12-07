extends SceneTree
# Step 74 probe: story checkpoint save/restore (journey.json) across instances.
# Mechanics under test (main.gd): save_checkpoint writes {level, pieces}; load_checkpoint
# validates level 0-5, pieces.size()==level, exact ordered PIECES match, else ignores.
# Level complete appends PIECES[level], level+=1, saves. NEW JOURNEY resets to 0/[].
var g
var fails = 0
const JPATH = "user://journey.json"
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func wipe():
 if FileAccess.file_exists(JPATH): DirAccess.remove_absolute(JPATH)
func write_journey(text: String):
 var f = FileAccess.open(JPATH, FileAccess.WRITE)
 f.store_string(text)
 f.close()
func fresh_instance():
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stop_audio()
func _init(): call_deferred("run")
func run():
 var P = ["Moon Dew Vial", "Silver Lantern", "Cinnamon Blossom", "Tide Pearl", "Eclipse Key"]
 # S1/S2: round-trip - save level 3 with 3 pieces, fresh instance restores them.
 wipe()
 await fresh_instance()
 g.mode = "story"; g.level = 3; g.pieces = P.slice(0, 3)
 g.save_checkpoint()
 var saved = JSON.parse_string(FileAccess.open(JPATH, FileAccess.READ).get_as_text())
 check("S1 file holds level 3 and 3 pieces", saved is Dictionary and int(saved.get("level",-1)) == 3 and saved.get("pieces",[]).size() == 3)
 await fresh_instance()
 check("S2 restore: level 3", g.level == 3)
 check("S2 restore: exact ordered pieces", g.pieces == P.slice(0, 3))
 # S3: corrupt JSON -> ignored, defaults kept, no crash.
 write_journey("not json{{{")
 await fresh_instance()
 check("S3 corrupt JSON ignored", g.level == 0 and g.pieces == [])
 # S4: pieces.size() != level -> ignored.
 write_journey(JSON.stringify({"level":2,"pieces":[P[0]]}))
 await fresh_instance()
 check("S4 size/level mismatch ignored", g.level == 0 and g.pieces == [])
 # S5: wrong piece name -> ignored.
 write_journey(JSON.stringify({"level":1,"pieces":["Fake Piece"]}))
 await fresh_instance()
 check("S5 wrong piece name ignored", g.level == 0 and g.pieces == [])
 # S6: out-of-range level -> ignored.
 write_journey(JSON.stringify({"level":9,"pieces":[]}))
 await fresh_instance()
 check("S6 out-of-range level ignored", g.level == 0 and g.pieces == [])
 # S7: boundary - level 5 with all 5 pieces restores.
 write_journey(JSON.stringify({"level":5,"pieces":P}))
 await fresh_instance()
 check("S7 level 5 boundary restores", g.level == 5 and g.pieces == P)
 # S8: level-complete flow appends the piece, advances, saves.
 wipe()
 await fresh_instance()
 g.mode = "story"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
 g.unlock = true
 for i in range(60 * 8):
  g._process(1.0/60.0)
  if g.level == 1: break
 check("S8 level complete advances to 1 with piece", g.level == 1 and g.pieces == [P[0]])
 saved = JSON.parse_string(FileAccess.open(JPATH, FileAccess.READ).get_as_text())
 check("S8 checkpoint saved at completion", saved is Dictionary and int(saved.get("level",-1)) == 1 and saved.get("pieces",[]) == [P[0]])
 # S9: NEW JOURNEY resets checkpoint.
 g.on_fresh_pressed()
 check("S9 new journey resets level and pieces", g.level == 0 and g.pieces == [])
 saved = JSON.parse_string(FileAccess.open(JPATH, FileAccess.READ).get_as_text())
 check("S9 reset saved", saved is Dictionary and int(saved.get("level",-1)) == 0 and saved.get("pieces",[]) == [])
 wipe()
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
