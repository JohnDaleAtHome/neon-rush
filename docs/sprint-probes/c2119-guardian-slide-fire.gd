extends SceneTree
const FRAME := 1.0 / 60.0
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "mission"
 g.start_level()
 g.spawn_time = 999.0
 g.mission_cores = 6
 g._process(FRAME)
 for i in range(1081): g._process(FRAME)
 assert(g.mission_phase == 2 and g.lane == 1)
 for i in range(150):
  g._process(FRAME)
  if g.last_open: break
 assert(g.last_open and g.boss_lane == 0)
 g.input_action(-1)
 g._process(FRAME)
 assert(g.lane == g.boss_lane and absf(g.player.position.x - g.boss.position.x) >= 1.2)
 var should_wait := args[0] == "after"
 var cue: String = g.progress_label.text
 print("Guard alignment: x gap=",absf(g.player.position.x-g.boss.position.x)," ",cue, ", FIRE tint=",g.fire_button.modulate)
 assert(cue == ("SHIELD OPEN · FINISH LINING UP" if should_wait else "SHIELD OPEN · FIRE NOW (F)"))
 assert((g.fire_button.modulate == Color.WHITE) == should_wait)
 for i in range(5): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2119-guardian-fire-%s-%s.png" % [args[0],args[1]]) == OK)
 g.toggle_pause()
 assert(g.message.text.ends_with("Shield open: finish lining up, then fire." if should_wait else "Shield open: lined up. Tap FIRE or press F."))
 g.toggle_pause()
 var hp: int = g.boss_hp
 g.input_action(3)
 for i in range(35): g._process(FRAME)
 assert(g.boss_hp == hp,"shot fired mid-move misses before and after")
 assert(g.progress_label.text == "SHIELD OPEN · FIRE NOW (F)" and g.fire_button.modulate.r < 1.0)
 g.input_action(3)
 for i in range(22): g._process(FRAME)
 assert(g.boss_hp == hp - 1,"shot after alignment hits before and after")
 print("Guard shots: early missed, aligned hit")
 quit()
