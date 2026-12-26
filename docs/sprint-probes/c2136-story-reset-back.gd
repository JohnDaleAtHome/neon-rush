extends SceneTree
func _init(): call_deferred("run")
func pad(button: JoyButton, down := true):
 var event := InputEventJoypadButton.new()
 event.button_index = button
 event.pressed = down
 root.push_input(event)
func start():
 pad(JOY_BUTTON_START)
 pad(JOY_BUTTON_START, false)
func shot(args, state):
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2136-story-reset-%s-%s-%s.png" % [args[0],args[1],state]) == OK)
func escape():
 for down in [true, false]:
  var event := InputEventKey.new()
  event.keycode = KEY_ESCAPE
  event.pressed = down
  root.push_input(event)
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.save_checkpoint()
 g.return_menu()
 var saved_menu: String = g.message.text
 for input in ["escape", "east"]:
  g.fresh_button.grab_focus()
  g.fresh_button.pressed.emit()
  assert(g.fresh_button.text == "ERASE STORY SAVE & RESTART?")
  if input == "escape": await shot(args, "confirm")
  if input == "escape": escape()
  else:
   pad(JOY_BUTTON_B)
   pad(JOY_BUTTON_B, false)
  print("Story cancel ", input, ": reset=", g.fresh_button.text, " checkpoint=", g.level, " pieces=", g.pieces.size())
  assert(not g.running and g.level == 5 and g.pieces.size() == 5)
  if after:
   assert(g.message.text == saved_menu and g.fresh_button.text == "NEW STORY JOURNEY" and g.action.has_focus())
  else: assert(g.fresh_button.text == "ERASE STORY SAVE & RESTART?" and g.fresh_button.has_focus())
  await shot(args, input)
  if not after: g.return_menu()
 g.load_checkpoint()
 assert(g.level == 5 and g.pieces.size() == 5)
 g.open_settings()
 var help = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(6): await process_frame
 var jump := help.get_child(2) as OptionButton
 for index in range(1, jump.item_count):
  if jump.get_item_text(index) == "STORY SAVES":
   jump.item_selected.emit(index)
   break
 await shot(args, "guide")
 quit()
