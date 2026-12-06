extends SceneTree
# Step 64 probe: mission phase progression (cores -> frost -> guardian).
var g
func frames(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func orb_near():
 var o = g.box(Vector3(0.4,0.4,0.4), Vector3(g.player.position.x, 1.0, g.player.position.z), Color("9fd8ff"))
 o.set_meta("kind","orb")
 o.set_meta("lane",1)
 g.entities.append(o)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="mission"; g.level=0; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99
 print("P0: phase=",g.mission_phase," cores=",g.mission_cores," hud='",g.hud.text.replace("\n","|"),"'")
 for i in range(5):
  orb_near(); frames(1)
 print("P0_FIVE: phase=",g.mission_phase," cores=",g.mission_cores," (0 5)")
 orb_near(); frames(1)
 print("P1_ENTER: phase=",g.mission_phase," (1) time=",g.mission_time," (0) hud='",g.hud.text.replace("\n","|"),"'")
 frames(600)
 print("P1_MID: phase=",g.mission_phase," time=",g.mission_time," (~10)")
 frames(490)
 print("P2_ENTER: phase=",g.mission_phase," (2) boss=",g.boss != null," hud_guardian=",g.hud.text.contains("Guardian"))
 quit(0)
func _init(): call_deferred("run")
