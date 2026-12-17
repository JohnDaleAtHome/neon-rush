extends SceneTree
# Render the paused finale just after live catches, with a representative run clock.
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
 g.options.large = OS.get_cmdline_user_args()[1] == "320x568"
 g.mode = "story" if OS.get_cmdline_user_args()[1] != "844x390" else "mission"
 if g.mode == "story":
  g.level = 5
  g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.mission_phase = 2
 g.boss_hp = 0
 g.begin_finale()
 g.stop_audio()
 var wanted := 1 if g.mode == "story" else 3
 for i in range(240):
  for item in g.entities:
   if item.get_meta("kind") == "star":
    item.position = Vector3(g.player.position.x, 1.0, -0.5)
    break
  g._process(1.0 / 60.0)
  if g.finale_stars == wanted: break
 assert(g.running and g.finale and g.finale_stars == wanted)
 g.elapsed = 72.5 if g.mode == "story" else 131.5
 g.update_hud()
 g.toggle_pause()
 await process_frame
 await process_frame
 print("PAUSE ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
