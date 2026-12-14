extends SceneTree
func _init(): call_deferred("run")
func frame(g, ring: bool, timer_due: bool) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.dist_mark = 2
 g.speed = 31.5
 g.shield_time = 0.005 if timer_due else 10.0
 g.speed_mark = 26
 g.height = 0.85
 if ring:
  var item = g.box(Vector3.ONE, Vector3(0,0,-1.0), Color.WHITE)
  item.set_meta("kind", "ring")
  g.entities.append(item)
 g._process(0.01)
 var pitches: Array = []
 for p in g.audio_players: pitches.append([roundi(100*p.pitch_scale),roundi(p.volume_db)])
 var shields := 0
 for item in g.entities:
  if item.get_meta("kind") == "shield": shields += 1
 return [pitches,shields,g.jump_bonus]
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
 print("SHIELD AHEAD AND RING CLEAR: progress=", progress, " hit=", hit, " clear=", clear)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if progress == [[[172,-26]],1,0] and hit == [[[142,-8]],1,20] and clear == [[[142,-8]],0,20] else 1)
