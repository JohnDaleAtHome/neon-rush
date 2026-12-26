extends SceneTree
const FRAME := 1.0 / 60.0
func _init(): call_deferred("run")
func pad(button: JoyButton, pressed := true):
 var event := InputEventJoypadButton.new()
 event.button_index = button
 event.pressed = pressed
 root.push_input(event)
func tap(button: JoyButton):
 pad(button)
 pad(button, false)
func take_shot(args, state):
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2124-controller-%s-%s-%s.png" % [args[0],args[1],state]) == OK)
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.banner_time = 0.002
 g._process(0.02)
 var jump: Button = g.controls.get_child(1)
 jump.grab_focus()
 assert(jump.has_focus() and g.lane == 1)
 pad(JOY_BUTTON_DPAD_RIGHT, false)
 assert(g.lane == 1)
 tap(JOY_BUTTON_DPAD_RIGHT)
 assert((g.lane == 2 and jump.has_focus()) if after else (g.lane == 1 and not jump.has_focus()))
 for i in range(20): g._process(FRAME)
 print("D-pad Right: lane=",g.lane," x=",g.player.position.x," focus=",root.gui_get_focus_owner().text)
 await take_shot(args, "run")
 tap(JOY_BUTTON_DPAD_DOWN)
 assert((g.slide_time > 0.0) == after)
 tap(JOY_BUTTON_DPAD_UP)
 assert((g.velocity > 0.0) == after)
 print("D-pad Down/Up: slide=",g.slide_time," jump velocity=",g.velocity)
 tap(JOY_BUTTON_START)
 assert(g.paused == after)
 if after:
  assert(g.action.has_focus())
  tap(JOY_BUTTON_DPAD_LEFT)
  assert(g.lane == 2)
  g.action.grab_focus()
  tap(JOY_BUTTON_A)
  assert(not g.paused)
  g.options.buttons = false
  g.refresh_touch_controls()
  assert(not g.controls.visible)
  tap(JOY_BUTTON_DPAD_LEFT)
  assert(g.lane == 1)
 g.mode = "mission"
 g.start_level()
 g.spawn_time = 999.0
 g.mission_cores = 6
 g._process(FRAME)
 for i in range(1081): g._process(FRAME)
 assert(g.mission_phase == 2)
 for i in range(150):
  g._process(FRAME)
  if g.last_open: break
 assert(g.last_open and g.boss_lane == 0)
 if not after: g.input_action(-1)
 else: tap(JOY_BUTTON_DPAD_LEFT)
 assert(g.lane == 0)
 for i in range(18): g._process(FRAME)
 assert(g.guardian_shot_lined_up())
 var hp: int = g.boss_hp
 tap(JOY_BUTTON_X)
 for i in range(22): g._process(FRAME)
 print("West face hit: ",hp," -> ",g.boss_hp)
 assert(g.boss_hp == (hp - 1 if after else hp))
 g.return_menu()
 g.open_settings()
 var guide = load("res://scripts/visuals/how_to_play.gd")
 guide.open(g)
 await take_shot(args, "guide")
 quit()
