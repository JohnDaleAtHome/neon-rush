extends SceneTree
func _init(): call_deferred("run")
func storm(g, audible: bool) -> Array:
 g.options.sound = audible
 g.start_level()
 g.begin_finale()
 g.stop_audio()
 var events: Array = []
 for i in range(3):
  g.update_star_storm(0.35)
  var clips: Array = []
  for p in g.audio_players: clips.append([p.stream.resource_path.get_file(), roundi(p.volume_db)])
  events.append(clips)
  g.stop_audio()
 return [events, g.entities.size(), g.finale_stars]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 var audible := storm(g, true)
 var muted := storm(g, false)
 print("FIRST FALLING STAR: audible=", audible, " muted=", muted)
 var ok: bool = audible == [[[["star.wav",-20]],[],[]],3,0] and muted == [[[],[],[]],3,0]
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
