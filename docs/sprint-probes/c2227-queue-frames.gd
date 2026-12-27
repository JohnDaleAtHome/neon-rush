extends SceneTree
# C2227 probe: two hazards queued in the same lane four metres apart - the
# spacing where the C2226 rule stopped hiding the queued word but the two
# words still overprinted. Renders both phone orientations.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var prefix=args[0]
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
 for spec in [["low",-6.0],["beam",-10.0]]:
  var h=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,spec[1]),Color.WHITE)
  g.decorate_hazard(h,spec[0]); g.add_cue(h,spec[0])
  h.set_meta("kind",spec[0]); h.set_meta("lane",0)
  g.entities.append(h)
 for size in [Vector2i(320,568), Vector2i(844,390)]:
  root.size = size
  for i in range(6): await process_frame
  g.refresh_hazard_cues()
  await process_frame
  await process_frame
  root.get_viewport().get_texture().get_image().save_png("%s-%dx%d.png" % [prefix, size.x, size.y])
  var seen: Array = []
  for h in g.entities:
   if h.has_meta("action_cue"):
    var c=h.get_meta("action_cue")
    seen.append("%s@z%.1f:%s" % [c.text, h.position.z, "shown" if c.visible else "hidden"])
  print("FRAME %dx%d %s" % [size.x, size.y, ", ".join(seen)])
 quit(0)
