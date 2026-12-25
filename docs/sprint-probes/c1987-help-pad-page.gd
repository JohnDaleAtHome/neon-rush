extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 root.size = Vector2i(844, 390)
 for i in range(4): await process_frame
 g.open_settings()
 var list: VBoxContainer = load("res://scripts/visuals/how_to_play.gd").open(g)
 var scroll := list.get_parent() as ScrollContainer
 for i in range(4): await process_frame
 var active := root.gui_get_focus_owner()
 assert(scroll.scroll_vertical == 0 and active.text == "BACK TO SETTINGS")
 await pad(JOY_BUTTON_RIGHT_SHOULDER)
 var tag := OS.get_cmdline_user_args()[0]
 var down := scroll.scroll_vertical
 print("Right shoulder 0 -> ",down," focus stayed ",active == root.gui_get_focus_owner())
 assert(down == (int(scroll.size.y * 0.85) if tag == "after" else 0))
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/downloads/c1987-help-pad-%s.png" % tag)
 await pad(JOY_BUTTON_LEFT_SHOULDER)
 assert(scroll.scroll_vertical == 0 and active == root.gui_get_focus_owner())
 print("Left shoulder ",down," -> 0")
 quit()
func pad(button: JoyButton) -> void:
 for pressed in [true,false]:
  var e := InputEventJoypadButton.new()
  e.button_index = button
  e.pressed = pressed
  e.pressure = 1.0 if pressed else 0.0
  Input.parse_input_event(e)
  Input.flush_buffered_events()
  await process_frame
