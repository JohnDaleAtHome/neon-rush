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
 for late in [true, false]:
  g.mode = "story"
  g.level = 5
  g.pieces = g.PIECES.duplicate()
  g.start_level()
  g.stop_audio()
  g.spawn_time = 999.0
  g.boss_clock = 2.5
  g._process(0.01)
  if late:
   g.boss_clock = 4.76
   g._process(0.01)
  g.lane = g.boss_lane
  g.player.position.x = g.LANES[g.lane]
  g.boss.position.x = g.player.position.x
  g.update_hud()
  assert(g.last_open and g.progress_label.text == "SHIELD OPEN · FIRE NOW (F)")
  var hp_before: int = g.boss_hp
  g.fire_time = 0.0
  var key := InputEventKey.new()
  key.keycode = KEY_F
  key.pressed = true
  g._unhandled_key_input(key)
  assert(g.entities.back().get_meta("kind") == "shot")
  for i in range(18): g._process(1.0 / 60.0)
  assert(g.boss_hp == (hp_before if late else hp_before - 1))
  assert(g.last_open != late and g.boss_hits == (0 if late else 1))
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 var step := body.text.split("\n")[0]
 assert(("The shot must reach the Guardian before the shield closes." in step) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int((list.get_child(16) as Label).position.y) - 5)
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED the same aligned F shot hits in the middle of the opening and misses when the shield closes before it arrives")
 quit()
