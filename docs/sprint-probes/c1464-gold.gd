extends SceneTree
func _init(): call_deferred("run")
func find_control(n, label: String):
 if n is CheckButton and n.text == label: return n
 if n is OptionButton and n.get_item_text(0) == label: return n
 for c in n.get_children():
  var result = find_control(c, label)
  if result != null: return result
 return null
func bunny_materials(n, found: Dictionary):
 if n is MeshInstance3D and n.mesh != null:
  for i in range(n.get_surface_override_material_count()):
   var src = n.mesh.surface_get_material(i)
   if src == null or str(src.resource_name) not in ["Bunny_Secondary", "Eye_White"]: continue
   var m = n.get_surface_override_material(i)
   if not found.has(str(src.resource_name)): found[str(src.resource_name)] = []
   found[str(src.resource_name)].append((m if m != null else src).albedo_color.to_html(false))
 for c in n.get_children(): bunny_materials(c, found)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(5): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.gold_unlocked = true
 g.open_settings()
 var popup = g.popup_stack.back()
 var tints = find_control(popup, "Runner tint: pink")
 var gold = find_control(popup, "Gold accents")
 var shapes = find_control(popup, "Runner: Moon Rabbit")
 assert(tints != null and gold != null and shapes != null)
 tints.item_selected.emit(1)
 var rabbit_colors: Array[Dictionary] = []
 var alt_colors := []
 for shape in [0,1,2]:
  shapes.item_selected.emit(shape)
  var readings: Array[String] = []
  for b in [false,true,false]:
   gold.toggled.emit(b)
   if shape == 0:
    var found := {}
    bunny_materials(g.bunny, found)
    rabbit_colors.append(found)
   else: readings.append(g.runner_variant.material_override.albedo_color.to_html(false))
  if shape != 0: alt_colors.append(readings)
 print("GOLD SETTINGS rabbit=", rabbit_colors, " variants=", alt_colors, " stored=", g.options.color)
 var ok: bool = rabbit_colors[0] == rabbit_colors[2] and rabbit_colors[1].get("Eye_White",[]).has("ffdc78") and not rabbit_colors[0].get("Eye_White",[]).has("ffdc78") and rabbit_colors[1].get("Bunny_Secondary",[]) == rabbit_colors[0].get("Bunny_Secondary",[]) and rabbit_colors[1].get("Bunny_Secondary",[]).has("9ed6af") and alt_colors == [["9ed6af","ffdc78","9ed6af"],["9ed6af","ffdc78","9ed6af"]] and g.options.color == "mint"
 quit(0 if ok else 1)
