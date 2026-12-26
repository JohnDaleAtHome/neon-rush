extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.gold_unlocked = true
 g.options.gold = false
 g.options.color = "mint"
 g.options.shape = "rabbit"
 g.open_settings()
 var list = g.overlay_root.get_child(-1).get_child(0).get_child(0)
 var picker: OptionButton
 for child in list.get_children():
  if child is OptionButton and child.get_item_text(0) == "Runner: Moon Rabbit": picker = child
 assert(picker != null)
 var gold: CheckButton
 var tint: OptionButton
 for child in list.get_children():
  if child is CheckButton and child.text == "Gold accents": gold = child
  if child is OptionButton and child.get_item_text(0) == "Runner tint: pink": tint = child
 assert(gold != null and tint != null and tint.selected == 1)
 for i in range(tint.item_count):
  var icon := tint.get_item_icon(i)
  assert(icon != null and icon.get_size() == Vector2(16, 16))
  assert(icon.get_image().get_pixel(8, 8).is_equal_approx(Color(["e7a3ba", "9ed6af", "ba9cdd"][i])))
 var note: Label = list.get_node("GoldTintNote")
 assert(not note.visible)
 gold.button_pressed = true
 assert(not note.visible)
 picker.item_selected.emit(1)
 assert(note.visible and "Your tint stays selected under Gold." in note.text and "Turn off Gold accents to see it." in note.text)
 tint.item_selected.emit(2)
 assert(note.visible and g.options.color == "violet")
 assert(g.runner_variant.material_override.albedo_color.is_equal_approx(Color("ffdc78")))
 picker.item_selected.emit(2)
 assert(note.visible)
 gold.button_pressed = false
 assert(not note.visible and g.runner_variant.material_override.albedo_color.is_equal_approx(Color("ba9cdd")))
 gold.button_pressed = true
 picker.item_selected.emit(0)
 assert(not note.visible and g.options.gold and g.options.color == "violet")
 picker.item_selected.emit(1)
 assert(g.options.shape == "sphere" and g.runner_variant.visible)
 picker.item_selected.emit(2)
 assert(g.options.shape == "diamond" and g.runner_variant.visible)
 for shape in ["rabbit","sphere","diamond"]:
  g.options.shape = shape
  g.apply_options()
  assert(g.bunny.visible == (shape == "rabbit"))
  assert(g.runner_variant.visible == (shape != "rabbit"))
  assert(g.validated_options({"shape":shape}).shape == shape)
  if shape == "sphere": assert(g.runner_variant.mesh is SphereMesh)
  if shape == "diamond": assert(g.runner_variant.mesh is ArrayMesh)
 assert(g.validated_options({"shape":"bad"}).is_empty())
 assert(g.mapped_legacy_options({"runnerShape":"cube"}).shape == "rabbit")
 assert(g.mapped_legacy_options({"runnerShape":"sphere"}).shape == "sphere")
 assert(g.mapped_legacy_options({"runnerShape":"diamond"}).shape == "diamond")
 assert(g.mapped_legacy_options({"runnerShape":"bad"}).is_empty())
 g.options.shape = "rabbit"
 g.save_options()
 print("PASS rabbit default, sphere/diamond visuals, validated settings and legacy mapping")
 quit()
