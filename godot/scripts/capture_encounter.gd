extends SceneTree
## W13: kindness-encounter capture. args: <out.png> <which> [frames]
func _init():call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var scene=load("res://scenes/main.tscn").instantiate()
 root.add_child(scene)
 for i in range(6):await process_frame
 scene.mode="story"
 scene.level=int(args[1])
 scene.start_level()
 scene.hearts=99
 # Mirror the real staging: the beat stops the run before the encounter, so no new hazards/cues spawn during the shot.
 scene.running=false
 scene.show_story_encounter(int(args[1]))
 var frames=40
 if args.size()>2:frames=int(args[2])
 for i in range(frames):
  scene.hearts=99
  await process_frame
 get_root().get_texture().get_image().save_png(args[0])
 quit()
