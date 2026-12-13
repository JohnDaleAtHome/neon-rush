extends SceneTree
func _init(): call_deferred("run")
func shoot(g, open: bool) -> Array:
 g.stop_audio()
 g.fire_time = 0.0
 g.last_open = open
 g.input_action(3)
 var p = g.audio_players.back()
 var shots: int = g.entities.filter(func(n): return n.get_meta("kind", "") == "shot").size()
 return [roundi(p.pitch_scale*100),roundi(p.volume_db),shots,roundi(g.fire_time*100)]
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
 var closed := shoot(g,false)
 var open := shoot(g,true)
 print("SHOT MIX: closed=",closed," open=",open)
 g.stop_audio()
 g.queue_free()
 await process_frame
 quit(0 if closed == [145,-15,1,30] and open == [145,-8,2,30] else 1)
