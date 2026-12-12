extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "normal"; g.options.sound = true
 g.start_level(); g.stop_audio()
 g.spawn_time = 999
 g.audio_players.clear()
 # 400m: not a big mark - silent
 g.distance = 399.9; g.dist_mark = 3
 g._process(0.05)
 var n400 = 0
 for p in g.audio_players: n400 += 1
 # 500m: big mark - chime
 g.audio_players.clear()
 g.distance = 499.9; g.dist_mark = 4
 g._process(0.05)
 var kinds = []
 for p in g.audio_players: kinds.append(p.stream.resource_path if p.stream else "none")
 print("M400_SOUNDS=", n400, " M500_AUDIO=", kinds, " MARK=", g.dist_mark)
 quit(0)
