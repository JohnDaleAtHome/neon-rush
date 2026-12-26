extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var story := args[1] == "portrait"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.buttons = story
 g.mode = "story" if story else "mission"
 g.level = 5 if story else 0
 if story: g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.apply_options()
 g.spawn_time = 999.0
 if not story:
  g.mission_phase = 1
  g.mission_time = 17.98
  g._process(0.03)
  assert(g.mission_phase == 2)
 g.boss_hp = 1
 g.boss_clock = 2.5
 g._process(0.01)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.boss.position.x = g.player.position.x
 g.input_action(3)
 for i in range(18): g._process(1.0 / 60.0)
 assert(g.finale and g.boss_hp == 0 and "SAFE TO MISS" in g.progress_label.text)
 for i in range(75):
  if g.entities.any(func(item): return item.get_meta("kind") == "star"): break
  g._process(1.0 / 60.0)
 var star = g.entities.filter(func(item): return item.get_meta("kind") == "star")[0]
 star.position = Vector3(g.player.position.x, 1.0, -0.5)
 var hearts: int = g.hearts
 g._process(1.0 / 60.0)
 assert(g.finale_stars == 1 and g.progress_label.text == "1 STAR CAUGHT · +10 PTS")
 var left: int = g.starlight_seconds_left()
 var banner := ("STARLIGHT · %ds LEFT" if left <= 3 else "THE SKY CLEARS · %ds LEFT") % left
 var steering := "LEFT/RIGHT" if story else "SWIPE/← →"
 assert(g.message.text == (banner + " · " + steering if after else banner), g.message.text)
 print("Starlight steering: ", g.message.text.replace("\n", " / "), "; ", g.progress_label.text)
 for i in range(6): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2186-starlight-live-steering-%s-%s.png" % [args[0], args[1]]) == OK)
 for i in range(360):
  if not g.finale: break
  for item in g.entities:
   if item.get_meta("kind") == "star": item.position.x = g.player.position.x + 10.0
  g._process(1.0 / 60.0)
 assert(not g.running and g.finale_stars == 1 and g.hearts == hearts)
 assert(g.stats.story.reunions == 1 if story else g.stats.mission.completions == 1)
 print("Starlight finish: same one star, +10 pts, no lost hearts and one completion.")
 quit()
