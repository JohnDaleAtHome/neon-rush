extends SceneTree
# C2319: does a SLIDE tapped just before landing start on touchdown?
# usage: -s docs/sprint-probes/c2319-slide-buffer.gd
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = "story"; g.level = 1; g.start_level()
 for i in range(20): g._process(1.0/60.0)
 # Case 1: ask for a slide while descending, a few frames before touchdown.
 g.input_action(0)
 _step(g, 2)
 var guard := 0
 while (g.velocity >= 0.0 or g.height > 0.25) and guard < 240:
  g._process(1.0/60.0); guard += 1
 print("CASE1 before_input height=%.3f velocity=%.1f" % [g.height, g.velocity])
 g.input_action(2)
 print("CASE1 after_input slide_time=%.2f buffer=%s height=%.3f" % [g.slide_time, str(g.get("slide_buffer")), g.height])
 _step(g, 6)
 print("CASE1 on_ground height=%.3f slide_time=%.2f" % [g.height, g.slide_time])
 # Case 2: ask for a slide while high in the air - it must not fire on landing.
 while g.slide_time > 0.0: g._process(1.0/60.0)
 g.input_action(0)
 _step(g, 6)
 print("CASE2 at_apex height=%.2f velocity=%.1f" % [g.height, g.velocity])
 g.input_action(2)
 print("CASE2 after_input buffer=%s" % str(g.get("slide_buffer")))
 _step(g, 20)
 print("CASE2 later buffer=%s height=%.2f" % [str(g.get("slide_buffer")), g.height])
 while g.height > 0.0: g._process(1.0/60.0)
 _step(g, 3)
 print("CASE2 landed slide_time=%.2f" % g.slide_time)
 quit(0)
func _step(g, n: int):
 for i in range(n): g._process(1.0/60.0)
