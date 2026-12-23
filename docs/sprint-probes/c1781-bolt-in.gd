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
 g._process(1.0/60)
 g.lane = 2
 for i in range(38): g._process(1.0/60)
 assert(g.guardian_aim_event == "warning" and g.guardian_aim.target_lane == 1)
 assert(g.progress_label.text == "BOLT AIM: CENTER - STAY CLEAR")
 for i in range(52): g._process(1.0/60)
 assert(g.guardian_aim_event == "released" and g.approaching_guardian_bolt_lane() == 1)
 assert(g.message.text == "BOLT IN CENTER - STAY CLEAR")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 assert(("BOLT IN means the bolt is already moving down that lane" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y) + 110)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED Palace HUD transitions from BOLT AIM: CENTER to BOLT IN CENTER after the aimed bolt releases; STAY CLEAR remains")
 quit()
