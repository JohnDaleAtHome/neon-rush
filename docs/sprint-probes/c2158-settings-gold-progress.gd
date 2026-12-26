extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 g.gold_unlocked = false
 g.options.gold = false
 g.mode = "normal" if args[1] == "portrait" else "chase"
 g.start_level()
 g.distance = 239.8 if args[1] == "portrait" else 269.0
 g.collected = 9
 g.update_hud()
 g.toggle_pause()
 assert(g.running and g.paused and not g.gold_unlocked)
 g.open_settings()
 var scroll := g.popup_stack.back().get_child(0) as ScrollContainer
 var list := scroll.get_child(0) as VBoxContainer
 for i in range(8): await process_frame
 var gold := list.get_children().filter(func(c): return c is CheckButton and c.text == "Gold accents (locked)")[0] as CheckButton
 var hint := list.get_child(gold.get_index() + 1) as Label
 var progress := "This run: 11m and 1 treat to go." if args[1] == "portrait" else "This run: 1 treat to go."
 var modes := "Modes: CHILL, CLASSIC, RUSH or CHASE."
 assert(gold.disabled and not gold.button_pressed and (progress if after else modes) in hint.text)
 assert((modes in hint.text) != after and "250m and collect 10 treats" in hint.text)
 scroll.scroll_vertical = int(gold.position.y) - 35
 for i in range(8): await process_frame
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()))
 assert(g.running and g.paused and g.collected == 9 and not g.gold_unlocked)
 print("Gold settings: ", hint.text.replace("\n", " | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2158-settings-gold-progress-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
