extends SceneTree
# C2399fk: the five story clear cards were rendered at 390x844 (c2399ct). The
# smallest phone width is where their longest advice line would wrap furthest,
# so render all five at 320x568 and check nothing leaves the screen.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func report(tag: String):
 var screen := root.get_visible_rect().size
 var msg: Rect2 = g.message.get_global_rect()
 var panel: Rect2 = g.panel.get_global_rect()
 var lowest := 0.0
 for b in g.panel.get_children():
  if b is Control and b.visible: lowest = maxf(lowest, (b as Control).get_global_rect().end.y)
 print("-- ", tag, " canvas=", screen)
 print("   msg=", msg, " lines=", g.message.get_line_count(), " inside=", msg.end.y <= screen.y)
 print("   panel=", panel, " lowest button bottom=", lowest, " inside=", lowest <= screen.y)
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 for level in range(0, 5):
  g.mode = "story"; g.level = level; g.pieces = g.PIECES.duplicate()
  g.start_level(); g.stop_audio()
  for i in range(40): g._process(1.0/60.0); await process_frame
  if level == 0: g.dew = g.MEADOW_DEW_GOAL
  else: g.elapsed = g.STORY_DURATIONS[level]
  for i in range(40): g._process(1.0/60.0); await process_frame
  g.panel.modulate.a = 1.0
  await process_frame
  report("chapter %d clear" % (level + 1))
  print("   action=", g.action.text)
  await shot("z31-chapter%d-clear-320" % (level + 1))
  g.pending_advance = false
  g.return_menu()
  for i in range(8): await process_frame
 print("done")
 quit()
