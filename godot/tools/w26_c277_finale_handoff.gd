extends SceneTree
func _init(): call_deferred("run")
func hit(g, hp: int) -> Array:
 g.start_level()
 g.spawn_time = 999
 g.boss_clock = 2.5
 g._process(0.01)
 g.stop_audio()
 g.boss_hp = hp
 var shot = g.box(Vector3(0.1, 0.1, 0.9), Vector3(g.boss.position.x, 1.4, -18.0), Color.WHITE)
 shot.set_meta("kind", "shot")
 g.entities.append(shot)
 g._process(0.01)
 var clips: Array[String] = []
 for p in g.audio_players: clips.append(p.stream.resource_path.get_file())
 return [clips, int(g.boss_hp), g.finale]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 var ordinary := hit(g, 3)
 var last := hit(g, 1)
 print("FINALE HANDOFF: ordinary=", ordinary, " final=", last)
 var ok: bool = ordinary == [["guardian_hit.wav"],2,false] and last == [["finale_start.wav"],0,true]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
