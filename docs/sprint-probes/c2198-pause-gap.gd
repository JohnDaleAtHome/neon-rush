extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 30, "seconds": 70, "runs": 4, "closest": 4.4}
 g.mode = "chase"
 g.start_level()
 g.set_process(false)
 g.score = 2600.0
 g.distance = 512.0
 g.collected = 18
 g.elapsed = 61.0
 g.hearts = 2
 g.shadow_gap = 8.2
 g.closest_shadow_gap = 6.1
 g.guard = 1.2
 g.magnet_time = 1.5
 g.toggle_pause()
 for i in range(10): await process_frame
 var font: Font = g.message.get_theme_default_font()
 var fs: int = g.message.get_theme_font_size("font_size")
 var lines: int = g.message.get_line_count()
 var lh: float = font.get_height(fs)
 var spacing: float = g.message.get_theme_constant("line_spacing")
 var text_h: float = lh * lines + spacing * maxi(0, lines - 1)
 print("LINES ", lines, " msg_y ", g.message.position.y, " text_h ", text_h, " text_bottom ", g.message.position.y + text_h)
 print("PANEL ", g.panel.get_global_rect(), " ACTION ", g.action.get_global_rect(), " VIEW ", root.get_visible_rect().size)
 print("GAP ", g.action.get_global_rect().position.y - (g.message.position.y + text_h))
 print("STORY_BACK ", g.story_back.get_global_rect())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2198-pause-%s.png" % args[0]) == OK)
 quit()
