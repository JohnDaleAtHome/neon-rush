extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func run() -> void:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = true
 g.options.buttons = args[0].contains("320x568")
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.stop_audio()
 g.begin_finale()
 g.options.buttons = true
 g.update_hud()
 assert(g.progress_label.text == "LEFT/RIGHT UNDER STARS · SAFE TO MISS")
 g.options.buttons = false
 g.update_hud()
 assert(g.progress_label.text == "SWIPE/← → UNDER STARS · SAFE TO MISS")
 g.options.buttons = args[0].contains("320x568")
 for i in range(40): g._process(1.0/60)
 var stars: Array = g.entities.filter(func(item): return item.get_meta("kind") == "star")
 assert(not stars.is_empty())
 stars[0].position = Vector3(g.player.position.x, 1.0, -0.5)
 g._process(1.0/60)
 assert(g.finale_stars == 1 and g.progress_label.text == "1 STAR CAUGHT · +10 PTS")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 assert(("or swipe sideways to move under falling stars" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(sc.get_v_scroll_bar().max_value))
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED Live Starlight HUD shows both movement cues and confirms +10 points for a star under the runner")
 quit()
