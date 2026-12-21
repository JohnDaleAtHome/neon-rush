extends SceneTree
func _init(): call_deferred("run")
func shot(path: String) -> void:
 assert(root.get_viewport().get_texture().get_image().save_png(path) == OK)
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 var args := OS.get_cmdline_user_args()
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = args[1] == "normal"
 g.mode = args[1]
 g.start_level()
 g.spawn_time = 999
 g.stop_audio()
 var block = g.box(Vector3(1.0, 0.85, 0.4), Vector3(g.LANES[g.lane], 0.5, -4.7), Color("75696f"))
 block.set_meta("kind", "low")
 g.entities.append(block)
 g.input_action(0)
 for i in range(65):
  g._process(0.01)
  if g.jump_bonus > 0: break
 assert(g.running and g.jump_bonus == 20 and g.collected == 0 and g.hearts == 3)
 var hint: String = g.status_label.text
 assert(hint == "+20 JUMP CLEAR", hint)
 assert(hint in load("res://scripts/visuals/how_to_play.gd").SECTIONS[5][1])
 for i in range(4): await process_frame
 shot(args[0])
 print("LIVE ", g.mode, " | ", hint, " | height ", g.height, " | hearts ", g.hearts)
 quit()
