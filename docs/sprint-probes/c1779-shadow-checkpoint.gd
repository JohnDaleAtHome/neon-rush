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
 g.level = 4
 var saved_pieces: Array = g.PIECES.slice(0, 4)
 g.pieces = saved_pieces.duplicate()
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 g.shield = true
 var hearts: int = g.hearts
 g.shadow_gap = 2.51
 g._process(0.1)
 assert(not g.running and g.shield and g.hearts == hearts)
 assert(g.action.text == "RETRY CHECKPOINT" and "4 of 5 bridge pieces safe." in g.message.text)
 g.action.pressed.emit()
 assert(g.running and g.level == 4 and g.pieces == saved_pieces and g.distance == 0.0)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("choose RETRY CHECKPOINT to restart Shadow Comet" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - 293)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED Shadow catches a shielded runner; RETRY CHECKPOINT restarts Shadow Comet at 0m with four bridge pieces kept")
 quit()
