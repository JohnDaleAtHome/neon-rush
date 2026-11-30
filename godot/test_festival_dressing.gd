extends SceneTree

func _init(): call_deferred("run")

func banner_count(g) -> int:
 return g.find_children("*", "", true, false).filter(func(n): return n.has_meta("festival_banner")).size()

func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(6): await process_frame
 g.options.light = false

 # meadow builds the festival layer: banner, lantern poles, table, osmanthus
 g.apply_world(0)
 await process_frame
 assert(banner_count(g) == 1, "festival banner present in the meadow")
 assert(g.festival_decor.static_props.size() > 0, "static banner pieces tracked")
 var globes = g.scene_props.filter(func(p): return p is MeshInstance3D and p.mesh is SphereMesh and p.position.y > 2.5 and absf(p.position.x) > 5.0)
 assert(globes.size() >= 8, "lantern globes along the shoulders: %d" % globes.size())

 # another world strips it
 g.apply_world(1)
 await process_frame
 assert(banner_count(g) == 0, "festival banner removed outside the meadow")
 assert(g.festival_decor.static_props.is_empty(), "static pieces freed on world change")

 # light mode strips it too
 g.options.light = true
 g.apply_world(0)
 await process_frame
 assert(banner_count(g) == 0, "light mode builds no festival dressing")
 g.options.light = false

 # menu theme: gold frame + festival ribbon ride the opening card
 g.apply_world(0)
 g.return_menu()
 await process_frame
 assert(g.opening_card.visible, "menu card visible")
 var ribbon = g.opening_card.get_node_or_null("FestivalRibbon")
 assert(ribbon != null and ribbon.text.contains("MOON FESTIVAL"), "festival ribbon on the menu card")
 assert(ribbon.visible == g.opening_card.visible, "ribbon follows card visibility")
 assert(g.message.text.contains("Moon Festival"), "menu copy mentions the festival")

 # banner stays put: it is a start-gate landmark, not a scrolling prop
 var before = g.find_children("*", "", true, false).filter(func(n): return n.has_meta("festival_banner"))[0].position.z
 g.mode = "daily"; g.start_level()
 for i in range(30): await process_frame
 var after = g.find_children("*", "", true, false).filter(func(n): return n.has_meta("festival_banner"))[0].position.z
 assert(before == after, "festival banner does not scroll with the world")

 print("FESTIVAL_DRESSING_TEST_PASS: meadow-only dressing, light-mode strip, menu ribbon, static banner")
 quit()
