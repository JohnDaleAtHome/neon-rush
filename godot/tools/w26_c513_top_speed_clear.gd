extends SceneTree
func _init(): call_deferred("run")
func frame(g, ring: bool, milestone: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.dist_mark = 2
 g.speed = 31.999 if milestone else 31.5
 g.speed_mark = 26
 g.height = 0.85
 if ring:
  var item = g.box(Vector3.ONE, Vector3(0,0,-1.0), Color.WHITE)
  item.set_meta("kind", "ring")
  g.entities.append(item)
 g._process(0.01)
 var pitches: Array = []
 for p in g.audio_players: pitches.append([roundi(100*p.pitch_scale),roundi(p.volume_db)])
 return [pitches,roundi(g.speed*100),g.jump_bonus]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var progress := frame(g,false,true)
 var hit := frame(g,true,true)
 var clear := frame(g,true,false)
 print("TOP SPEED AND CLEAR: progress=", progress, " hit=", hit, " clear=", clear)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if progress == [[[128,-8]],3200,0] and hit == [[[128,-8],[142,-17]],3200,20] and clear == [[[142,-8]],3150,20] else 1)
