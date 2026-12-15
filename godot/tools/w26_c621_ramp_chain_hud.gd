extends SceneTree
func _init(): call_deferred("run")
func frame(g, treat: bool, ramp: int) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.run_best_at_start = 0
 g.best_tape_dist = 0
 g.distance = 470.0
 g.dist_mark = 4
 g.dist_goal_announced = true
 g.speed = float(ramp) - 0.001 if ramp > 0 else 19.5
 g.speed_mark = 20 if ramp == 26 else 0
 if treat:
  g.chain = 1
  g.chain_time = 5.0
  g.magnet_time = 0.0
  var item = g.box(Vector3.ONE, Vector3(0,0.5,-0.1), Color.WHITE)
  item.set_meta("kind", "orb")
  g.entities.append(item)
 g._process(0.025)
 var clips: Array = []
 for p in g.audio_players: clips.append([p.stream.resource_path.get_file(),roundi(p.volume_db)])
 return [clips,roundi(g.speed*100),g.chain,g.chain_time,g.status_label.text]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = false
 g.options.reduced_motion = true
 var solo := frame(g,false,20)
 var early := frame(g,true,20)
 var middle := frame(g,true,26)
 var start := frame(g,true,0)
 print("MUTED RAMP AND CHAIN HUD: solo=",solo," early=",early," middle=",middle," start=",start)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if solo == [[],2001,0,0.0,"FASTER!"] and early == [[],2001,2,4,"CHAIN 2 / 3 - 4.0s"] and middle == [[],2601,2,4,"CHAIN 2 / 3 - 4.0s"] and start == [[],1951,2,4,"CHAIN 2 / 3 - 4.0s"] else 1)
