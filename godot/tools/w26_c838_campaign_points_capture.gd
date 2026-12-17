extends SceneTree
# Render long Story and Mission point totals in the live HUD.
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
 for mode in ["story", "mission"]:
  g.mode = mode
  g.level = 5 if mode == "story" else 0
  g.pieces = g.PIECES.slice(0, 5) if mode == "story" else []
  g.start_level()
  g.stop_audio()
  g.mission_phase = 1 if mode == "mission" else 0
  g.score = 10325
  g.elapsed = 2282.0
  g.update_hud()
  for i in range(4): await process_frame
  await RenderingServer.frame_post_draw
  var img = root.get_viewport().get_texture().get_image()
  if img == null or img.save_png(OS.get_cmdline_user_args()[0] + "-" + mode + ".png") != OK:
   quit(1)
   return
  print("CAMPAIGN HUD ", g.hud.text.replace("\n", " | "))
 quit(0)
