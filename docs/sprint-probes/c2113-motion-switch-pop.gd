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
 g.options.motion = false
 g.options.light = false
 g.options.banners = false
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 for i in range(68): g._process(0.016)
 var treat = g.box(Vector3(0.3,0.3,0.3), Vector3(0,1,-0.4), Color("ffe9a8"))
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
 g._process(0.016)
 assert(g.collected == 1 and g.score_pops.any(func(p): return p.node.text == "+50"))
 g.toggle_pause()
 var frozen_score: float = g.score
 var frozen_distance: float = g.distance
 g.open_settings()
 var popup = g.popup_stack.back()
 var choice: OptionButton
 for child in popup.get_child(0).get_child(0).get_children():
  if child is OptionButton and child.item_count == 3 and child.get_item_text(2) == "Motion: reduced":
   choice = child
   break
 assert(is_instance_valid(choice))
 choice.select(2)
 choice.item_selected.emit(2)
 assert(g.reduced_motion() and g.score == frozen_score and g.distance == frozen_distance)
 popup.queue_free()
 await process_frame
 g.toggle_pause()
 for i in range(63): g._process(0.016)
 var stuck: bool = g.score_pops.any(func(p): return p.node.text == "+50" and p.node.visible)
 print("MOTION after 1.008s resumed: frozen +50=",stuck," world pops=",g.score_pops.size()," treats=",g.collected," score=",g.score)
 assert(stuck == (args[0] == "before") and g.collected == 1 and g.score >= frozen_score and g.distance > frozen_distance)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2113-motion-switch-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
