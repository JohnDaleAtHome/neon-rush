extends SceneTree
func _init(): call_deferred("run")
func count_bells(g) -> int:
 var total := 0
 for p in g.audio_players:
  if p.stream.resource_path.ends_with("/bell.wav"): total += 1
 return total
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "mission"
 g.options.sound = true
 g.start_level()
 g.spawn_time = 999
 g.mission_cores = 6
 g._process(0.01)
 var frost: int = count_bells(g)
 g.mission_time = 18.0
 g._process(0.01)
 var entry: int = count_bells(g)
 g._process(0.01)
 var next: int = count_bells(g)
 var ready: bool = g.mission_phase == 2 and is_instance_valid(g.boss) and g.boss_hp == 4
 print("GUARDIAN ARRIVAL bells frost/entry/next=", [frost,entry,next], " ready=", ready)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if [frost,entry,next] == [0,1,1] and ready else 1)
