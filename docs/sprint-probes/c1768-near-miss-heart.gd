extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func pass_block(g) -> void:
 var block = g.box(Vector3(1.0, 2.0, 0.7), Vector3(g.player.position.x + 1.4, 1.0, -1.4), Color("75696f"))
 block.set_meta("kind", "tall")
 g.entities.append(block)
 for i in range(35):
  g._process(0.01)
  if block.position.z >= 1.1: break
 assert(g.running and g.height == 0.0 and g.collected == 0)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.light = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 pass_block(g)
 assert(g.risk_bonus == 15 and g.status_label.text == "+15 NEAR MISS")
 var first: float = g.elapsed
 for i in range(50): g._process(0.01)
 pass_block(g)
 var gap: float = g.elapsed - first
 assert(g.near_miss_streak == 2 and g.status_label.text == "+15 NEAR MISS x2" and g.risk_bonus == 30, g.status_label.text)
 var hearts: int = g.hearts
 var hit = g.box(Vector3.ONE, Vector3(g.player.position.x, 0, -0.5), Color.WHITE)
 hit.set_meta("kind", "low")
 g.entities.append(hit)
 g._process(0.08)
 assert(g.running and g.hearts == hearts - 1 and g.near_miss_streak == 0)
 for i in range(134): g._process(0.01)
 pass_block(g)
 assert(g.elapsed - first < 4.0 and g.near_miss_streak == 1 and g.risk_bonus == 45)
 assert(g.status_label.text == "+15 NEAR MISS")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("Losing a heart in Chase resets the streak" in body.text) == (args[1] == "after"))
 var font := body.get_theme_font("font")
 var fs := body.get_theme_font_size("font_size")
 var lines := 0
 for p in body.text.split("\n").slice(0, 4):
  lines += font.get_multiline_string_size(p, HORIZONTAL_ALIGNMENT_LEFT, body.size.x, fs, -1, TextServer.BREAK_MANDATORY | TextServer.BREAK_WORD_BOUND | TextServer.BREAK_ADAPTIVE).y / font.get_height(fs)
 sc.scroll_vertical = maxi(0, int(body.position.y + (lines - 1) * (font.get_height(fs) + 3)))
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED Chase near miss x2 resets on heart loss even under four seconds")
 quit()
