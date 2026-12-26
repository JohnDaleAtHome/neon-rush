extends SceneTree
func _init(): call_deferred("run")
func shot(args, kind: String):
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2121-shadow-crossing-%s-%s-%s.png" % [args[0],args[1],kind]) == OK)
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
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0,4)
 g.start_level()
 g.spawn_time = 999.0
 g.banner_time = 0.002
 g.elapsed = 27.96
 g.shadow_gap = 3.2
 g._process(0.02)
 assert(g.running and g.shadow_creep.visible and "TOO CLOSE!" in g.hud.text)
 g._process(0.03)
 assert(g.pending_advance and not g.running and g.action.text == "OFFER A MOCHI")
 print("Offer: veil=", g.shadow_creep.visible, " gap=", g.shadow_gap, " pieces=", g.pieces.size())
 assert(g.shadow_creep.visible != after)
 var gap: float = g.shadow_gap
 await shot(args, "offer")
 g.on_action()
 for i in range(60): g._process(1.0 / 60.0)
 assert(is_equal_approx(g.unlock_time, 1.0) and g.shadow_gap == gap and g.unlock and g.pieces.size() == 4)
 print("Crossing: veil=",g.shadow_creep.visible, " hud=",g.hud.text.replace("\n"," / "), " tint=", g.hud.modulate)
 assert(g.shadow_creep.visible != after and ("TOO CLOSE!" in g.hud.text) != after and (g.hud.modulate == Color.WHITE) == after)
 await shot(args,"bridge")
 for i in range(244): g._process(1.0 / 60.0)
 assert(g.level == 5 and g.pieces.size() == 5 and g.pieces[-1] == g.PIECES[4])
 print("Arrival: level=",g.level + 1," pieces=",g.pieces.size())
 quit()
