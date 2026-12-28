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
 # C2399an: the globes draw as one multi-mesh, so count the instances that sit
 # along the shoulders rather than the nodes that used to hold them.
 var globe_instances := 0
 for b in g.batched_props:
  if not is_instance_valid(b) or b.multimesh == null or String(b.kind) != "lantern_globe": continue
  globe_instances += b.multimesh.instance_count
  for i in range(b.base_z.size()):
   assert(b.base_y[i] > 2.5 and absf(b.base_x[i]) > 5.0, "globe on a shoulder")
 assert(globe_instances >= 8, "lantern globes along the shoulders: %d" % globe_instances)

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
 assert(ribbon.is_visible_in_tree(), "the illustrated menu visibly carries the festival name on its ribbon")

 # banner stays put: it is a start-gate landmark, not a scrolling prop
 var before = g.find_children("*", "", true, false).filter(func(n): return n.has_meta("festival_banner"))[0].position.z
 g.mode = "daily"; g.start_level()
 for i in range(30): await process_frame
 var after = g.find_children("*", "", true, false).filter(func(n): return n.has_meta("festival_banner"))[0].position.z
 assert(before == after, "festival banner does not scroll with the world")

 print("FESTIVAL_DRESSING_TEST_PASS: meadow-only dressing, light-mode strip, menu ribbon, static banner")
 quit()
