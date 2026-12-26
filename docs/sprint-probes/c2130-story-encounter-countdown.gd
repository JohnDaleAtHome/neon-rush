extends SceneTree
func _init(): call_deferred("run")
func shot(args, state):
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2130-encounter-countdown-%s-%s-%s.png" % [args[0],args[1],state]) == OK)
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
 var encounters := ["", "lift the lantern", "help the firefly", "meet the turtle", "offer a mochi"]
 var buttons := ["", "LIFT SILVER LANTERN", "HELP THE FIREFLY", "SPEAK KINDLY TO THE TURTLE", "OFFER A MOCHI"]
 for chapter in [1, 2, 3, 4]:
  g.mode = "story"
  g.level = chapter
  g.pieces = g.PIECES.slice(0, chapter)
  g.start_level()
  g.spawn_time = 999.0
  g.elapsed = 10.25
  g.shadow_gap = 10.0
  g.update_hud()
  g.toggle_pause()
  var target: String = encounters[chapter] if after else g.PIECES[chapter]
  var line := "%ds to %s" % [ceili(g.STORY_DURATIONS[chapter] - 10.25), target]
  assert(line in g.message.text)
  print("Countdown: chapter=", chapter, " ", line)
  if chapter == 2: await shot(args, "pause")
  g.request_discard("restart")
  assert(("Keep Run: " + line + ".") in g.message.text)
  if chapter == 3: await shot(args, "confirmation")
  g.on_action()
  assert(g.pieces.size() == chapter and g.elapsed == 10.25)
  g.elapsed = g.STORY_DURATIONS[chapter] - 0.03
  g._process(0.04)
  assert(g.pending_advance and g.action.text == buttons[chapter] and g.pieces.size() == chapter)
  print("Countdown end: ", g.action.text, " saved pieces still ", g.pieces.size())
 quit()
