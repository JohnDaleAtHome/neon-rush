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
 g.stats["normal"] = {"distance": 0, "best": 0}
 g.stats["easy"] = {"distance": 23, "best": 10}
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 g._process(0.05)
 assert(g.best_tape == null and g.best_tape_dist <= 0)
 g.stats["normal"]["distance"] = 12
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 g.distance = 4.0
 g._process(0.01)
 assert(g.best_tape != null and g.best_tape_dist == 12 and g.best_tape.get_child_count() == 24)
 g.distance = 11.95
 g._process(0.01)
 assert(g.running and g.best_tape == null and g.pickup_feedback == "BEST DISTANCE!")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("It only appears after you’ve saved a distance in that mode." in body.text) == (args[1] == "after"))
 var font := body.get_theme_font("font")
 var fs := body.get_theme_font_size("font_size")
 var lines := 0
 for line: String in body.text.split("\n"):
  if line.begins_with("Gold checkered tape"): break
  lines += roundi(font.get_multiline_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, body.size.x, fs, -1, TextServer.BREAK_MANDATORY | TextServer.BREAK_WORD_BOUND | TextServer.BREAK_ADAPTIVE).y / font.get_height(fs))
 sc.scroll_vertical = maxi(0, int(body.position.y + (lines - 4) * (font.get_height(fs) + 3)))
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED no Classic tape without a saved Classic distance, even with a Chill record; crossing the saved Classic tape triggers BEST DISTANCE!")
 quit()
