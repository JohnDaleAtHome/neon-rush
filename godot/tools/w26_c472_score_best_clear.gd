extends SceneTree
func _init(): call_deferred("run")
func frame(g, ring: bool, milestone: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.run_best_at_start = 100 if milestone else 0
 g.score = 100.0
 g.best_tape_dist = 0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.distance = 499.9 if milestone else 480.0
 g.height = 0.85
 if ring:
  var item = g.box(Vector3.ONE, Vector3(0,0,-1.0), Color.WHITE)
  item.set_meta("kind", "ring")
  g.entities.append(item)
 g._process(0.01)
 var pitches: Array = []
 for p in g.audio_players: pitches.append([roundi(100*p.pitch_scale),roundi(p.volume_db)])
 return [pitches,g.dist_mark,g.new_best_announced,g.jump_bonus]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.sound = true
 var progress := frame(g,false,true)
 var hit := frame(g,true,true)
 var clear := frame(g,true,false)
 print("SCORE BEST AND CLEAR: progress=", progress, " hit=", hit, " clear=", clear)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if progress == [[[100,-8]],5,true,0] and hit == [[[100,-8],[142,-17]],5,true,20] and clear == [[[142,-8]],4,false,20] else 1)
