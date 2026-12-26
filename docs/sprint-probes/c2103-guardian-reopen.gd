extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 var args := OS.get_cmdline_user_args()
 var story := args[1] == "story"
 g.options.buttons = story
 g.mode = "story" if story else "mission"
 g.level = 5 if story else 0
 if story: g.pieces = g.PIECES.duplicate()
 g.start_level()
 if not story:
  g.mission_cores = 6
  g._process(0.016)
  g.mission_time = g.FROST_CROSSING_SECONDS - 0.01
  g._process(0.016)
  assert(g.mission_phase == 2)
 g.spawn_time = 999.0
 g.boss_clock = 2.51
 g._process(0.01)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 for i in range(2):
  g.fire_time = 0.0
  g.input_action(3)
  for j in range(18): g._process(1.0/60.0)
 assert(g.boss_hits == 2 and g.boss_hp == (1 if story else 2))
 assert(g.last_open and not g.guardian_bolt_approaching() and g.eclipse_ring_event == "none")
 g.toggle_pause()
 g.panel.modulate.a = 1.0
 var paused_clock: float = g.boss_clock
 var summary: String = g.message.text
 g._process(0.5)
 assert(paused_clock == g.boss_clock and g.message.text == summary)
 for i in range(8): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2103-reopen-%s-%s.png" % [args[0], args[1]]) == OK)
 g.toggle_pause()
 var saw_closed := false
 for i in range(300):
  g._process(1.0/60.0)
  if not g.last_open: saw_closed = true
  if saw_closed and g.last_open: break
 var elapsed: float = g.boss_clock - paused_clock
 assert(g.last_open and saw_closed and g.boss_hits == 0)
 if args[0] == "after":
  var shown := float(summary.get_slice("Next opening in ", 1).get_slice("s", 0))
  assert(shown > 0.0 and shown >= elapsed - 1.0/60.0 and shown - elapsed < 0.101)
 print("REOPEN ", args[1], ": ", summary.replace("\n", " | "), "; measured ", elapsed, "s")
 quit()
