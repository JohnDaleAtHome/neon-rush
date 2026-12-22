extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.motion = false
 g.options.motion_system = false
 g.options.buttons = OS.get_cmdline_user_args()[1] == "844x390"
 g.refresh_mode_bests()
 var story := OS.get_cmdline_user_args()[2] == "0"
 g.mode = "story" if story else "chase"
 if story:
  g.level = 4
  g.pieces = g.PIECES.slice(0,4)
 g.start_level()
 g.distance = 120.0
 g.score = 0.0
 g.elapsed = 12.0
 g.guard = 0.0
 g.shield = false
 g.shadow_gap = 15.0
 g.hearts = 1
 g.spawn_time = 999.0
 g.lane = 0
 g.player.position.x = g.LANES[0]
 var gap = g.box(Vector3(5.6, 0.14, 1.6), Vector3(0, 0.07, -0.05), Color.WHITE)
 g.decorate_hazard(gap, "bridge")
 gap.set_meta("kind", "bridge")
 gap.set_meta("lane", 1)
 gap.set_meta("collapsed", true)
 gap.set_meta("warned", true)
 g.entities.append(gap)
 g._process(1.0 / 60.0)
 assert(g.last_hit_kind == "bridge" and g.lane == 0)
 for i in range(8): await process_frame
 assert(not g.running and g.hearts == 0 and not g.shield)
 assert(OS.get_cmdline_user_args()[3] in g.message.text)
 print("HELP ", g.message.text.replace("\n", " | "), " / ", g.hearts, " hearts")
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
