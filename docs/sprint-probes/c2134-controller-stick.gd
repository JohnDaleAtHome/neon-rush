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
 assert(root.get_texture().get_image().save_png("/downloads/c2134-stick-%s-%s-%s.png" % [args[0],args[1],state]) == OK)
func tilt(value: float, axis := JOY_AXIS_LEFT_X):
 var event := InputEventJoypadMotion.new()
 event.axis = axis
 event.axis_value = value
 root.push_input(event)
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
 await take_shot(args, "center")
 tilt(0.3)
 tilt(-0.2)
 tilt(0.85, JOY_AXIS_LEFT_Y)
 assert(g.lane == 1 and g.velocity == 0.0 and g.slide_time == 0.0)
 tilt(-0.8)
 for i in range(20): g._process(FRAME)
 print("Stick motion: lane=", g.lane, " x=", g.player.position.x, " jump focused=", jump.has_focus())
 assert(g.lane == (0 if after else 1))
 if after: assert(jump.has_focus())
 await take_shot(args, "left")
 tilt(0.8)
 assert(g.lane == (0 if after else 1))
 tilt(0.0)
 tilt(0.82)
 tilt(0.94)
 tilt(0.66)
 assert(g.lane == 1)
 tilt(0.0)
 tap(JOY_BUTTON_START)
 assert(g.paused)
 tilt(0.9)
 assert(g.lane == 1)
 tap(JOY_BUTTON_START)
 assert(not g.paused)
 tilt(0.95)
 assert(g.lane == 1)
 tilt(0.0)
 g.options.buttons = false
 g.refresh_touch_controls()
 tilt(0.8)
 assert(g.lane == (2 if after else 1))
 print("Stick motion: fresh tilt after pause moves to lane=", g.lane)
 g.open_settings()
 var guide = load("res://scripts/visuals/how_to_play.gd")
 guide.open(g)
 await take_shot(args, "guide")
 quit()
