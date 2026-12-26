extends SceneTree
const FRAME := 0.016
func _init(): call_deferred("run")
func touch(g, pressed: bool, at: Vector2):
 var event := InputEventScreenTouch.new()
 event.position = at
 event.pressed = pressed
 g._input(event)
func drag(g, at: Vector2, from: Vector2):
 var event := InputEventScreenDrag.new()
 event.position = at
 event.relative = at - from
 g._input(event)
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
 var partial := start + Vector2(0, 34)
 assert(g.tap_in_play_area(start) and g.tap_in_play_area(partial))
 touch(g, true, start)
 drag(g, partial, start)
 touch(g, false, partial)
 print("TOUCH partial slide: resulting jump velocity ", g.velocity, " slide ", g.slide_time)
 assert(g.velocity == (9.0 if args[0] == "before" else 0.0) and g.slide_time == 0.0)
 for i in range(8): g._process(FRAME)
 print("TOUCH height after 128ms: ", g.height)
 if args[0] == "after": assert(is_zero_approx(g.height))
 for i in range(5): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2110-touch-%s-%s.png" % [args[0],args[1]]) == OK)
 prepare(g)
 touch(g, true, start)
 drag(g, start + Vector2(5, 4), start)
 touch(g, false, start + Vector2(5, 4))
 assert(g.velocity == 9.0, "a light finger wobble still counts as a tap")
 prepare(g)
 touch(g, true, start)
 drag(g, partial, start)
 drag(g, start + Vector2(0, 66), partial)
 touch(g, false, start + Vector2(0, 66))
 assert(g.slide_time > 0.0 and g.velocity == 0.0, "a longer drag still slides")
 prepare(g)
 touch(g, true, start)
 drag(g, start + Vector2(66, 0), start)
 touch(g, false, start + Vector2(66, 0))
 assert(g.lane == 2 and g.velocity == 0.0, "normal lane swipes still work")
 prepare(g)
 touch(g, true, start)
 drag(g, start + Vector2(0, -66), start)
 touch(g, false, start + Vector2(0, -66))
 assert(g.velocity == 9.0, "normal upward swipes still work")
 quit()
