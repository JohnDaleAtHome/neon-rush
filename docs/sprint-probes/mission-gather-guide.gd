extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(4): await process_frame
 g.options.sound=false; g.options.motion=false; g.options.light=false
 root.size = Vector2i(844,390)
 for i in range(10): await process_frame
 var help = load("res://scripts/visuals/how_to_play.gd")
 var list = help.open(g)
 for i in range(12): await process_frame
 var scroll = list.get_parent() as ScrollContainer
 var jump = list.get_child(2) as OptionButton
 jump.item_selected.emit(5)
 for i in range(6): await process_frame
 scroll.scroll_vertical += 770
 for i in range(6): await process_frame
 print("scroll=", scroll.scroll_vertical, " mission=", help.SECTIONS[4][1].split("\n")[5])
 g.get_viewport().get_texture().get_image().save_png("/downloads/mission-guide-%s.png" % OS.get_cmdline_user_args()[0])
 quit()
