extends SceneTree
# C2271 probe: does the run cycle keep pace with the speed ramp, and does
# reduced motion still freeze it?
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="normal"; g.start_level()
 print("NORMAL start speed=%.1f base=%.1f anim=%.2f" % [g.speed, g.run_base_speed, g.animator.speed_scale])
 for i in range(60*20): g._process(1.0/60.0)
 print("NORMAL after 20s speed=%.1f base=%.1f anim=%.2f" % [g.speed, g.run_base_speed, g.animator.speed_scale])
 # Force the ramp's cap to see the top of the scale.
 g.speed = 32.0
 g._process(1.0/60.0)
 print("NORMAL at cap speed=%.1f anim=%.2f" % [g.speed, g.animator.speed_scale])
 g.mode="hard"; g.start_level(); g.speed = 38.0; g._process(1.0/60.0)
 print("HARD at cap speed=%.1f anim=%.2f" % [g.speed, g.animator.speed_scale])
 g.options.motion=true
 g.mode="normal"; g.start_level()
 for i in range(30): g._process(1.0/60.0)
 print("REDUCED anim=%.2f" % g.animator.speed_scale)
 g.options.motion=false
 g.mode="story"; g.level=2; g.start_level()
 for i in range(30): g._process(1.0/60.0)
 print("STORY (fixed speed) speed=%.1f anim=%.2f" % [g.speed, g.animator.speed_scale])
 quit(0)
