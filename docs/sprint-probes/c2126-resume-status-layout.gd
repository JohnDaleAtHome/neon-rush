extends SceneTree
func _init(): call_deferred("run")
func strip_bottom(g) -> float:
 var label: Label = g.status_label
 return label.position.y + label.get_theme_default_font().get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT, label.size.x, label.get_theme_default_font_size()).y
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 for i in range(30): g._process(1.0 / 60.0)
 var before_distance: float = g.distance
 var captain: String = g.message.text
 assert(g.status_label.text == "GO!" and captain.contains("Shadow closes"))
 assert(g.message.position.y >= strip_bottom(g) + 5.0)
 var previous_y: float = g.message.position.y
 g.toggle_pause()
 assert(g.paused and not g.status_back.visible)
 g.toggle_pause()
 assert(not g.paused and g.distance == before_distance and g.message.text == captain)
 var gap: float = g.message.position.y - strip_bottom(g)
 print("First resumed frame: strip bottom=",strip_bottom(g)," banner top=",g.message.position.y," gap=",gap," status backing=",g.status_back.visible," banner backing=",g.story_back.visible)
 assert(g.status_back.visible == after and g.story_back.visible == after)
 if after: assert(gap >= 5.0 and g.message.position.y == previous_y)
 elif args[1] == "landscape" or args[1] == "compact": assert(gap < 0.0)
 assert(g.progress_label.position.y >= g.message.position.y + g.banner_text_height() + 9.0)
 for i in range(5): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2126-resume-status-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
