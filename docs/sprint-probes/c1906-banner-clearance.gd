extends SceneTree
func _init(): call_deferred("run")
func measure(g, tag):
 var f = g.message.get_theme_default_font()
 var fs = g.message.get_theme_font_size("font_size")
 var calc = f.get_multiline_string_size(g.message.text, HORIZONTAL_ALIGNMENT_LEFT, g.message.size.x, fs).y
 var my = g.message.position.y
 var ph = g.progress_label.position.y
 print(tag, " msg_y=", snappedf(my,0.1), " calc_h=", snappedf(calc,0.1), " size_h=", snappedf(g.message.size.y,0.1),
  " msg_bottom=", snappedf(my + calc,0.1), " prog_y=", snappedf(ph,0.1),
  " clearance=", snappedf(ph - (my + calc),0.1), " lines=", g.message.text.count("\n")+1,
  " text=", g.message.text.replace("\n"," / "), " prog=", g.progress_label.text)
func shot(g, path):
 var img = g.get_viewport().get_texture().get_image()
 print("save ", path, " -> ", img.save_png(path))
func boot(g):
 for i in range(6): await process_frame
 g.options.sound = false; g.options.motion = false; g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
func run():
 var args = OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await boot(g)
 g.stats["mission"] = {"best": 900, "distance": 0, "treats": 0, "seconds": 0, "runs": 3, "completions": 0}
 g.mode = "mission"; g.start_level()
 for i in range(20): await process_frame
 measure(g, "MISSION")
 print("banner_h=", snappedf(g.banner_text_height(),0.1))
 if args.size() > 0: shot(g, args[0])
 quit()
