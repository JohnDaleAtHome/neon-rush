extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = false
 g.options.buttons = args[0].contains("320x568")
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.stop_audio()
 g.spawn_time = 999.0
 g.boss_clock = 2.5
 g._process(0.01)
 var hp_before: int = g.boss_hp
 g.lane = (g.boss_lane + 1) % 3
 g.player.position.x = g.LANES[g.lane]
 g.fire_time = 0.0
 g.input_action(3)
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 for i in range(18): g._process(1.0 / 60.0)
 assert(g.boss_hp == hp_before and g.status_label.text == "Missed - lined up now")
 assert(g.progress_label.text == "SHIELD OPEN · FIRE NOW (F)")
 g.fire_time = 0.0
 g.input_action(3)
 for i in range(18): g._process(1.0 / 60.0)
 assert(g.boss_hp == hp_before - 1 and g.boss_hits == 1)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 var steps := body.text.split("\n")
 var separate_tips := false
 for i in range(steps.size() - 2):
  if steps[i].begins_with("FINAL HIT:") and steps[i + 1].is_empty() and steps[i + 2].begins_with("MISSED SHOT:"):
   separate_tips = true
 assert(separate_tips == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int((list.get_child(16) as Label).position.y) - 5)
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED shot launched out of lane misses despite lining up before impact; next aligned shot lands at FIRE NOW")
 quit()
