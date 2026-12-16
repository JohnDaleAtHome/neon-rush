extends SceneTree
# Reproduce a surviving hit just before the lantern card interrupts the run.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.mode = "story"
 g.level = 1
 g.pieces = []
 g.options.sound = false
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = false
 g.start_level()
 g.stop_audio()
 g.elapsed = 24.9
 g.guard = 0.0
 g.hurt()
 if g.current_action != "HitReact": push_error("expected a surviving hit"); quit(2); return
 for i in range(30):
  if g.pending_advance: break
  g._process(1.0 / 60.0)
 if not g.pending_advance or g.react_t <= 0.0: push_error("expected the lantern card during the reaction"); quit(2); return
 print("Lantern card: clip=", g.current_action, " react_s=", "%.2f" % g.react_t)
 g.on_action()
 for i in range(60): g._process(1.0 / 60.0)
 print("Lantern crossing: clip=", g.current_action, " react_s=", "%.2f" % g.react_t, " crossing_s=", "%.2f" % g.unlock_time)
 quit(0 if g.current_action == "Run" and g.react_t == 0.0 else 1)
