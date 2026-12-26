extends SceneTree
func _init(): call_deferred("run")
func key(code: Key, repeat := false):
 var down := InputEventKey.new()
 down.keycode = code
 down.pressed = true
 down.echo = repeat
 root.push_input(down)
 var up := InputEventKey.new()
 up.keycode = code
 up.pressed = false
 root.push_input(up)
func shot(args):
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2123-live-arrow-%s-%s.png" % [args[0],args[1]]) == OK)
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.banner_time = 0.002
 g._process(0.02)
 var jump: Button = g.controls.get_child(1)
 jump.grab_focus()
 assert(root.gui_get_focus_owner() == jump and g.lane == 1)
 key(KEY_RIGHT)
 print("Right: lane=",g.lane, " focus=",root.gui_get_focus_owner().text)
 assert((g.lane == 2 and root.gui_get_focus_owner() == jump) if after else (g.lane == 1 and root.gui_get_focus_owner() != jump))
 if after:
  key(KEY_LEFT,true)
  assert(g.lane == 2 and root.gui_get_focus_owner() == jump)
 for i in range(20): g._process(1.0 / 60.0)
 print("Lane position: ", g.player.position.x)
 await shot(args)
 if after:
  g.pause_button.grab_focus()
  key(KEY_SPACE)
  assert(g.running and not g.paused and g.velocity > 0.0)
  key(KEY_ENTER)
  assert(g.paused and g.action.has_focus())
  key(KEY_ENTER)
  assert(not g.paused)
 quit()
