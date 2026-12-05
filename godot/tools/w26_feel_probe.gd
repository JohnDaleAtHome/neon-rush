extends SceneTree
# Step 50 probe: hit_stop + screen shake feel mechanics (feel_allowed gating, reduced motion, pause).
var g
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=1; g.pieces=["Moon Dew Vial"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # A: feel_allowed default
 print("A_FEEL_DEFAULT: ",g.feel_allowed()," (true)")
 # B: hit_stop sets time_scale, guard blocks re-entry, timer restores
 g.hit_stop(0.05)
 print("B_HITSTOP: active=",g.hit_stop_active," scale=",Engine.time_scale," (true 0.05)")
 g.hit_stop(0.05)
 print("B_REENTRY: active=",g.hit_stop_active," scale=",Engine.time_scale," (still true 0.05, no stacking)")
 for i in range(12): await process_frame
 print("B_RESTORED: active=",g.hit_stop_active," scale=",Engine.time_scale," (false 1.0)")
 # C: hurt with shield, feel allowed -> shake 0.5, hit_stop fired
 g.shield = true; g.guard = 0.0
 g.hurt()
 print("C_HURT_SHIELD: shake=",g.shake," shield=",g.shield," status='",g.status_label.text,"' scale=",Engine.time_scale)
 for i in range(12): await process_frame
 # D: reduced motion -> feel_allowed false, update_feel clears shake and resets camera
 g.options.motion = true
 print("D_FEEL_REDUCED: ",g.feel_allowed()," (false)")
 g.shake = 0.5
 g.update_feel(0.016)
 print("D_SHAKE_CLEARED: shake=",g.shake," cam_base=",g.camera.position == g.FEEL_CAMERA_BASE)
 g.hit_stop(0.05)
 print("D_HITSTOP_BLOCKED: active=",g.hit_stop_active," scale=",Engine.time_scale," (false 1.0)")
 # H: hurt with reduced motion -> shake stays 0
 g.guard = 0.0
 g.hurt()
 print("H_HURT_REDUCED: shake=",g.shake," (0.0)")
 for i in range(3): await process_frame
 g.options.motion = false
 # E: light mode disables feel
 g.options.light = true
 print("E_FEEL_LIGHT: ",g.feel_allowed()," (false)")
 g.options.light = false
 # F: paused blocks hit_stop
 g.toggle_pause()
 g.hit_stop(0.05)
 print("F_PAUSED_HITSTOP: active=",g.hit_stop_active," scale=",Engine.time_scale," (false 1.0)")
 g.toggle_pause()
 # G: shake decay and camera reset
 g.shake = 0.35
 g.update_feel(0.1)
 var s1 = g.shake
 var off1 = g.camera.position != g.FEEL_CAMERA_BASE
 g.update_feel(1.0)
 var s2 = g.shake
 var cam2 = g.camera.position == g.FEEL_CAMERA_BASE
 print("G_DECAY: shake=",s1," (0.17) cam_offset=",off1," then shake=",s2," (0.0) cam_base=",cam2)
 # not running blocks hit_stop
 g.running = false
 g.hit_stop(0.05)
 print("I_NOTRUNNING_HITSTOP: active=",g.hit_stop_active," scale=",Engine.time_scale," (false 1.0)")
 quit(0)
func _init(): call_deferred("run")
