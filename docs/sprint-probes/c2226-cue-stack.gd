extends SceneTree
# C2226 probe: two hazards queued in the same lane a few tenths of a metre
# apart, so both action words land on nearly the same screen pixels.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var png=args[0]
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound=false
 g.mode="story"; g.level=0; g.pieces=g.PIECES.slice(0,1)
 g.start_level(); g.stop_audio()
 g.spawn_time=9999.0
 for i in range(96): g._process(1.0/60.0)
 await process_frame
 for spec in [["low",-9.0],["beam",-9.6]]:
  var h=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,spec[1]),Color.WHITE)
  g.decorate_hazard(h,spec[0]); g.add_cue(h,spec[0])
  h.set_meta("kind",spec[0]); h.set_meta("lane",0)
  g.entities.append(h)
 g.refresh_hazard_cues()
 await process_frame
 await process_frame
 root.get_viewport().get_texture().get_image().save_png(png)
 for h in g.entities:
  if h.has_meta("action_cue"):
   var c=h.get_meta("action_cue")
   print("CUE %s z=%.2f visible=%s" % [c.text, h.position.z, str(c.visible)])
 quit(0)
