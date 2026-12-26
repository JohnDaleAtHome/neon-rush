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
 g.options.light = true
 g.mode = "mission"
 g.start_level()
 g.mission_cores = 6
 g._process(0.016)
 g.mission_time = g.FROST_CROSSING_SECONDS - 0.01
 g._process(0.016)
 assert(g.mission_phase == 2)
 g.spawn_time = 999.0
 g.boss_clock = 0.61
 g._process(0.01)
 assert(not g.last_open and g.boss_lane == 0 and not g.guardian_bolt_approaching() and g.eclipse_ring_event == "none")
 if args[1] == "landscape":
  g.lane = g.boss_lane
  g.player.position.x = g.boss.position.x
 g.toggle_pause()
 g._process(0.4)
 var clock: float = g.boss_clock
 var summary: String = g.message.text
 assert(g.paused and g.action.has_focus())
 var instruction := "you're lined up" if args[1] == "landscape" else "line up in the left lane"
 assert("Shield closed: " + instruction in summary)
 assert(("Shield opens in 1.8s." in summary) == after)
 print("Closed shield pause: ", summary.replace("\n", " / "))
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2166-closed-shield-%s-%s.png" % [args[0],args[1]]) == OK)
 assert(g.boss_clock == clock and g.message.text == summary)
 g.toggle_pause()
 for i in range(150):
  if g.last_open: break
  g._process(1.0/120.0 if i >= 100 else 1.0/60.0)
 assert(g.last_open and absf(g.boss_clock - clock - 1.8) < 0.025)
 quit()
