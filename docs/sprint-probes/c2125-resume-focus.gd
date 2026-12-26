extends SceneTree
func _init(): call_deferred("run")
func key(code: Key):
 for is_down in [true, false]:
  var event := InputEventKey.new()
  event.keycode = code
  event.pressed = is_down
  root.push_input(event)
func focus_text() -> String:
 var focused := root.gui_get_focus_owner()
 return focused.text if focused is Button else "none"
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
 for i in range(30): g._process(1.0 / 60.0)
 var before_distance: float = g.distance
 var slide: Button = g.controls.get_child(2)
 slide.grab_focus()
 key(KEY_P)
 assert(g.paused and g.action.has_focus())
 key(KEY_ENTER)
 assert(not g.paused and g.distance == before_distance)
 print("Pause from SLIDE, then Resume: ",focus_text()," at ",g.distance,"m")
 assert(slide.has_focus() if after else root.gui_get_focus_owner() == null)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2125-resume-focus-%s-%s.png" % [args[0],args[1]]) == OK)
 g.pause_button.grab_focus()
 key(KEY_ENTER)
 assert(g.paused)
 key(KEY_ENTER)
 assert(not g.paused)
 key(KEY_ENTER)
 print("Enter again from the restored Pause button: paused=",g.paused)
 assert(g.paused == after)
 if not g.paused: key(KEY_P)
 key(KEY_ENTER)
 slide.grab_focus()
 key(KEY_P)
 g.options.buttons = false
 g.refresh_touch_controls()
 key(KEY_ENTER)
 assert(not g.paused and not slide.is_visible_in_tree())
 assert(g.pause_button.has_focus() if after else root.gui_get_focus_owner() == null)
 var focused := root.gui_get_focus_owner()
 if focused != null: focused.release_focus()
 g.toggle_pause()
 g.toggle_pause()
 assert(not g.paused and root.gui_get_focus_owner() == null)
 quit()
