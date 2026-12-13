extends SceneTree
func _init(): call_deferred("run")
func encounter(g, chapter: int) -> Array:
 g.level = chapter
 g.pieces = g.PIECES.slice(0,chapter)
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.elapsed = 25.0 if chapter == 1 else 1.0
 g.dew = 6 if chapter == 0 else 0
 g._process(0.02)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.pitch_scale * 100)])
 return [clips, g.action.text, g.pending_advance, g.music_player.playing]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.options.sound = true
 var meadow := encounter(g,0)
 var lantern := encounter(g,1)
 print("STORY FIND: Meadow=",meadow," Lantern=",lantern)
 var ok: bool = meadow == [[["star.wav",75]],"TAKE MOON DEW VIAL",true,false] and lantern == [[["bell.wav",152]],"LIFT SILVER LANTERN",true,false]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
