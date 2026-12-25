extends SceneTree
# C2020: the live HUD row reads "Shadow 12.5m back"; the pause card said
# "Shadow 12.5m behind" for the same readout. This probe captures the chase
# pause card and prints the row so the wording can be compared.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.mode="chase"
 g.start_level()
 for i in range(6): g._process(1.0/60.0)
 g.shadow_gap=12.5
 g.score=1234.0; g.distance=268.0; g.collected=9
 g.update_hud()
 print(tag, ": hud shadow row: ", str(g.hud.text.split("\n")[3]))
 g.toggle_pause()
 for i in range(4): await process_frame
 print(tag, ": pause row: ", str(g.message.text.split("\n")[1]))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2020-shadow-word-%s.png" % tag) == OK)
 quit()
