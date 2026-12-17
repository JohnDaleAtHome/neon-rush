extends SceneTree
# Render a picked-up shield alongside the Shadow warning, with a two-treat chain and a shield in landscape.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.options.buttons = true
 g.mode = "chase"
 g.start_level()
 g.stop_audio()
 g.spawn_time = 99.0
 for i in range(2):
  var orb = g.box(Vector3.ONE, Vector3(0, 1, 0), Color.WHITE)
  orb.set_meta("kind", "orb")
  g.entities.append(orb)
  g._process(0.01)
 assert(g.collected == 2 and g.chain == 2 and g.chain_time > 0.0 and g.magnet_time == 0.0)
 var shield_pickup = g.box(Vector3.ONE, Vector3(0, 1, 0), Color.WHITE)
 shield_pickup.set_meta("kind", "shield")
 g.entities.append(shield_pickup)
 g._process(0.01)
 assert(g.shield)
 if OS.get_cmdline_user_args()[1] == "390x844": g.shield = false
 g.distance = 173.0
 g.shadow_gap = 5.7
 g.hearts = 1
 g.score = 1284
 g.collected = 7
 g.elapsed = 16.0
 g.update_hud()
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
