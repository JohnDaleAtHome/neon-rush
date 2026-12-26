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
 g.options.motion = false
 g.options.buttons = args[1] == "portrait"
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 g.magnet_time = 0.04
 g.chain = 2
 g.chain_time = 0.07
 g.update_hud()
 g.toggle_pause()
 g._process(0.4)
 assert(g.paused and g.magnet_time == 0.04 and g.chain_time == 0.07)
 if after:
  assert("Magnet <0.1s" in g.message.text and "Next treat: +25 pts · <0.1s left." in g.message.text, g.message.text)
 else:
  assert("Magnet 0.1s" in g.message.text and "Next treat: +25 pts within 0.1s." in g.message.text, g.message.text)
 print("Paused timers: ", g.message.text.replace("\n", " / "))
 for i in range(8): await process_frame
 assert(g.action.text == "RESUME RUN" and g.action.has_focus())
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2175-paused-last-tenth-%s-%s.png" % [args[0], args[1]]) == OK)
 g.toggle_pause()
 g._process(0.05)
 assert(g.magnet_time == 0.0 and g.chain_time > 0.0 and g.chain == 2)
 var treat = g.box(Vector3.ONE, Vector3(g.LANES[g.lane], 1.0, 0.65), Color.WHITE)
 treat.set_meta("kind", "orb")
 g.entities.append(treat)
 g._process(0.01)
 assert(g.chain_bonus == 25 and g.chain == 0 and g.magnet_time > 0.0)
 print("Same magnet expiry, then real treat still awards +25 and restarts magnet before the chain expires.")
 quit()
