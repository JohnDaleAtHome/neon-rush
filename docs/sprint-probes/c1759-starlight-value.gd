extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.sound = false
 g.options.light = true
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.set_process(false)
 g.begin_finale()
 var star = null
 for i in range(120):
  g._process(1.0 / 60.0)
  for item in g.entities:
   if item.get_meta("kind") == "star":
    star = item
    break
  if star != null: break
 assert(star != null and g.starlight_points() == 0)
 star.position = Vector3(g.player.position.x, 1.0, -0.5)
 g._process(1.0 / 60.0)
 assert(g.finale_stars == 1 and g.starlight_points() == 10)
 assert(g.status_label.text == "+10 STARLIGHT", g.status_label.text)
 assert(g.progress_label.text == "1 STAR CAUGHT · +10 PTS", g.progress_label.text)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 var help_step := body.text.split("\n")[4]
 assert(("+10 bonus points each" in help_step) == (args[1] == "after"))
 sc.scroll_vertical = int(sc.get_v_scroll_bar().max_value)
 for i in range(6): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("VERIFIED one star awards 10, confirmed by the live HUD and tally")
 quit()
