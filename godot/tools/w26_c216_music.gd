extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 0; g.pieces = []; g.options.sound = true
 g.start_level()
 g.music_fade_t = 0.0; g.music_player.volume_db = -16.0
 # world change: meadow -> dunes track
 g.level = 1
 g.apply_music()
 print("SWAP: path=", g.music_player.stream.resource_path, " fade_t=", g.music_fade_t, " db=", g.music_player.volume_db)
 for i in range(30): g._process(1.0/60.0)
 print("MID: db=", g.music_player.volume_db)
 for i in range(40): g._process(1.0/60.0)
 print("END: db=", g.music_player.volume_db, " fade_t=", g.music_fade_t)
 quit(0)
