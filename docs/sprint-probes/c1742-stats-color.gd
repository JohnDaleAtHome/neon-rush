extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.light = true
 g.options.contrast = false
 g.apply_options()
 g.open_settings()
 var scroll: ScrollContainer = g.overlay_root.get_child(-1).get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var contrast: CheckButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Yellow run stats text": contrast = child
 assert(contrast != null)
 var hint: Label = list.get_child(contrast.get_index() + 1)
 var preview: Label = list.get_node("RunStatsPreview")
 assert(preview.get_theme_color("font_color") == Color.WHITE)
 var hazard: Color = g.hazard_color("low")
 var menu_text: Color = hint.get_theme_color("font_color")
 contrast.button_pressed = true
 assert(preview.get_theme_color("font_color") == Color("ffffb0"))
 assert(g.hud.get_theme_color("font_color") == Color("ffffb0"))
 assert(g.hazard_color("low") == hazard and hint.get_theme_color("font_color") == menu_text)
 contrast.button_pressed = args[1] == "on"
 scroll.scroll_vertical = maxi(0, int(contrast.position.y) - 25)
 for i in range(8): await process_frame
 assert(("Off: white" in hint.text) == (args[2] == "after"), hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()))
 assert(scroll.get_global_rect().encloses(preview.get_global_rect()))
 print("STATUS ", hint.text.replace("\n", " | "), " height=", hint.size.y, " preview=", preview.get_theme_color("font_color"))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
