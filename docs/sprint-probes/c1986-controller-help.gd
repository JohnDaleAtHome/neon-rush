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
 assert(jump.get_item_text(1).begins_with("KEYBOARD"))
 jump.get_popup().index_pressed.emit(1)
 for i in range(4): await process_frame
 var body := list.get_child(4) as Label
 var tag := OS.get_cmdline_user_args()[0]
 var tip := "Use the D-pad to move between menu controls and the south face button to select."
 assert((tip in body.text) == (tag == "after"))
 print("Actual Keyboard jump offset=",list.get_parent().scroll_vertical," lines=",body.get_line_count()," overflow tip=",tip in body.text)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/downloads/c1986-controller-help-%s.png" % tag)
 quit()
