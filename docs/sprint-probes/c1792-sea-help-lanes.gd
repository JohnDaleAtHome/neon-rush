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
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.start_level()
 g.begin_unlock()
 g.stop_audio()
 assert(g.playable_sea_exit() and g.entities.size() == 2)
 assert(g.entities[0].get_meta("lane") == 0 and g.entities[0].get_meta("kind") == "low")
 assert(g.entities[1].get_meta("lane") == 2 and g.entities[1].get_meta("kind") == "beam")
 g.input_action(-1)
 g.update_hud()
 assert("TO CENTER" in g.progress_label.text and "RIGHT/→" in g.progress_label.text)
 g.input_action(1)
 g.input_action(1)
 g.update_hud()
 assert("TO CENTER" in g.progress_label.text and "LEFT/←" in g.progress_label.text)
 g.input_action(-1)
 g.update_hud()
 assert(g.lane == 1 and g.progress_label.text.ends_with("PEARL SAVES AT EXIT"))
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(7) as Label
 assert(list.get_child(6).text == "STORY")
 assert(("Jump waves on the left, or slide under arches on the right." in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - 180)
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED Storm Sea crossing hazard lanes and both HUD directions back to center")
 quit()
