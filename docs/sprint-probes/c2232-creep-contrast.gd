extends SceneTree
# C2232 probe: the same frame with the Shadow far away and with the TOO CLOSE
# red creep at full strength, so the action word's contrast can be compared.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="story"; g.level=4; g.pieces=g.PIECES.slice(0,5)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.lane = 0
 var hz=g.box(Vector3(1.4,0.8,1.2),Vector3(g.LANES[0],0.4,-9.0),Color.WHITE)
 g.decorate_hazard(hz,"low"); g.add_cue(hz,"low"); hz.set_meta("kind","low"); hz.set_meta("lane",0)
 g.entities.append(hz)
 g.running = true
 g.shadow_gap = 30.0
 for i in range(30):
  hz.position.z = -9.0
  g._process(1.0/60.0)
 await process_frame
 g.refresh_hazard_cues()
 await process_frame
 root.get_viewport().get_texture().get_image().save_png("%s-far.png" % args[0])
 print("FAR creep=%.2f" % (g.shadow_creep.modulate.a if g.shadow_creep else -1.0))
 for i in range(240):
  g.shadow_gap = 2.9
  hz.position.z = -9.0
  g._process(1.0/60.0)
 g.refresh_hazard_cues()
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png("%s-close.png" % args[0])
 print("CLOSE creep=%.2f gap=%.1f" % [g.shadow_creep.modulate.a if g.shadow_creep else -1.0, g.shadow_gap])
 quit(0)
