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
 g.toggle_pause()
 assert(g.paused and g.finale)
 g.request_discard("menu")
 var seconds_left: int = g.starlight_seconds_left()
 assert(g.action.text == "KEEP RUN", g.action.text)
 assert("Keep Run: %ds to Reunion." % seconds_left in g.message.text)
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body := list.get_child(17) as Label
 assert(list.get_child(16).text == "GUARDIAN FIGHTS")
 var help_step := body.text.split("\n")[5]
 assert((g.action.text in help_step) == (args[1] == "after"))
 sc.scroll_vertical = int(sc.get_v_scroll_bar().max_value)
 for i in range(6): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 g.on_action()
 assert(not g.paused and g.running and g.finale)
 for tick in range(330):
  if not g.finale: break
  g._process(1.0 / 60.0)
 assert(not g.finale and g.action.text == "NEW JOURNEY", g.action.text)
 print("VERIFIED KEEP RUN resumes Starlight and reaches the Story ending")
 quit()
