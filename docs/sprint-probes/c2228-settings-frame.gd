extends SceneTree
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.open_settings()
 for i in range(8): await process_frame
 g.adapt_layout()
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 print("SET scrolls=%s lines=%d" % [str(g.summary_scrolls() if g.has_method("summary_scrolls") else false), g.message.get_line_count()])
 quit(0)
