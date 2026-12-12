extends SceneTree
func _init(): call_deferred("run")
func run():
 for ph in [0, 1, 2]:
  var g = load("res://scenes/main.tscn").instantiate()
  root.add_child(g)
  for i in range(8): await process_frame
  g.set_process(false)
  g.options.sound = false
  g.mode = "mission"
  g.start_level()
  g.stop_audio()
  g.mission_phase = ph
  if ph == 2: g.boss = g.create_guardian()
  g.hearts = 1
  g.hurt()
  await process_frame
  print("P%d=" % ph, g.message.text.replace("\n", " | "))
  g.queue_free()
  await process_frame
 quit(0)
