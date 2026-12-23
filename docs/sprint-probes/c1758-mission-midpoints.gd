extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "mission"
 g.start_level()
 g.set_process(false)
 g.spawn_time = 999.0
 var mochi_cue := ""
 for index in range(6):
  var orb = g.box(Vector3.ONE, Vector3(0, 1, 0), Color.WHITE)
  orb.set_meta("kind", "orb")
  g.entities.append(orb)
  g._process(0.01)
  assert(g.mission_cores == index + 1)
  if index == 2:
   mochi_cue = g.status_label.text
   assert(mochi_cue == "3 MORE MOCHI TO OPEN THE CROSSING")
 g._process(0.01)
 assert(g.mission_phase == 1)
 g.mission_time = 9.0
 g._process(0.01)
 var frost_cue: String = g.status_label.text
 assert(frost_cue == "HALFWAY TO THE GUARDIAN")
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(11) as Label
 assert(list.get_child(10).text == "MODES AND GOALS")
 var mission := body.text.split("\n")[-2]
 assert((mochi_cue in mission and frost_cue in mission) == (args[1] == "after"))
 var daily := body.text.split("\n")[-1]
 var font := body.get_theme_font("font")
 var text_size := body.get_theme_font_size("font_size")
 var size := Vector2(body.size.x, body.size.y)
 var daily_size := font.get_multiline_string_size(daily, HORIZONTAL_ALIGNMENT_LEFT, size.x, text_size)
 sc.scroll_vertical = maxi(0, int(body.position.y + size.y - daily_size.y - sc.size.y / 2.0 - (70.0 if root.size.x > root.size.y else 35.0)))
 for i in range(6): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED Mission's actual status notices: ", mochi_cue, " / ", frost_cue)
 quit()
