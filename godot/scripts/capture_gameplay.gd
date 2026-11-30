extends SceneTree
## W12: gameplay rear-view capture. args: <out.png> <level_idx> <frames> [shadow_gap]
func _init():call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var scene=load("res://scenes/main.tscn").instantiate()
 root.add_child(scene)
 for i in range(6):await process_frame
 scene.mode="story"
 scene.level=int(args[1])
 scene.start_level()
 if args.size()>3:scene.shadow_gap=float(args[3])
 for i in range(int(args[2])):
  scene.hearts=99
  await process_frame
 get_root().get_texture().get_image().save_png(args[0])
 quit()
