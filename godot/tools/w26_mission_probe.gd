extends SceneTree
# Step 31 probe: mission mode flow - phase 0 cores -> phase 1 timed -> phase 2 boss -> finale -> MISSION COMPLETE -> retry reset.
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="mission"; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 print("P0 start: phase=",g.mission_phase," cores=",g.mission_cores," boss_null=",g.boss==null)
 # real orb pickup increments cores in phase 0
 var orb = g.box(Vector3(0.3,0.3,0.3), Vector3(g.player.position.x, 0.9, 0.5), Color("9fd8ff"))
 orb.set_meta("kind","orb"); orb.set_meta("lane",1)
 g.entities.append(orb)
 step(3)
 print("P0 pickup: cores=",g.mission_cores," collected=",g.collected)
 # finish phase 0
 g.mission_cores=6
 step(2)
 print("P1 transition: phase=",g.mission_phase," time=",g.mission_time)
 # phase 1 timed 18s
 step(60*19)
 print("P2 transition: phase=",g.mission_phase," boss_null=",g.boss==null," hp=",g.boss_hp)
 # phase 2: fight - fire aligned shots whenever shield open and cooldown ready
 var frames=0
 while g.boss_hp > 0 and frames < 4000:
  step(1); frames+=1
  if g.last_open and g.fire_time<=0 and g.boss:
   g.player.position.x = g.boss.position.x
   g.guardian_feedback=""
   g.input_action(3)
 print("P2 fight: hp=",g.boss_hp," finale=",g.finale," frames=",frames)
 # finale star storm runs to completion
 frames=0
 while g.finale and frames < 4000:
  step(1); frames+=1
 print("FINALE end: finale=",g.finale," running=",g.running," beat_has_MISSION_COMPLETE=",g.message.text.find("MISSION COMPLETE")>=0," frames=",frames)
 # retry resets
 g.start_level(); g.stop_audio()
 print("RETRY: phase=",g.mission_phase," cores=",g.mission_cores," time=",g.mission_time," boss_null=",g.boss==null," running=",g.running)
 quit(0)
