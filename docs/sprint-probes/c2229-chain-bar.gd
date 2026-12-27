extends SceneTree
# C2229 probe: where the progress fill sits relative to the status label it
# belongs to, at every screen shape the game supports.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="story"; g.level=4; g.pieces=g.PIECES.slice(0,5)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for i in range(60): g._process(1.0/60.0)
 await process_frame
 for size in [Vector2i(320,568), Vector2i(390,844), Vector2i(667,375), Vector2i(844,390), Vector2i(1082,500)]:
  root.size = size
  for i in range(6): await process_frame
  g.adapt_layout()
  g._process(1.0/60.0)
  for i in range(3): await process_frame
  var lbl: Rect2 = g.status_label.get_global_rect()
  var bar: Rect2 = g.chain_bar.get_global_rect()
  print("BAR %dx%d label=[%.0f..%.0f] centre=%.1f  fill=[%.0f..%.0f] centre=%.1f  offset=%.1f" % [size.x,size.y,lbl.position.x,lbl.end.x,lbl.get_center().x,bar.position.x,bar.end.x,bar.get_center().x,bar.get_center().x-lbl.get_center().x])
 quit(0)
