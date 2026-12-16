extends SceneTree
# W16 game feel (plan week 16): hit-stop, bursts and camera shake, gated
# behind the quality setting and reduced motion; machine-measured perf
# budget only, no device clearance.
func _init():call_deferred("run")
func avg_process_frames(n):
 var total=0.0
 for i in range(n):
  await process_frame
  total+=Performance.get_monitor(Performance.TIME_PROCESS)
 return total/n
func run():
 # Gated: light quality disables every effect.
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 # Production order: options are applied before the run starts, so a light-mode
 # player never gets the W26 cycle 48 run-start GO! burst either.
 g.mode="story";g.level=0;g.options.light=true;g.apply_options();g.start_level()
 # W26 cycle 699: light mode still names the start moment in the text channel.
 assert(g.pickup_feedback=="GO!" and g.pickup_feedback_time>0.0,"light quality gets the GO! text")
 g.hurt()
 await process_frame
 assert(g.find_children("FeelBurst","Node3D",true,false).is_empty(),"light quality skips bursts")
 assert(g.shake==0.0 and Engine.time_scale==1.0,"light quality skips shake and hit-stop")
 g.queue_free();await process_frame
 # Effects on: hurt triggers burst, shake and a brief hit-stop that restores.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.mode="story";g.level=0;g.start_level();g.apply_options()
 assert(g.pickup_feedback!="GO!","full motion keeps the pop, not the text")
 await avg_process_frames(40) # warm-up: world build spikes settle
 var baseline=await avg_process_frames(60)
 # Clear the W26 cycle 48 run-start GO! burst so the hurt check counts only
 # the hurt burst (the GO! spark is intended behavior, tested separately).
 for old_burst in g.find_children("FeelBurst","Node3D",true,false): old_burst.queue_free()
 await process_frame
 g.hurt()
 await process_frame
 assert(g.find_children("FeelBurst","Node3D",true,false).size()==1,"hurt spawns one burst")
 assert(g.shake>0.2,"hurt shakes the camera")
 assert(g.hit_stop_active,"hit-stop engages")
 await create_timer(0.3,true,false,true).timeout
 assert(Engine.time_scale==1.0 and not g.hit_stop_active,"hit-stop restores the clock")
 var with_effects=await avg_process_frames(60)
 # Budget is relative: effects may add at most ~50% over the warm baseline
 # (llvmpipe frame times are far above device budgets, so no absolute cap).
 assert(with_effects<baseline*1.5+0.002,"feel effects hold the frame budget (baseline %.5f with %.5f)" % [baseline,with_effects])
 await create_timer(0.8,true,false,true).timeout
 assert(g.find_children("FeelBurst","Node3D",true,false).is_empty(),"bursts retire after their life")
 assert(g.camera.position==g.FEEL_CAMERA_BASE,"camera settles back")
 g.queue_free();await process_frame
 print("GAME_FEEL_TEST_PASS: gating, burst lifecycle, hit-stop restore, camera settle, frame budget baseline %.5f with %.5f" % [baseline,with_effects])
 quit()
