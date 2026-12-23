extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = true
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 g.distance = 249.0
 g.collected = 9
 g.update_hud()
 assert(g.progress_label.text == "GOLD: 1M + 1 TREAT TO GO")
 g.distance = 251.0
 g.update_hud()
 assert(g.progress_label.text == "GOLD: 1 TREAT TO GO")
 g.distance = 249.0
 g.collected = 10
 g.update_hud()
 assert(g.progress_label.text == "GOLD: 1M TO GO")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(11) as Label
 assert(list.get_child(10).text == "MODES AND GOALS")
 assert(("The GOLD tracker shows the distance, treats or both still needed." in body.text) == (args[1] == "after"))
 var font := body.get_theme_font("font")
 var fs := body.get_theme_font_size("font_size")
 var lines := 0
 for line: String in body.text.split("\n"):
  if line.begins_with("GOLD ACCENTS:"): break
  lines += roundi(font.get_multiline_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, body.size.x, fs, -1, TextServer.BREAK_MANDATORY | TextServer.BREAK_WORD_BOUND | TextServer.BREAK_ADAPTIVE).y / font.get_height(fs))
 sc.scroll_vertical = maxi(0, int(body.position.y + (lines - 4) * (font.get_height(fs) + 3)))
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED GOLD TO GO shows both goals, only treats or only distance according to progress")
 quit()
