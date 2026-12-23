extends SceneTree
func _init(): call_deferred("run")
func attempt(g, early: bool) -> void:
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 for i in range(60): g._process(1.0 / 60)
 g.guard = 0.0
 g.banner_time = 0.0
 g.story_line_time = 0.0
 var initial_hearts: int = g.hearts
 var block = g.box(Vector3(1.4, 0.7, 1.2), Vector3(0, 0.35, -3.1), Color.WHITE)
 block.set_meta("kind", "low")
 block.set_meta("lane", 1)
 g.entities.append(block)
 if not early: g.input_action(0)
 var cleared := false
 for i in range(35):
  g._process(1.0 / 60)
  if g.status_label.text == "+20 JUMP CLEAR":
   cleared = true
   break
 if early:
  assert(not cleared and g.hearts == initial_hearts - 1 and g.last_hit_kind == "low")
 else:
  assert(cleared and g.hearts == initial_hearts and g.jump_bonus == 20)
func run() -> void:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.light = true
 g.options.motion_system = false
 g.options.motion = false
 g.options.buttons = args[0].contains("320x568")
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 attempt(g, true)
 attempt(g, false)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(13) as Label
 assert(list.get_child(12).text == "READ THE TRACK")
 assert(("When a low block nears, tap JUMP" in body.text) == (args[1] == "after"))
 sc.scroll_vertical = maxi(0, int(list.get_child(12).position.y) - 4)
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED timed jump over a low block saves a heart and awards +20 JUMP CLEAR; staying grounded costs one heart")
 quit()
