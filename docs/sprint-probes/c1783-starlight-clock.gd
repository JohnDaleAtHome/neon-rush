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
 g.update_hud()
 assert(g.message.text == "THE SKY CLEARS · 5s LEFT")
 var shown_four := false
 var shown_three := false
 for i in range(165):
  g._process(1.0/60)
  shown_four = shown_four or g.message.text == "THE SKY CLEARS · 4s LEFT"
  shown_three = shown_three or g.message.text == "STARLIGHT · 3s LEFT"
  if shown_three: break
 assert(shown_four and shown_three and g.finale)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 assert(("The countdown label changes to STARLIGHT" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(sc.get_v_scroll_bar().max_value))
 for i in range(7): await process_frame
 shot(args[0])
 print("VERIFIED Live Story bonus countdown starts at THE SKY CLEARS 5s, shows 4s, then changes to STARLIGHT at 3s")
 quit()
