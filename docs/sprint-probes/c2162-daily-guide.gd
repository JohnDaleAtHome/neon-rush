extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 var initial := [g.running, g.paused, g.stats.duplicate(true)]
 var list: VBoxContainer = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(6): await process_frame
 var jump := list.get_child(2) as OptionButton
 var daily := -1
 var modes := -1
 for i in range(jump.item_count):
  if jump.get_item_text(i) == "DAILY RITUAL": daily = i
  if jump.get_item_text(i) == "MODES AND GOALS": modes = i
 assert((daily > 0) == after and modes > 0)
 var section := daily if after else modes
 var title := jump.get_item_text(section)
 jump.select(section)
 jump.item_selected.emit(section)
 for i in range(6): await process_frame
 var heading := list.get_children().filter(func(c): return c is Label and c.text == title)[0] as Label
 var body := list.get_child(heading.get_index() + 1) as Label
 var scroll := list.get_parent() as ScrollContainer
 assert(heading.has_focus() and jump.selected == 0 and scroll.get_global_rect().encloses(heading.get_global_rect()))
 assert(("Reach 300m to clear it." in body.text.get_slice("\n", 0)) == after)
 assert("One hit ends the run." in body.text and "A same-day replay keeps your clear and streak" in body.text)
 assert([g.running, g.paused, g.stats] == initial)
 print("Daily guide: ", heading.text, " / ", body.text.get_slice("\n", 0))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2162-daily-guide-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
