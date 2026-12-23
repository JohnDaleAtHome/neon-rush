extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.light = true
 g.mode = "story"
 g.start_level()
 g.set_process(false)
 var on: bool = args[1] == "on"
 g.options.banners = on
 g.apply_options()
 g.open_settings()
 var scroll: ScrollContainer = g.overlay_root.get_child(-1).get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var toggle: CheckButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Run-start hints": toggle = child
 assert(toggle != null and toggle.button_pressed == on)
 var hint: Label = list.get_child(toggle.get_index() + 1)
 scroll.scroll_vertical = int(toggle.position.y) - 40
 for i in range(8): await process_frame
 assert(hint.text.begins_with("Off: the next") == (args[2] == "after"), hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()))
 print("STATUS ", hint.text.replace("\n", " | "), " height=", hint.size.y)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 var story_text: String = g.story_line
 var story_time: float = g.story_line_time
 for state in [false, true]:
  var current_timer: float = g.banner_time
  toggle.button_pressed = state
  assert(g.options.banners == state and is_equal_approx(current_timer, g.banner_time))
  g.start_level()
  assert(is_equal_approx(g.banner_time, 7.0 if state else 0.1))
  assert(g.story_line == story_text and is_equal_approx(g.story_line_time, story_time))
  print("VERIFIED banners=", state, " opening timer=", g.banner_time, " story timer=", g.story_line_time)
 quit()
