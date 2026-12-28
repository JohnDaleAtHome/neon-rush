extends SceneTree
# C2399ct: renders the clear card for Story chapters 1-5 (chapter 6 is the
# Guardian fight, covered by c2399by-guardian-win.gd). Chapters 2-5 end on a
# timer, chapter 1 on dew, so the probe sets the field the game reads and lets
# the real clear path build the card.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots/" + name + ".png")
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
  print("== level ", level, " pending=", g.pending_advance, " action=", g.action.text)
  print("   msg: ", g.message.text.replace("\n", " | "))
  print("   status: ", g.status_label.text, " | progress: ", g.progress_label.text)
  await shot("chapter-" + str(level))
  # leave the card and reset for the next chapter
  g.pending_advance = false
  g.return_menu()
  for i in range(8): await process_frame
 print("done")
 quit()
