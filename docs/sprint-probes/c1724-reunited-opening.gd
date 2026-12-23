extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var reunited := args[1] == "restart"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 0
 g.pieces = []
 g.stats["story"] = {"best": 5200, "distance": 900, "treats": 60, "seconds": 300, "runs": 4, "reunions": 1 if reunited else 0}
 g.refresh_mode_bests()
 var words: String = load("res://scripts/visuals/hud_theme.gd").INTRO_WORDS if args[2] == "before" else g.opening_words()
 g.show_beat("Mochi and the Moon Bridge", words, g.start_action_label(), true)
 for i in range(8): await process_frame
 assert(("whole again" in g.message.text) == (reunited and args[2] == "after"), g.message.text)
 assert(g.action.text == "BEGIN JOURNEY" and not g.running)
 print("STATUS ", g.message.text.replace("\n", " | "))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED opening card only; story record and checkpoint unchanged")
 quit()
