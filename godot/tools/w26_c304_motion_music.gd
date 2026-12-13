extends SceneTree
func _init(): call_deferred("run")
func ramp(g, reduced: bool, light: bool) -> Array[int]:
 g.options.motion = reduced
 g.options.light = light
 g.start_level()
 var out: Array[int] = [roundi(g.music_player.volume_db * 100)]
 g.update_feel(0.12)
 out.append(roundi(g.music_player.volume_db * 100))
 g.update_feel(0.25)
 out.append(roundi(g.music_player.volume_db * 100))
 g.stop_audio()
 return out
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "normal"
 g.options.sound = true
 var full := ramp(g,false,false)
 var reduced := ramp(g,true,false)
 var light := ramp(g,false,true)
 print("MUSIC RAMP full=",full," reduced=",reduced," light=",light)
 g.queue_free()
 await process_frame
 quit(0 if full == [-2176,-1888,-1600] and reduced == full and light == full else 1)
