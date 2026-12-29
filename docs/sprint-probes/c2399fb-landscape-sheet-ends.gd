extends SceneTree
# C2399fb: in landscape the settings sheet and the guide are both taller than
# the canvas, so the last row is only reachable by scrolling. Check the end of
# each document actually arrives inside the canvas.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func scroll_to_end(tag: String, name: String):
 var top: Control = g.popup_stack.back()
 var scroll := top.get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as Control
 var bar := scroll.get_v_scroll_bar()
 print("-- ", tag, " canvas=", root.get_visible_rect().size, " scroll=", scroll.size, " content=", list.size, " bar_max=", bar.max_value, " page=", bar.page)
 scroll.scroll_vertical = int(bar.max_value)
 for i in range(6): await process_frame
 print("   after scroll: scroll_vertical=", scroll.scroll_vertical, " bar_max=", bar.max_value)
 # The last visible child's bottom edge, in canvas coordinates.
 var lowest := 0.0
 var lowest_name := ""
 for c in list.get_children():
  if c is Control and c.visible:
   var r: Rect2 = c.get_global_rect()
   if r.end.y > lowest: lowest = r.end.y; lowest_name = String(c.name)
 print("   lowest child bottom=", lowest, " (", lowest_name, ") canvas height=", root.get_visible_rect().size.y, " inside=", lowest <= root.get_visible_rect().size.y + 1)
 await shot(name)
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.open_settings()
 for i in range(8): await process_frame
 await scroll_to_end("settings end", "z23-settings-end-landscape")
 g.popup_stack.back().queue_free()
 for i in range(8): await process_frame
 load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(10): await process_frame
 await scroll_to_end("guide end", "z24-guide-end-landscape")
 print("done")
 quit()
