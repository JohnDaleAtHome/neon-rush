extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var reward := args[1] == "portrait"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 for i in range(321): g._process(1.0 / 60.0)
 g.shield = not reward
 g.magnet_time = 2.4
 g.chain = 2
 g.chain_time = 0.65 if reward else 0.07
 g.pickup_feedback_time = 0.0
 g.update_hud()
 var accurate := " (0.7s)" if reward else " (<0.1s)"
 var separator := "\n" if after and not reward else " · "
 var label := ("" if reward else "SHIELD + ") + "MAGNET 2.4s" + separator + "1 TREAT TO +25" + (accurate if after else "")
 assert(g.status_label.text == label, g.status_label.text)
 print("Chain deadline: ", label.replace("\n", " / "), "; chain=", g.chain_time, "; magnet=", g.magnet_time)
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2188-live-chain-deadline-%s-%s.png" % [args[0], args[1]]) == OK)
 if not reward:
  g._process(0.08)
  assert(g.chain == 0 and g.magnet_time > 2.0 and g.shield and "CHAIN EXPIRED" in g.status_label.text)
 var orb = g.box(Vector3.ONE * 0.5, Vector3(g.player.position.x, 1.0, -0.1), Color.GOLD)
 orb.set_meta("kind", "orb")
 g.entities.append(orb)
 g._process(0.016)
 assert(g.chain_bonus == (25 if reward else 0) and g.magnet_time < 2.4 and g.magnet_time > 2.0)
 print("Chain result: ", g.chain_bonus, " bonus points; magnet did not refill.")
 quit()
