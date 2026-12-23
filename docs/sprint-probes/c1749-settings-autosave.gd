extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 if args[1] == "pause":
  g.mode = "normal"
  g.start_level()
  g.toggle_pause()
 g.open_settings()
 var scroll: ScrollContainer = g.overlay_root.get_child(-1).get_child(0)
 var list = scroll.get_child(0)
 for i in range(8): await process_frame
 var hint: Label
 var guide: CheckButton
 for child in list.get_children():
  if child is Label and "Run-start hints" in child.text: hint = child
  if child is CheckButton and child.text == "Show lane dividers": guide = child
 assert(hint != null and guide != null)
 assert(hint.text.begins_with("Settings save") == (args[2] == "after"))
 assert(scroll.get_global_rect().encloses(hint.get_global_rect()))
 print("STATUS ", hint.text.replace("\n", " | "), " height=", hint.size.y)
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 for state in [false, true]:
  guide.button_pressed = state
  var saved = JSON.parse_string(FileAccess.get_file_as_string("user://options.json"))
  assert(saved is Dictionary and saved.guides == state)
  print("VERIFIED saved before leaving Settings: guides=", saved.guides)
 quit()
