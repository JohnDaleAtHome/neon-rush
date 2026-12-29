extends SceneTree
# C2399ex: a phone rotates with a sheet open. Measure against the CANVAS
# (get_visible_rect), not root.size - after a rotation the window is 844x390
# while the logical canvas is 1082x500, and comparing the panel with the
# window reports a false overflow (it is scaled into the canvas). The settings and stats sheets are
# built at the size the game had when they opened, so a rotation mid-sheet is
# where a fixed-size panel could end up wider or taller than the screen.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func report(tag: String):
 var screen := root.get_visible_rect().size
 var top: Control = g.popup_stack.back() if not g.popup_stack.is_empty() else null
 print("-- ", tag, " screen=", screen, " popups=", g.popup_stack.size())
 if top == null:
  print("   NO POPUP"); return
 var panel_rect := top.get_global_rect()
 print("   panel=", panel_rect, " inside=", panel_rect.position.x >= 0 and panel_rect.position.y >= 0 and panel_rect.end.x <= screen.x + 1 and panel_rect.end.y <= screen.y + 1)
 var scroll := top.get_child(0) as ScrollContainer
 if scroll: print("   scroll size=", scroll.size, " content=", scroll.get_child(0).size if scroll.get_child_count() > 0 else Vector2.ZERO, " can_scroll=", scroll.get_v_scroll_bar().max_value > scroll.size.y)
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 # Portrait, settings open.
 root.size = Vector2i(390, 844)
 for i in range(6): await process_frame
 g.open_settings()
 for i in range(6): await process_frame
 report("settings portrait")
 await shot("z9-settings-portrait")
 # Rotate with the sheet open.
 root.size = Vector2i(844, 390)
 for i in range(10): await process_frame
 report("settings after rotate")
 await shot("z10-settings-rotated")
 root.size = Vector2i(390, 844)
 for i in range(10): await process_frame
 report("settings back to portrait")
 # Same for the stats sheet.
 g.popup_stack.back().queue_free()
 for i in range(6): await process_frame
 g.open_stats()
 for i in range(6): await process_frame
 report("stats portrait")
 root.size = Vector2i(844, 390)
 for i in range(10): await process_frame
 report("stats after rotate")
 await shot("z11-stats-rotated")
 print("done")
 quit()
