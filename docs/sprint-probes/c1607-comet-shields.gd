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
 var kind: String = ["low", "beam", "tall"][int(OS.get_cmdline_user_args()[2])]
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0, 4)
 g.start_level()
 g.distance = 120.0
 g.score = 0.0
 g.elapsed = 12.0
 g.guard = 0.0
 g.shield = true
 g.shadow_gap = 15.0
 g.hearts = 3
 g.spawn_time = 999.0
 g.lane = 0
 g.player.position.x = g.LANES[0]
 var hazard_size := Vector3(1.4, 0.4, 1.2) if kind == "beam" else Vector3(1.4, 0.8 if kind == "low" else 2.5, 1.2)
 var hazard = g.box(hazard_size, Vector3(g.LANES[0], 1.65 if kind == "beam" else hazard_size.y / 2, -0.05), Color.WHITE)
 g.decorate_hazard(hazard, kind)
 hazard.set_meta("kind", kind)
 hazard.set_meta("lane", 0)
 g.entities.append(hazard)
 g._process(1.0 / 60.0)
 assert(g.last_hit_kind == kind and g.lane == 0)
 for i in range(8): await process_frame
 assert(g.running and g.hearts == 3 and not g.shield)
 var label: String = OS.get_cmdline_user_args()[3].strip_edges()
 var defense := "STOPPED" if label in ["LOW BLOCK", "TALL BLOCK"] else "BLOCKED"
 assert(g.status_label.text == "%s %s · SHIELD USED" % [label, defense])
 print("HELP ", g.status_label.text, " / ", g.hearts, " hearts")
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
