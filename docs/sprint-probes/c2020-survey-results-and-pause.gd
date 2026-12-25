extends SceneTree
# C2020 survey: capture the Classic results card and the pause card at both
# native portrait and short landscape, and print the text plus the geometry
# that could clip, so a real player-facing defect can be chosen with evidence.
# Usage: -- portrait | landscape
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.mode="normal"
 g.start_level()
 g.spawn_time=9999.0
 for i in range(20): g._process(1.0/60.0)
 g.score=1234.0; g.distance=268.0; g.collected=9
 g.update_hud()
 # A: pause card mid-run.
 g.toggle_pause()
 for i in range(4): await process_frame
 print(tag, " pause hud: ", g.hud.text.replace("\n"," | "))
 print(tag, " pause message: ", g.message.text.replace("\n"," | "))
 print(tag, " pause panel: y=", "%.1f" % g.panel.position.y, " h=", "%.1f" % g.panel.get_rect().size.y, " viewport=", g.get_viewport().get_visible_rect().size)
 print(tag, " pause buttons: ", g.panel.get_children().filter(func(c): return c is Button and c.visible).map(func(c): return "%s@%.0f+%.0f" % [c.text, c.position.y, c.size.y]))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2020-pause-%s.png" % tag) == OK)
 g.toggle_pause()
 for i in range(3): await process_frame
 # B: results card.
 g.finish_run("crashed")
 for i in range(4): await process_frame
 print(tag, " results hud: ", g.hud.text.replace("\n"," | "))
 print(tag, " results message: ", g.message.text.replace("\n"," | "))
 print(tag, " results action: ", g.action.text, " panel y=", "%.1f" % g.panel.position.y, " h=", "%.1f" % g.panel.get_rect().size.y)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2020-results-%s.png" % tag) == OK)
 quit()
