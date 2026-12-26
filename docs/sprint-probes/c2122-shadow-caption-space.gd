extends SceneTree
func _init(): call_deferred("run")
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
 g.level = 4
 g.pieces = g.PIECES.slice(0,4)
 g.start_level()
 g.spawn_time = 999.0
 g.elapsed = 27.99
 g.shadow_gap = 3.2
 g._process(0.02)
 assert(g.pending_advance and g.action.text == "OFFER A MOCHI")
 for i in range(4): await process_frame
 var label: Label3D = g.story_props[1]
 var screen: Vector2 = root.get_visible_rect().size
 var screen_label: Vector2 = g.camera.unproject_position(label.global_position)
 var action_y: float = g.action.get_global_rect().position.y
 print("Caption pixels: viewport=",screen," label=",screen_label," button_y=",action_y," message_y=",g.message.position.y," message_height=",g.banner_text_height())
 if screen.x / screen.y > 1.4 and screen.y < 600 and after:
  assert(screen_label.y > g.message.position.y + g.banner_text_height() + 10.0)
  assert(screen_label.y < action_y - 12.0)
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2122-shadow-caption-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
