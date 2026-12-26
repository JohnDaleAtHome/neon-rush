extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = true
 var kind := "low" if args[1] == "portrait" else "tall"
 g.mode = "normal" if kind == "low" else "hard"
 g.start_level()
 g.spawn_time = 999.0
 contact(g, "shield", Color("98ffbc"))
 assert(g.shield and g.status_label.text == "SHIELD UP · BLOCKS 1 HIT")
 var previous_hearts: int = g.hearts
 contact(g, kind, Color("ffb460"))
 var label := "LOW BLOCK STOPPED" if kind == "low" else "TALL BLOCK STOPPED"
 assert(g.status_label.text == ((label if after else "HIT BLOCKED") + " · SHIELD USED"))
 assert(not g.shield and g.hearts == previous_hearts and g.running and g.last_hit_kind == kind and g.guard == 0.8)
 print("Shield contact: ", g.status_label.text, " / hearts=", g.hearts, " / guard=", g.guard)
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2153-shield-hazard-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
func contact(g, kind: String, tint: Color):
 var item = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 0.65, 0.65), tint)
 item.set_meta("kind", kind)
 item.set_meta("lane", g.lane)
 g.entities.append(item)
 g._process(0.016)
