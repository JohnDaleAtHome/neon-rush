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
 g.boss_clock = 9.62
 g._process(0.02)
 assert(g.eclipse_ring_event == "telegraph" and g.message.text == "NO SAFE LANE")
 for i in range(97): g._process(1.0 / 60)
 assert(g.eclipse_ring_event == "incoming" and g.message.text == "ECLIPSE RING - ALL LANES")
 for buttons in [true, false]:
  g.options.buttons = buttons
  g.update_hud()
  assert(g.progress_label.text == ("JUMP/SPACE AT THE SHADOW BAR" if buttons else "SWIPE UP/SPACE AT THE SHADOW BAR"))
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 var step := body.text.split("\n")[3]
 assert(("shadow bar" in step and "JUMP, press Space" in step) == (args[1] == "after"))
 var font := body.get_theme_font("font")
 var fs := body.get_theme_font_size("font_size")
 var before_lines := 0
 for p in body.text.split("\n").slice(0, 3):
  before_lines += font.get_multiline_string_size(p, HORIZONTAL_ALIGNMENT_LEFT, body.size.x, fs, -1, TextServer.BREAK_MANDATORY | TextServer.BREAK_WORD_BOUND | TextServer.BREAK_ADAPTIVE).y / font.get_height(fs)
 sc.scroll_vertical = maxi(0, int(body.position.y + (before_lines - 2) * (font.get_height(fs) + 3)))
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED charging cue, launch cue and both Story jump prompts")
 quit()
