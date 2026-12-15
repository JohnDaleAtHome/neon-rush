extends SceneTree
func _init(): call_deferred("run")
func frame(g, ring_window: bool, fire: bool) -> Array:
 g.start_level()
 g.spawn_time = 999.0
 g.story_line_time = 0.0
 g.boss_clock = 9.41 if ring_window else 4.61
 g._process(0.01)
 if fire: g.input_action(3)
 for i in range(16): g._process(1.0/60.0)
 return [g.eclipse_ring_event,g.status_label.text,g.boss_hp,g.last_open,g.progress_label.text,g.message.text]
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.reduced_motion = true
 g.options.sound = false
 var ring := frame(g,true,false)
 var shot := frame(g,false,true)
 var both := frame(g,true,true)
 print("GUARDIAN WARNING AND SHOT HUD: ring=",ring," shot=",shot," both=",both)
 var ok := ring == ["telegraph","ECLIPSE RING INBOUND - READY TO JUMP",3,false,"RING COMING - READY TO JUMP","RING COVERS ALL LANES"] and shot == ["none","",3,false,"SHIELD CLOSED","BOLT AIM: CENTER - MOVE OR JUMP"] and both == ring
 g.queue_free()
 await process_frame
 quit(0 if ok else 1)
