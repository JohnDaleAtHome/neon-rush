extends SceneTree
func _init(): call_deferred("run")
func crest_run(g, speed0: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = speed0
 g.input_action(0)
 var crest_clips: Array = []
 var crest_frame := -1
 var prev: Array = g.audio_players.duplicate()
 for f in range(1, 20):
  g._process(0.025)
  var now: Array = g.audio_players.duplicate()
  if g.velocity <= 0.0 and crest_frame < 0:
   crest_frame = f
   for p in now:
    if not prev.has(p): crest_clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
  prev = now
 return [crest_frame,crest_clips,roundi(g.speed*100),roundi(g.height*100)]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var ramp := crest_run(g,19.88)
 var plain := crest_run(g,19.0)
 print("RAMP AND JUMP CREST: ramp=",ramp," plain=",plain)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if ramp == [14,[["whoosh.wav",-14]],2005,119] and plain == [14,[["star.wav",-30]],1917,119] else 1)
