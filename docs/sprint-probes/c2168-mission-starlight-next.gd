extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "mission"
 g.start_level()
 g.spawn_time = 99.0
 g.mission_cores = 6
 g._process(1.0 / 60.0)
 for i in range(1081): g._process(1.0 / 60.0)
 assert(g.mission_phase == 2 and not g.finale)
 g.boss_hp = 1
 g.boss_clock = 2.39
 g._process(0.02)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 g.input_action(3)
 for i in range(18): g._process(1.0 / 60.0)
 assert(g.finale and g.boss_hp == 0)
 var star = g.box(Vector3.ONE * 0.5, Vector3(g.player.position.x, 1.0, 0.0), Color.GOLD)
 star.set_meta("kind", "star")
 g.entities.append(star)
 g._process(0.001)
 assert(g.finale_stars == 1)
 g.options.buttons = args[1] == "portrait"
 g.update_hud()
 g.toggle_pause()
 var after := args[0] == "after"
 var expected := "Mission clear · Results after Starlight." if after else "Guardian calmed. Enjoy the starlight!"
 assert(expected in g.message.text and "1 star caught · +10 bonus pts" in g.message.text and "Safe to miss." in g.message.text)
 var remaining: int = g.starlight_seconds_left()
 var age: float = g.star_storm.age
 assert(g.history.is_empty())
 g._process(0.5)
 assert(g.paused and g.star_storm.age == age and g.starlight_seconds_left() == remaining)
 for i in range(6): await process_frame
 assert(root.gui_get_focus_owner().text == "RESUME RUN")
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2168-mission-starlight-next-%s-%s.png" % [args[0],args[1]]) == OK)
 g.toggle_pause()
 for i in range(360):
  if not g.running: break
  for item in g.entities:
   if item.get_meta("kind") == "star": item.position.x = g.player.position.x + 10.0
  g._process(1.0 / 60.0)
 assert(not g.running and g.stats.mission.completions == 1 and g.history.size() == 1)
 print("Starlight pause: ", expected, " Frozen seconds=", remaining, "; same clear at results")
 quit()
