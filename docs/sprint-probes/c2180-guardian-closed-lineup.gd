extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var live := args[1] == "portrait"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.buttons = live
 g.mode = "mission"
 g.start_level()
 g.spawn_time = 999.0
 g.mission_cores = 6
 g._process(0.016)
 g.mission_time = g.FROST_CROSSING_SECONDS - 0.01
 g._process(0.016)
 for i in range(25): g._process(1.0 / 60.0)
 assert(g.mission_phase == 2 and not g.last_open and g.boss_lane == 0 and g.lane == 1)
 g.input_action(-1)
 g._process(1.0 / 60.0)
 assert(g.lane == g.boss_lane and not g.guardian_shot_lined_up())
 var expected_hud := "SHIELD CLOSED · FINISH LINING UP" if after else "LINED UP · WAIT TO FIRE"
 var expected_pause := "Shield closed: finish lining up" if after else "Shield closed: you're lined up"
 assert(g.progress_label.text == expected_hud, g.progress_label.text)
 var clock: float = g.boss_clock
 print("Closed shield: ", g.progress_label.text, "; movement away from shot alignment=", absf(g.player.position.x - g.boss.position.x))
 if live: await capture(args)
 g.toggle_pause()
 assert(expected_pause in g.message.text and "Shield opens in " in g.message.text, g.message.text)
 g._process(0.5)
 assert(g.boss_clock == clock and not g.guardian_shot_lined_up())
 if not live: await capture(args)
 g.toggle_pause()
 for i in range(20): g._process(1.0 / 60.0)
 assert(not g.last_open and g.guardian_shot_lined_up() and g.progress_label.text == "LINED UP · WAIT TO FIRE")
 for i in range(150):
  g._process(1.0 / 60.0)
  if g.last_open: break
 assert(g.last_open and g.progress_label.text == "SHIELD OPEN · FIRE NOW (F)")
 var hp: int = g.boss_hp
 g.input_action(3)
 for i in range(18): g._process(1.0 / 60.0)
 assert(g.boss_hp == hp - 1)
 print("Closed shield: unchanged settling, next opening and successful shot.")
 quit()
func capture(args: PackedStringArray) -> void:
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2180-guardian-closed-lineup-%s-%s.png" % [args[0],args[1]]) == OK)
