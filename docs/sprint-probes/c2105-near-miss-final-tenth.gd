extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 var args := OS.get_cmdline_user_args()
 var streak := int(args[1])
 for i in range(streak):
  var obstacle = g.box(Vector3.ONE, Vector3(1.4,0,0), Color.WHITE)
  obstacle.set_meta("kind", "tall")
  g.entities.append(obstacle)
  g._process(0.08)
  if i + 1 < streak:
   for j in range(15): g._process(0.016)
 assert(g.near_miss_streak == streak and g.risk_bonus == streak * 15)
 for n in range(249): g._process(0.016)
 g.toggle_pause()
 g.panel.modulate.a = 1.0
 var paused_at: float = g.elapsed
 g._process(0.08)
 var left: float = 4.0 - (g.elapsed - g.near_miss_last)
 assert(g.paused and paused_at == g.elapsed and is_equal_approx(left, 0.016))
 print("NEAR MISS x",streak, " remaining ",left," cue ",g.pause_near_miss_line().strip_edges())
 if args[0] == "after": assert("<0.1s" in g.message.text)
 for n in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2105-near-miss-%s-x%d.png" % [args[0],streak]) == OK)
 g.toggle_pause()
 g._process(0.020)
 assert(g.pause_near_miss_line().is_empty())
 assert(g.risk_bonus == streak * 15)
 quit()
