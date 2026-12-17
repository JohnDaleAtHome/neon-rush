extends SceneTree
# Capture the Mission result with zero or one bonus stars.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "mission"
 g.start_level()
 g.mission_phase = 2
 g.boss_hp = 0
 g.begin_finale()
 var wanted := 0 if OS.get_cmdline_user_args()[1] == "390x844" else 1
 for i in range(360):
  for item in g.entities:
   if item.get_meta("kind") != "star": continue
   if g.finale_stars < wanted: item.position = Vector3(g.player.position.x, 1.0, -0.5)
   else: item.position.x = g.player.position.x + 10.0
  g._process(1.0 / 60.0)
  if not g.running: break
 assert(not g.running and g.finale_stars == wanted and g.message.text.begins_with("MISSION COMPLETE"))
 for i in range(3): await process_frame
 print("RESULT ", g.message.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
