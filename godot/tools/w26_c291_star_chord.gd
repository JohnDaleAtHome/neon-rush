extends SceneTree
func _init(): call_deferred("run")
func add_star(g):
 var star = g.box(Vector3.ONE, Vector3(0, 1.0, -0.5), Color.WHITE)
 star.set_meta("kind", "star")
 g.entities.append(star)
func catch_frame(g, count: int) -> Array:
 g.stop_audio()
 for i in range(count): add_star(g)
 g._process(0.01)
 var notes: Array = []
 for p in g.audio_players: notes.append([roundi(p.pitch_scale * 100), roundi(p.volume_db)])
 return notes
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = true
 g.start_level()
 g.begin_finale()
 var cluster := catch_frame(g,3)
 var solo := catch_frame(g,1)
 print("STAR CHORD: cluster=",cluster," solo=",solo," total=",g.finale_stars)
 var ok: bool = cluster == [[100,-8],[112,-17],[126,-17]] and solo == [[150,-8]] and g.finale_stars == 4
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
