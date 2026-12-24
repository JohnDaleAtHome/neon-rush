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
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 for n in range(2):
  g.fire_time = 0.0
  g.input_action(3)
  for tick in range(18): g._process(1.0 / 60.0)
 assert(g.boss_hp == 1 and g.progress_label.text == "WAIT FOR OPENING - 1 HIT LEFT")
 g.boss_clock = 4.79
 g._process(0.02)
 assert(not g.last_open)
 g.boss_clock = 7.19
 g._process(0.02)
 assert(g.last_open and g.boss_hits == 0)
 assert(g.progress_label.text.begins_with("FINAL HIT · MOVE "))
 g.lane = g.boss_lane
 g.player.position.x = g.LANES[g.lane]
 g.update_hud()
 assert(g.progress_label.text == "FINAL HIT · FIRE NOW (F)")
 g.fire_time = 0.0
 var key := InputEventKey.new()
 key.keycode = KEY_F
 key.pressed = true
 g._unhandled_key_input(key)
 for tick in range(18): g._process(1.0 / 60.0)
 assert(g.boss_hp == 0 and g.finale)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 var step := body.text.split("\n")[0]
 assert(("At FINAL HIT, one more hit wins the fight" in step) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int((list.get_child(16) as Label).position.y) - 5)
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED two real hits, wait for next opening, FINAL HIT move cue, FINAL HIT fire cue, and real F key starts Story finale")
 quit()
