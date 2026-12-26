extends SceneTree
func _init(): call_deferred("run")
func run():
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
 for i in range(38): g._process(0.016)
 g.banner_time = 0.0
 g.message.text = ""
 g.update_hud()
 var target: Node3D
 for candidate in range(64):
  g.rng.seed = candidate
  g.spawn_wave()
  for item in g.entities:
   if item.get_meta("kind") == "tall" and item.get_meta("lane") == 2:
    target = item
   else:
    item.queue_free()
  g.entities.clear()
  if is_instance_valid(target): break
 assert(is_instance_valid(target))
 g.entities.append(target)
 var cue := target.get_meta("action_cue") as Label3D
 for i in range(200):
  if target.position.z >= 0.55: break
  g._process(0.016)
 assert(target.position.z >= 0.55 and target.position.z < 0.85 and cue.visible and cue.text == "DODGE")
 g.input_action(1)
 for i in range(20):
  if target.position.z >= 1.1 or not g.running or not g.entities.has(target): break
  g._process(0.016)
 assert(g.running and g.entities.has(target) and target.position.z >= 1.1)
 assert(g.risk_bonus == 15 and g.near_miss_total == 1 and g.hearts == 3)
 var args := OS.get_cmdline_user_args()
 print("PASSED ", args[0], " z=", target.position.z, " visible=", cue.visible, " status=", g.status_label.text)
 assert(cue.visible == (args[0] == "before"))
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2108-passed-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
