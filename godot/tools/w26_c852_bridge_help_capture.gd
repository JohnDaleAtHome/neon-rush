extends SceneTree
# Frame the READ THE TRACK heading and the collapsing bridge guidance.
func _init(): call_deferred("run")
func find_scroll(n):
 if n is ScrollContainer: return n
 for c in n.get_children():
  var r = find_scroll(c)
  if r != null: return r
 return null
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = false
 var popup = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(4): await process_frame
 var sc = find_scroll(g.popup_stack.back())
 if sc != null:
  for child in popup.get_children():
   if child is Label and child.text == "READ THE TRACK":
    sc.scroll_vertical = maxi(0, int(child.global_position.y - sc.global_position.y) - 12)
    break
 for i in range(4): await process_frame
 print("HELP scroll=", sc.scroll_vertical if sc != null else -1)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
