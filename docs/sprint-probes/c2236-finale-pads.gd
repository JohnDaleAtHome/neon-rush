extends SceneTree
# C2236 probe: the touch pad row during the starlight bonus - which pads are
# shown and how wide the two lane pads are once the inert ones step aside.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false; g.options.buttons=true
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for i in range(30): g._process(1.0/60.0)
 g.begin_finale()
 for i in range(90): g._process(1.0/60.0)
 for size in [Vector2i(320,568), Vector2i(390,844)]:
  root.size=size
  for i in range(8): await process_frame
  g._process(1.0/60.0)
  await process_frame
  var names := ["LEFT","JUMP","SLIDE","RIGHT","FIRE"]
  var shown: Array = []
  var widths: Array = []
  for i in range(5):
   var b: Button = g.controls.get_child(i)
   if b.visible:
    shown.append(names[i]); widths.append("%s=%.0f" % [names[i], b.size.x])
  print("PADS %dx%d shown=%s widths=%s" % [size.x, size.y, ", ".join(shown), ", ".join(widths)])
  if args.size() > 0:
   root.get_viewport().get_texture().get_image().save_png("%s-%dx%d.png" % [args[0], size.x, size.y])
 quit(0)
