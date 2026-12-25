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
 g.finish_run("A tall block caught you.\nShadow closed in behind Mochi.\nA shield blocks a hit, not Shadow.\nCollect treats to make breathing room.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 var sc: ScrollContainer = g.summary_scroll
 var pitch: float = g.summary_line_height()
 var page_lines: float = maxf(1.0, floorf(sc.size.y * 0.85 / pitch))
 var bar := sc.get_v_scroll_bar()
 print("pitch=",pitch," page step=",page_lines*pitch," maximum offset=",bar.max_value-bar.page)
 assert(bar.max_value-bar.page > pitch*page_lines+14)
 # An off-grid offset is normal after releasing a touch drag.
 sc.scroll_vertical = 14
 await process_frame
 g.action.grab_focus()
 key(KEY_PAGEDOWN)
 for i in range(3): await process_frame
 var down_offset := sc.scroll_vertical
 print("PageDown: 14 -> ",down_offset)
 var tag := OS.get_cmdline_user_args()[0]
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/downloads/c1982-page-%s.png" % tag)
 sc.scroll_vertical = int(pitch*page_lines) + 14
 await process_frame
 key(KEY_PAGEUP)
 for i in range(3): await process_frame
 var up_offset := sc.scroll_vertical
 print("PageUp: ",int(pitch*page_lines)+14," -> ",up_offset)
 assert(down_offset == int(pitch*page_lines)+(14 if tag == "before" else 0))
 assert(up_offset == (14 if tag == "before" else int(pitch)))
 assert(g.action.has_focus())
 quit()
func key(k: Key) -> void:
 for pressed in [true, false]:
  var event := InputEventKey.new()
  event.keycode = k
  event.physical_keycode = k
  event.pressed = pressed
  root.push_input(event)
