extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var classic := args[1] == "portrait"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.mode = "normal" if classic else "chase"
 var best := 240 if classic else 200
 g.stats[g.mode] = {"distance": best, "runs": 4}
 g.save_stats()
 g.stats.clear()
 g.load_stats()
 assert(g.stats[g.mode].distance == best and g.stats[g.mode].get("best", 0) == 0)
 g.start_level()
 g.spawn_time = 999.0
 g.elapsed = 20.0
 g.distance = 227.2 if classic else 190.0
 g.score = 400.0
 g.shadow_gap = 18.0
 g._process(0.016)
 assert(g.hud.text.split("\n")[2] == "Best %sm" % best)
 if classic: assert(is_instance_valid(g.best_tape) and absf(g.best_tape.position.z + best - g.distance) < 0.01)
 else: assert(g.best_tape == null)
 var frozen: Dictionary = g.stats.duplicate(true)
 var d: float = g.distance
 var t: float = g.elapsed
 g.toggle_pause()
 g._process(0.4)
 assert(g.action.has_focus() and g.paused and g.stats == frozen and g.distance == d and g.elapsed == t)
 var note := "Gold tape at 240m · 13m ahead." if classic else "11m to beat best distance."
 assert((note in g.message.text) == after and "Best: 0" not in g.message.text, g.message.text)
 print("Distance pause: ", g.message.text.replace("\n", " / "), "; frozen at ", d)
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2185-pause-distance-only-%s-%s.png" % [args[0], args[1]]) == OK)
 g.on_action()
 g._process(0.016)
 assert(not g.paused and g.distance > d and g.stats == frozen)
 print("Distance pause: resumed without changing saved records.")
 quit()
