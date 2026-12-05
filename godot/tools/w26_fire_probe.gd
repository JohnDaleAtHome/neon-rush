extends SceneTree
# Step 56 probe: FIRE mechanic edges (guardian-combat gating, cooldown, touch button visibility).
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func shots():
 var n = 0
 for e in g.entities: if e.get_meta("kind","") == "shot": n += 1
 return n
func boot(level):
 g.mode="story"; g.level=level
 g.pieces=["Moon Dew Vial","Silver Lantern","Sun Blossom","Tide Pearl","Eclipse Key"] if level == 5 else ["Moon Dew Vial"]
 g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 # outside guardian combat: FIRE ignored
 boot(1)
 g.input_action(3)
 print("L1_FIRE: shots=",shots()," fire_time=",g.fire_time," (0 0.0)")
 # in guardian combat: FIRE works with cooldown
 boot(5)
 g.input_action(3)
 print("L5_FIRE: shots=",shots()," fire_time=",g.fire_time," (1 0.3)")
 g.input_action(3)
 print("L5_COOLDOWN: shots=",shots()," (still 1)")
 frames(20)
 print("L5_COOLDOWN_DECAYED: fire_time=",g.fire_time," (0.0)")
 g.input_action(3)
 print("L5_AFTER_COOLDOWN: fire_time=",g.fire_time," (0.3 re-armed)")
 # blocked when paused
 g.toggle_pause()
 var n0 = shots()
 g.input_action(3)
 print("PAUSED_FIRE: shots=",shots()-n0," (0)")
 g.toggle_pause()
 # blocked when not running
 g.running = false
 n0 = shots()
 g.input_action(3)
 print("NOTRUNNING_FIRE: shots=",shots()-n0," (0)")
 g.running = true
 # touch buttons: FIRE visible only in guardian combat
 g.refresh_touch_controls()
 var fire_btn = g.controls.get_child(4)
 print("BTN_L5: fire=",fire_btn.visible," (true)")
 g.options.buttons = false
 g.refresh_touch_controls()
 print("BTN_L5_NOBTNS: fire=",fire_btn.visible," (true) left=",g.controls.get_child(0).visible," (false)")
 g.options.buttons = true
 # fire_time reset on restart
 g.fire_time = 0.3
 g.running = false
 g.start_level(); g.stop_audio()
 print("RESET: fire_time=",g.fire_time," (0.0)")
 # mission phase 2 also enables FIRE
 g.mode="mission"; g.level=0
 g.start_level(); g.stop_audio()
 g.mission_phase=2
 g.input_action(3)
 print("MISSION_P2_FIRE: shots=",shots()," (1)")
 quit(0)
func _init(): call_deferred("run")
