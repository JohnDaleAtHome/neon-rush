extends SceneTree
# C2237 probe: which touch pads each level actually shows, against the hazard
# kinds that level can spawn. Arches only come from story levels 2-4, the
# frost crossing and chase, so SLIDE belongs only there.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false; g.options.buttons=true
 for spec in [["story",0],["story",1],["story",2],["story",4],["story",5],["chase",0],["mission",0]]:
  g.mode=spec[0]
  if spec[0]=="story": g.level=spec[1]; g.pieces=g.PIECES.slice(0,spec[1]+1)
  g.start_level(); g.options.sound=false; g.stop_audio(); g.spawn_time=9999.0
  if spec[0]=="mission": g.mission_phase = 0
  for i in range(30): g._process(1.0/60.0)
  await process_frame
  for i in range(6): await process_frame
  var names := ["LEFT","JUMP","SLIDE","RIGHT","FIRE"]
  var shown: Array = []
  var widths: Array = []
  for i in range(5):
   var b: Button = g.controls.get_child(i)
   if b.visible:
    shown.append(names[i])
    widths.append("%.0f" % b.size.x)
  print("PADS %s-%s phase=%d shown=%s widths=%s" % [spec[0], str(spec[1]), g.mission_phase if spec[0]=="mission" else -1, ", ".join(shown), ", ".join(widths)])
  if args.size() > 0 and (spec[0]=="story" and spec[1] in [0,2]):
   root.get_viewport().get_texture().get_image().save_png("%s-%s%d.png" % [args[0], spec[0], spec[1]])
 quit(0)
