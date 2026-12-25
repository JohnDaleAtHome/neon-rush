extends SceneTree

func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.open_settings()
 for i in range(8): await process_frame
 var scroll: ScrollContainer = g.popup_stack.back().get_child(0)
 var toggle: Control = scroll.find_child("SettingsVolume", true, false)
 scroll.ensure_control_visible(toggle)
 toggle.grab_focus()
 for i in range(10): await process_frame
 var ring: StyleBoxFlat = toggle.get_theme_stylebox("focus")
 print("FOCUS: focused=", toggle.has_focus(), " rect=", toggle.get_global_rect(), " top_px=", ring.border_width_top)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2059-focus-%s.png" % OS.get_cmdline_user_args()[0]) == OK)
 quit()
