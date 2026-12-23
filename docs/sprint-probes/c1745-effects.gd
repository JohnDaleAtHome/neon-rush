extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = false
 g.apply_options()
 g.open_settings()
 var scroll: ScrollContainer = g.overlay_root.get_child(-1).get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var effect: CheckButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Fewer visual effects": effect = child
 assert(effect != null)
 effect.button_pressed = args[1] == "on"
 scroll.scroll_vertical = int(effect.position.y) - 64
 for i in range(8): await process_frame
 var next = list.get_child(effect.get_index() + 1)
 var after = args[2] == "after"
 assert((next is Label) == after)
 if after: assert(scroll.get_global_rect().encloses(next.get_global_rect()))
 var motion: OptionButton = list.get_child(effect.get_index() + (2 if after else 1))
 var hint: Label = list.get_child(motion.get_index() + 1)
 print("STATUS effect=", effect.button_pressed, " motion group top=", effect.position.y, " bottom=", hint.position.y + hint.size.y)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.set_process(false)
 for light in [false, true]:
  effect.button_pressed = light
  assert(g.feel_allowed() != light and not g.reduced_motion())
  g.mode = "normal"
  g.start_level()
  g.shake = 0.2
  g.update_feel(0.016)
  assert(is_zero_approx(g.shake) == light)
  g.score = 120
  g.finish_run("Fixture")
  assert((g.beat_countup_target == 120) != light)
  print("VERIFIED light=", light, " shake=", g.shake, " score count-up target=", g.beat_countup_target)
 quit()
