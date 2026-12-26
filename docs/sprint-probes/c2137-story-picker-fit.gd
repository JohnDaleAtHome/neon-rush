extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion_system=false; g.options.motion=true; g.options.stars=false
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.mode = "story"
 g.mode_select.select(0)
 g.refresh_mode_bests()
 g.return_menu()
 for i in range(4): await process_frame
 var picker: OptionButton = g.mode_select
 var full := "STORY - Lv 6/6 Guanghan Palace · 5/5 pieces"
 var compact := "STORY · Lv 6/6 · 5/5 pieces"
 var after := args[0] == "after"
 assert(picker.get_item_text(0) == full)
 print("Story picker: width=", picker.size.x, " closed=", picker.text, " full=", picker.get_item_text(0))
 assert(picker.text == (compact if after else full))
 assert(is_equal_approx(g.panel.modulate.a, 1.0))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2137-story-picker-%s-%s-closed.png" % [args[0],args[1]]) == OK)
 picker.show_popup()
 for i in range(4): await process_frame
 assert(picker.get_popup().visible and picker.get_popup().get_item_text(0) == full)
 assert(is_equal_approx(g.panel.modulate.a, 1.0))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2137-story-picker-%s-%s-expanded.png" % [args[0],args[1]]) == OK)
 picker.get_popup().hide()
 var launch: int = g.mode_names.find("chase")
 picker.select(launch)
 picker.item_selected.emit(launch)
 for i in range(3): await process_frame
 assert(picker.text == picker.get_item_text(launch))
 picker.select(0)
 picker.item_selected.emit(0)
 for i in range(3): await process_frame
 assert(picker.text == (compact if after else full))
 quit()
