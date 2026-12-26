extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var low := args[1] == "portrait"
 var desired := "low" if low else "beam"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "normal" if low else "story"
 g.level = 0 if low else 2
 g.start_level()
 g.spawn_time = 999.0
 for i in range(38): g._process(0.016)
 g.banner_time = 0.0
 g.message.text = ""
 g.update_hud()
 var hazard: Node3D
 for seed in range(64):
  g.rng.seed = seed
  g.spawn_wave()
  for item in g.entities:
   if item.get_meta("kind") == desired and item.get_meta("lane") == 2: hazard = item
   else: item.queue_free()
  g.entities.clear()
  if is_instance_valid(hazard): break
 assert(is_instance_valid(hazard))
 g.entities.append(hazard)
 g.lane = 2
 g.player.position.x = g.LANES[2]
 hazard.position.z = -3.8 if low else -2.8
 var cue := hazard.get_meta("action_cue") as Label3D
 g.refresh_hazard_cues()
 assert(cue.visible and cue.text == ("JUMP" if low else "SLIDE"))
 var before_hearts: int = g.hearts
 g.input_action(0 if low else 2)
 for i in range(80):
  g._process(1.0 / 120.0)
  if hazard.position.z > 1.1: break
 assert(hazard.position.z > 1.1 and g.hearts == before_hearts and g.running)
 assert(g.jump_scored.has(hazard.get_instance_id()) and int(g.jump_bonus) == (20 if low else 0))
 assert(cue.visible == not after and hazard.visible)
 print("Cleared hazard cue: ", cue.text, " at z=", hazard.position.z, " visible=", cue.visible, " bonus=", g.jump_bonus)
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2174-cleared-hazard-cue-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
