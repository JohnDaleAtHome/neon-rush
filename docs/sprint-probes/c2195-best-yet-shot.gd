extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.mode = "normal"
 g.stats.erase("normal")
 g.start_level()
 g.spawn_time = 999
 g.distance = 212.0
 g.score = 980
 for i in range(3):
  var hz: Node3D = g.box(Vector3.ONE, Vector3(1.4, 0, 0), Color.WHITE)
  hz.set_meta("kind", "tall")
  g.entities.append(hz)
  g._process(0.08)
 for i in range(2): await process_frame
 var strip_font: Font = g.status_label.get_theme_default_font()
 var strip_fs: int = g.status_label.get_theme_default_font_size()
 var strip_h: float = strip_font.get_multiline_string_size(g.status_label.text, HORIZONTAL_ALIGNMENT_LEFT, g.status_label.size.x, strip_fs).y
 print("STATUS ", g.status_label.text, " lines_h ", strip_h, " label ", g.status_label.get_global_rect())
 print("BANNER_Y ", g.message.position.y)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2195-bestyet-%s.png" % args[0]) == OK)
 quit()
