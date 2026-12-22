extends SceneTree
func _init(): call_deferred("run")
func frame(g, gap: float) -> Array:
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.shadow_gap = gap
 var item = g.box(Vector3.ONE,Vector3(0,0.8,-0.1),Color.WHITE)
 item.set_meta("kind","orb")
 g.entities.append(item)
 g._process(0.025)
 var first: String = g.status_label.text
 g._process(0.025)
 return [first,g.status_label.text,g.shadow_gap < 6.0,g.hud.text.contains("TOO CLOSE!"),g.collected]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "chase"
 g.options.reduced_motion = true
 g.options.sound = false
 var brief := frame(g,4.64)
 var holds := frame(g,5.0)
 print("SHADOW RELIEF HUD: brief=",brief," holds=",holds)
 var ok: bool = brief[0] == "TREAT REPELLED SHADOW · GAP SAFE" and brief[1] != "TREAT REPELLED SHADOW · GAP SAFE" and brief.slice(2) == [true,true,1] and holds == ["TREAT REPELLED SHADOW · GAP SAFE","TREAT REPELLED SHADOW · GAP SAFE",false,false,1]
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
