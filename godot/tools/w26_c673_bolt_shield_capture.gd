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
 g.shield = true
 var saw_live_bolt := false
 for t in range(210):
  g._process(1.0/60.0)
  if g.approaching_guardian_bolt_lane() == 1: saw_live_bolt = true
  if not g.shield: break
 if not saw_live_bolt or not g.running or g.shield or g.hearts != 3 or g.lane != 1 or g.status_label.text != g.pickup_feedback: quit(1); return
 print("BOLT SHIELD SAVE: frame=",g.elapsed," lane=",g.lane," hearts=",g.hearts," kind=",g.last_hit_kind," feedback=",g.status_label.text)
 await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
