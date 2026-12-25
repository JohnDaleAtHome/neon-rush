extends SceneTree
# C2022: every 100m the game pops a distance mark ("500m!"). Past 999m the pop
# printed raw numbers ("1000m") while the HUD row groups them ("1,000m").
# Usage: -- before | after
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
 for i in range(10): g._process(1.0/60.0)
 g.distance = 1000.5
 g.dist_mark = 9
 g._process(1.0/60.0)
 g.update_hud()
 var pops := []
 for n in g.find_children("*", "Label3D", true, false):
  if n.is_visible_in_tree() and str(n.text) != "": pops.append(str(n.text))
 print(tag, ": milestone pop ", pops, " feedback ", g.pickup_feedback, " hud row ", str(g.hud.text.split("\n")[1]))
 for i in range(3): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2022-distance-mark-%s.png" % tag) == OK)
 quit()
