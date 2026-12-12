extends SceneTree
func _init(): call_deferred("run")
func run():
 for lv in [0, 2, 5]:
  var g = load("res://scenes/main.tscn").instantiate()
  root.add_child(g)
  for i in range(8): await process_frame
  g.set_process(false)
  g.options.sound = false
  g.mode = "story"
  g.level = lv
  for i in range(lv): g.pieces.append(g.PIECES[i])
  g.start_level()
  g.stop_audio()
  g.elapsed = 13.0
  g.toggle_pause()
  await process_frame
  print("L%d=" % lv, g.message.text.replace("\n", " | "))
  g.queue_free()
  await process_frame
 quit(0)
