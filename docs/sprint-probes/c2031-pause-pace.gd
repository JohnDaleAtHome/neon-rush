extends SceneTree
# C2031: the pause card named only the mode, so the three endless modes stayed
# indistinguishable while paused. It now names the pace the picker uses.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.mode="normal"; g.start_level(); g.spawn_time=9999.0
 for i in range(10): g._process(1.0/60.0)
 g.score=1234.0; g.distance=268.0; g.collected=9
 g.update_hud()
 g.toggle_pause()
 for i in range(4): await process_frame
 print(tag, ": pause: ", g.message.text.replace("\n"," | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2031-pause-pace-%s.png" % tag) == OK)
 quit()
