extends SceneTree
func _init(): call_deferred("run")
func find_controls(n, out):
 if n is OptionButton and n.item_count > 0 and n.get_item_text(0) == "Motion: system preference": out.motion = n
 if n is CheckButton and n.text == "Fewer visual effects": out.light = n
 for child in n.get_children(): find_controls(child, out)
func run():
 for condition in [[1,false,true], [1,true,false], [2,false,false], [2,true,false]]:
  var g = load("res://scenes/main.tscn").instantiate()
  root.add_child(g)
  for i in range(3): await process_frame
  g.set_process(false)
  g.open_settings()
  var controls := {}
  find_controls(g.popup_stack.back(), controls)
  assert(controls.size() == 2)
  controls.motion.select(condition[0])
  controls.motion.item_selected.emit(condition[0])
  controls.light.button_pressed = condition[1]
  assert(g.options.light == condition[1] and g.reduced_motion() == (condition[0] == 2))
  g.popup_stack.back().queue_free()
  await process_frame
  g.mode = "normal"
  g.options.sound = false
  g.start_level()
  g.shake = 0.5
  g.update_feel(0.016)
  g.score = 237
  g.distance = 180
  g.hearts = 1
  g.guard = 0.0
  g.hurt()
  print("MOTION ", condition[0], " light=", condition[1], " shake=", g.shake, " score_target=", g.beat_countup_target, " immediate=", g.message.text.contains("237\u00a0points / 180m"))
  assert((g.shake > 0) == condition[2])
  assert(g.beat_countup_target == (237 if condition[2] else -1))
  assert(g.message.text.contains("237\u00a0points / 180m") == not condition[2])
  g.queue_free()
  await process_frame
 quit()
