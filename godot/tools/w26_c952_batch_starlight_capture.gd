extends SceneTree
# Pin existing stars to the runner on one frame to show catch-batch feedback.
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
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.boss_hp = 0
 g.begin_finale()
 var wanted := 2 if OS.get_cmdline_user_args()[1] == "390x844" else 3
 var stars: Array = []
 for i in range(180):
  g._process(1.0 / 60.0)
  stars = g.entities.filter(func(item): return item.get_meta("kind") == "star")
  if stars.size() >= wanted: break
 assert(g.finale_stars == 0 and stars.size() >= wanted)
 for item in stars.slice(0, wanted): item.position = Vector3(g.player.position.x, 1.0, -0.5)
 g._process(1.0 / 60.0)
 assert(g.finale_stars == wanted and g.finale)
 for i in range(3): await process_frame
 print("BATCH ", g.status_label.text, " | ", g.progress_label.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
