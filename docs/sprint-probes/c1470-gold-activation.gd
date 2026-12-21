extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(3): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.gold = false
 g.gold_unlocked = false
 g.mode = "normal"
 for sample in [[249.0,10,false], [250.0,9,false], [250.0,10,true]]:
  g.start_level()
  g.distance = sample[0]
  g.collected = sample[1]
  g._process(0.01)
  print("GOLD ", sample[0], "m treats=", sample[1], " unlocked=", g.gold_unlocked, " active=", g.options.gold, " running=", g.running)
  assert(g.gold_unlocked == sample[2] and g.options.gold == sample[2] and g.running)
  if sample[2]: assert(g.message.text.begins_with("GOLD ACCENTS UNLOCKED"))
 quit()
