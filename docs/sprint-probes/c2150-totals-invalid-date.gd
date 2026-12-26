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
 assert(g.apply_stats_data({"records":{"normal":{"runs":3,"best":211}},"history":[],"totals":{"runs":3,"distance":171,"treats":4,"seconds":30,"since":"2026-02-29"}}))
 g.open_stats()
 for i in range(6): await process_frame
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 var totals := list.get_children().filter(func(c): return c is Label and "3 recorded attempts" in c.text)[0] as Label
 var scope := totals.text.get_slice("\n", 0)
 assert(scope == ("Tracking start date unavailable" if after else "Totals tracked since Feb 29, 2026"))
 assert("171m" in totals.text and "Run time: 30s" in totals.text)
 assert(g.totals.since == "2026-02-29")
 print("Totals date: ", scope, " / ", totals.text.get_slice("\n", 1))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2150-totals-invalid-date-%s-%s.png" % [args[0], args[1]]) == OK)
 quit()
