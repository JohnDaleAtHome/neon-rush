extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 root.size = Vector2i(844, 390)
 for i in range(4): await process_frame
 g.open_settings()
 var list: VBoxContainer = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(4): await process_frame
 var jump := list.get_child(2) as OptionButton
 assert(jump.get_item_text(2) == "TOUCH")
 jump.get_popup().index_pressed.emit(2)
 for i in range(4): await process_frame
 var body := list.get_child(6) as Label
 var tag := OS.get_cmdline_user_args()[0]
 var tip := "Drag the summary up or tap the cue to read more."
 assert((tip in body.text) == (tag == "after"))
 print("Actual Touch jump offset=",list.get_parent().scroll_vertical," lines=",body.get_line_count()," overflow tip=",tip in body.text)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/downloads/c1984-touch-help-%s.png" % tag)
 quit()
