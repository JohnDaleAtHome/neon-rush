extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 root.size = Vector2i(844,390)
 for i in range(4): await process_frame
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 7.2; g.closest_shadow_gap = 6.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 2
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 var scroll: ScrollContainer = g.summary_scroll
 assert(scroll.visible and g.mode_select.visible)
 var previous: int = g.mode_select.selected
 var wheel := InputEventMouseButton.new()
 wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
 wheel.pressed = true
 var action_box: Rect2 = g.action.get_global_rect()
 var picker_box: Rect2 = g.mode_select.get_global_rect()
 assert(picker_box.position.y > action_box.end.y)
 var gap := Vector2(action_box.get_center().x, (action_box.end.y+picker_box.position.y)*0.5)
 wheel.position = root.get_final_transform() * gap
 print("wheel gap=",gap," panel=",g.panel.get_global_rect()," mouse filter=",g.panel.mouse_filter)
 g.panel.gui_input.connect(func(e): print("panel input: ",e.as_text()))
 root.push_input(wheel)
 for i in range(3): await process_frame
 var tag := OS.get_cmdline_user_args()[0]
 print("Wheel between Retry and picker: scroll ",scroll.scroll_vertical," mode selection ",previous," -> ",g.mode_select.selected," menu open: ",g.mode_select.get_popup().visible)
 assert(g.mode_select.selected == previous and not g.mode_select.get_popup().visible)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/downloads/c1983-card-gap-wheel-%s.png" % tag)
 assert(scroll.scroll_vertical == (0 if tag == "before" else int(g.summary_line_height())))
 quit()
