extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 g.save_checkpoint()
 var saved := FileAccess.get_file_as_string("user://journey.json")
 assert(not saved.is_empty())
 g.start_level()
 g.set_process(false)
 g.begin_unlock()
 g.unlock_time = 3.0
 g.toggle_pause()
 g.request_discard("menu")
 assert("You lose the unsaved %s." % g.PIECES[2] in g.message.text, g.message.text)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(9) as Label
 assert(list.get_child(8).text == "STORY SAVES")
 var step := body.text.split("\n")[2]
 assert(("Finish the crossing to save the new piece." in step) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y - sc.size.y + 22))
 for i in range(6): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.request_discard("menu")
 assert(not g.running and g.pieces == g.PIECES.slice(0,2) and g.level == 2)
 assert(FileAccess.get_file_as_string("user://journey.json") == saved)
 print("VERIFIED ", step, " Earlier checkpoint unchanged after exit.")
 quit()
