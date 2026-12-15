extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.options.sound = false
 g.options.buttons = true
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.spawn_time = 999.0
 g.hearts = 1
 var saw_live_bolt := false
 for t in range(210):
  g._process(1.0/60.0)
  if g.approaching_guardian_bolt_lane() == 1: saw_live_bolt = true
  if not g.running: break
 if not saw_live_bolt or g.running or g.hearts != 0 or g.last_hit_kind != "bolt" or g.action.text != "RETRY CHECKPOINT" or g.pieces.size() != 5: quit(1); return
 for t in range(30): g._process(1.0/60.0)
 print("STORY BOLT RETRY: frame=",g.elapsed," hearts=",g.hearts," pieces=",g.pieces.size()," action=",g.action.text," result=",g.message.text.replace("\n", " | "))
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
