extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.shield_time = 0.01
 var pickup = null
 var guard = 0
 while guard < 1200:
  g._process(1.0/60.0)
  guard += 1
  for item in g.entities:
   if item.get_meta("kind") == "shield": pickup = item
  if pickup != null and pickup.position.z > -4.0: break
 if not g.running or g.hearts != 3 or pickup == null or pickup.position.z <= -4.0: quit(1); return
 g.update_hud()
 print("SHIELD PICKUP: frame=",g.elapsed," z=",pickup.position.z," hearts=",g.hearts," shield=",g.shield," | ",g.status_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
