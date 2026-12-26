extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.elapsed = 14.0
 g.distance = 180.0
 g.score = 360.0
 g.shadow_gap = 2.531
 g._process(0.01)
 assert(is_equal_approx(g.closest_shadow_gap, 2.52) and g.running and "Shadow 2.6m" in g.hud.text)
 for i in range(3):
  var orb = g.box(Vector3.ONE, Vector3(g.player.position.x,1,0), Color.WHITE)
  orb.set_meta("kind", "orb")
  g.entities.append(orb)
  g._process(0.002)
 assert(g.running and g.shadow_gap > 6.0 and g.shadow_reliefs == 1)
 var label := "Closest Shadow 2.6m" if args[0] == "after" else "Closest Shadow 2.5m"
 g.toggle_pause()
 assert(label in g.message.text)
 g.toggle_pause()
 g.hearts = 1
 var block = g.box(Vector3(1.4,2.5,1.2), Vector3(g.player.position.x,1.25,0), g.hazard_color("tall"))
 block.set_meta("kind", "tall")
 g.entities.append(block)
 g._process(0.001)
 assert(not g.running and "tall block took your last heart" in g.message.text and label in g.message.text)
 print("Closest raw gap=", g.closest_shadow_gap, " result label=", label, " score=", int(g.score), " reliefs=", g.shadow_reliefs)
 for i in range(6): await process_frame
 if g.summary_scrolls():
  g.summary_page_key(KEY_END)
  for i in range(3): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2118-shadow-closest-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
