extends SceneTree
const FRAME := 0.016
func _init(): call_deferred("run")
func touch(pressed: bool, at: Vector2):
 var event := InputEventScreenTouch.new()
 event.index = 4
 event.position = at
 event.pressed = pressed
 root.push_input(event)
func prepare(g):
 g.start_level()
 g.spawn_time = 999.0
 for i in range(42): g._process(FRAME)
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = false
 g.options.tap = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 2
 prepare(g)
 var start := root.get_visible_rect().size * Vector2(0.5, 0.52)
 assert(g.tap_in_play_area(start))
 touch(true, start)
 assert(g.touch_active)
 g.pause_button.pressed.emit()
 assert(g.paused)
 await process_frame
 g.action.pressed.emit()
 assert(g.running and not g.paused)
 touch(false, start)
 print("PAUSE-TOUCH stale release velocity=", g.velocity)
 assert(g.velocity == (9.0 if args[0] == "before" else 0.0))
 for i in range(8): g._process(FRAME)
 print("PAUSE-TOUCH height after 128ms=", g.height)
 if args[0] == "after": assert(is_zero_approx(g.height))
 for i in range(5): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2115-pause-touch-%s-%s.png" % [args[0],args[1]]) == OK)
 prepare(g)
 touch(true, start)
 touch(false, start)
 assert(g.velocity == 9.0, "new taps still jump")
 quit()
