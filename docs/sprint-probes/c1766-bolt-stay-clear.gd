extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.options.buttons = true
 g._process(1.0 / 60)
 assert(g.message.text == "BOLT AIM: CENTER - LEFT/RIGHT OR JUMP")
 g.lane = 2
 for i in range(38): g._process(1.0 / 60)
 assert(g.progress_label.text == "BOLT AIM: CENTER - STAY CLEAR")
 for i in range(52): g._process(1.0 / 60)
 assert(g.message.text == "BOLT IN CENTER - STAY CLEAR" and g.approaching_guardian_bolt_lane() == 1)
 assert(g.progress_label.text == "SHIELD CLOSED - WAIT")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 var step := body.text.split("\n")[2]
 assert(("out of that lane until the bolt passes" in step) == (args[1] == "after"))
 var font := body.get_theme_font("font")
 var fs := body.get_theme_font_size("font_size")
 var before_lines := 0
 for p in body.text.split("\n").slice(0, 2):
  before_lines += font.get_multiline_string_size(p, HORIZONTAL_ALIGNMENT_LEFT, body.size.x, fs, -1, TextServer.BREAK_MANDATORY | TextServer.BREAK_WORD_BOUND | TextServer.BREAK_ADAPTIVE).y / font.get_height(fs)
 sc.scroll_vertical = maxi(0, int(body.position.y + (before_lines - 2) * (font.get_height(fs) + 3)))
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED STAY CLEAR before and after the aimed bolt launches")
 quit()
