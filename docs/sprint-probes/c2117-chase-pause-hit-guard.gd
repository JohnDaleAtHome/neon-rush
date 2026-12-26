extends SceneTree
const FRAME := 0.016
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 for i in range(25): g._process(FRAME)
 var block = g.box(Vector3(1.4,2.5,1.2), Vector3(g.player.position.x, 1.25, -0.8), g.hazard_color("tall"))
 block.set_meta("kind", "tall")
 block.set_meta("lane", g.lane)
 g.entities.append(block)
 g._process(FRAME)
 assert(g.hearts == 2 and g.guard > 0.0)
 g.pause_button.pressed.emit()
 var guard_at := float(g.guard)
 var gap_at := float(g.shadow_gap)
 for i in range(31): g._process(FRAME)
 var indicated: bool = "Hit protection: 1.2s · Doesn't stop Shadow." in g.message.text
 print("CHASE GUARD: indicated=", indicated, " guard=", g.guard, " gap=", g.shadow_gap)
 assert(indicated == (args[0] == "after") and g.guard == guard_at and g.shadow_gap == gap_at and g.hearts == 2)
 for i in range(5): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2117-chase-guard-%s-%s.png" % [args[0],args[1]]) == OK)
 g.action.pressed.emit()
 for i in range(80): g._process(FRAME)
 assert(g.guard == 0 and g.hearts == 2)
 g.pause_button.pressed.emit()
 assert(not "Hit protection" in g.message.text)
 quit()
