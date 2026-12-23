extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.options.light = true
 g.options.color = "mint"
 g.gold_unlocked = true
 g.options.gold = true
 g.options.shape = args[1]
 g.apply_options()
 g.open_settings()
 var scroll: ScrollContainer = g.overlay_root.get_child(-1).get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var gold: CheckButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Gold accents": gold = child
 assert(gold != null and gold.button_pressed)
 var hint: Label = list.get_child(gold.get_index() + 1)
 scroll.scroll_vertical = int(gold.position.y) - 85
 for i in range(8): await process_frame
 assert(hint.text.begins_with("Moon Rabbit:") == (args[2] == "after"), hint.text)
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()), str(hint.get_global_rect()))
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 var surfaces := {"Eye_White": 0, "Bunny_Secondary": 0}
 for node in g.bunny.find_children("*", "MeshInstance3D", true, false):
  for idx in range(node.get_surface_override_material_count()):
   var source = node.mesh.surface_get_material(idx)
   if source != null and source.resource_name in surfaces:
    var wanted := Color("ffdc78") if source.resource_name == "Eye_White" else Color("9ed6af")
    assert(node.get_surface_override_material(idx).albedo_color.is_equal_approx(wanted))
    surfaces[source.resource_name] += 1
 assert(surfaces.Eye_White > 0 and surfaces.Bunny_Secondary > 0, str(surfaces))
 for shape in ["sphere", "diamond"]:
  g.options.shape = shape
  g.apply_options()
  assert(g.runner_variant.visible and g.runner_variant.material_override.albedo_color.is_equal_approx(Color("ffdc78")))
 print("STATUS ", hint.text.replace("\n", " | "), " height=", hint.size.y, " eyes and retained tint=", surfaces)
 quit()
