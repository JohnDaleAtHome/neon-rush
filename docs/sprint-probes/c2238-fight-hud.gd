extends SceneTree
# C2238 probe: the Palace fight HUD cell - a constant "Bridge 5 / 5" before,
# the opening's hit count now - printed at 0, 1 and 2 hits landed.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for i in range(20): g._process(1.0/60.0)
 for hits in [0, 1, 2]:
  g.boss_hits = hits
  g.boss_hp = 3 - hits
  g.update_hud()
  await process_frame
  print("FIGHTHUD hits=%d hud=%s" % [hits, g.hud.text.replace("\n"," | ")])
  if args.size() > 0:
   for i in range(4): await process_frame
   root.get_viewport().get_texture().get_image().save_png("%s-hits%d.png" % [args[0], hits])
 for lvl in [0, 4]:
  g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl+1)
  g.start_level(); g.options.sound=false; g.stop_audio(); g.spawn_time=9999.0
  for i in range(20): g._process(1.0/60.0)
  g.update_hud()
  print("FIGHTHUD level=%d hud=%s" % [lvl, g.hud.text.replace("\n"," | ")])
 quit(0)
