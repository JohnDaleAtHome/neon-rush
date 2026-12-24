extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.reduced_motion = true
 g.options.light = false
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.slice(0,5)
 g.start_level()
 g.spawn_time = 999.0
 g.boss_hp = 2
 g.hearts = 1
 g.guard = 0.0
 g.last_hit_kind = "bolt"
 g.hurt()
 print("CARD=", g.message.text.replace("\n"," | "))
 print("RETRY=", g.action.text)
 var args := OS.get_cmdline_user_args()
 if args.size() > 0:
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
