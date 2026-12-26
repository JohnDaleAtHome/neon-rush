extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var old = g.mapped_legacy_options({"motion":true})
 assert(old.motion and old.motion_system == false)
 assert(not g.mapped_legacy_options({"motion":null}).has("motion_system"))
 g.options.motion_system = false
 g.options.motion = true
 g.apply_options()
 assert(g.reduced_motion() and g.animator.speed_scale == 0)
 g.options.motion = false
 g.apply_options()
 assert(not g.reduced_motion() and g.animator.speed_scale == 1)
 g.open_settings()
 await process_frame
 var status: Label = g.popup_stack.back().find_child("MotionStatusNote", true, false)
 assert(is_instance_valid(status) and status.text.begins_with("Full motion is active."))
 g.options.light = true
 g.apply_options()
 assert(status.text.begins_with("Full motion is active. Fewer visual effects is on."))
 g.options.motion = true
 g.apply_options()
 assert(status.text.begins_with("Reduced motion is active."))
 assert(status.text.contains("System follows your device in a browser."))
 print("PASS explicit motion preferences, legacy override, system fallback mapping")
 quit()
