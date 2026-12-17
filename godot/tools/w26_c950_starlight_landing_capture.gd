extends SceneTree
# Show the ground cue for a falling star in reduced-motion mode.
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
 var star = null
 for i in range(90):
  g._process(1.0 / 60.0)
  for item in g.entities:
   if item.get_meta("kind") == "star": star = item; break
  if star != null: break
 assert(not g.feel_allowed() and star != null)
 var lane_index := 0 if OS.get_cmdline_user_args()[1] == "390x844" else 2
 star.position = Vector3(g.LANES[lane_index], 2.9, -5.0)
 g._process(1.0 / 60.0)
 for i in range(3): await process_frame
 print("MARKER ", star.has_meta("marker"), " trail=", star.has_meta("trail"))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
