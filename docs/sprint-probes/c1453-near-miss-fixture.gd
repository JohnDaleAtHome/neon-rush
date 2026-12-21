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
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = args[1] == "normal"
 g.mode = args[1]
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
 var help = load("res://scripts/visuals/how_to_play.gd").SECTIONS[5][1]
 assert(g.status_label.text.get_slice(" x", 0) in help and g.status_label.text.get_slice(" ", 3) in help)
 for i in range(4): await process_frame
 shot(args[0] + "-streak.png")
 var second: float = g.elapsed
 for i in range(415): g._process(0.01)
 pass_block(g)
 assert(g.near_miss_streak == 1 and g.status_label.text == "+15 NEAR MISS" and g.risk_bonus == 45, g.status_label.text)
 for i in range(4): await process_frame
 shot(args[0] + "-reset.png")
 print("LIVE ", g.mode, " | delays ", gap, "/",g.elapsed-second," | bonuses at x1,x2,x1: 15/30/45")
 quit()
