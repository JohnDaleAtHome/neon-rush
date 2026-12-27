extends SceneTree
# C2239 probe: the story HUD's second cell - a constant piece tally before,
# the timed chapters' seconds left now - read at two points in a chapter.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="story"; g.level=3; g.pieces=g.PIECES.slice(0,4)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for at in [0.5, 12.0, 22.0]:
  g.elapsed = at
  g.update_hud()
  await process_frame
  print("CELL level=3 elapsed=%.1f hud=%s" % [at, g.hud.text.replace("\n"," | ")])
  if args.size() > 0 and at == 12.0:
   for i in range(4): await process_frame
   root.get_viewport().get_texture().get_image().save_png("%s-level3.png" % args[0])
 for lvl in [0, 5]:
  g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl+1)
  g.start_level(); g.options.sound=false; g.stop_audio(); g.spawn_time=9999.0
  for i in range(20): g._process(1.0/60.0)
  g.update_hud()
  await process_frame
  print("CELL level=%d hud=%s" % [lvl, g.hud.text.replace("\n"," | ")])
  if args.size() > 0 and lvl == 3:
   pass
 quit(0)
