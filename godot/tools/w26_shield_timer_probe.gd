extends SceneTree
# Step 65 probe: shield pickup respawn timer (easy/normal/hard).
var g
func frames(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func shields():
 var n = 0
 for e in g.entities: if e.get_meta("kind","") == "shield": n += 1
 return n
func boot(mode):
 g.mode=mode; g.level=1; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 boot("normal")
 print("START: shield_time=",g.shield_time," (12) shields=",shields())
 frames(719)
 print("BEFORE: shield_time=",g.shield_time," shields=",shields()," (none yet)")
 frames(2)
 print("FIRST: shields=",shields()," (1) timer_reset=",g.shield_time," (18)")
 # collect it: move it onto the player
 for e in g.entities:
  if e.get_meta("kind","") == "shield":
   e.position = Vector3(g.player.position.x, 1.0, g.player.position.z)
 frames(1)
 print("COLLECT: shield=",g.shield," (true) status='",g.status_label.text,"'")
 # second spawn 18s later
 frames(1081)
 print("SECOND: shields=",shields()," (1)")
 # story mode: no shield respawn
 g.running=false
 boot("story")
 frames(1300)
 print("STORY: shields=",shields()," (0)")
 # chase: no shield respawn
 g.running=false
 boot("chase")
 frames(1300)
 print("CHASE: shields=",shields()," (0)")
 quit(0)
func _init(): call_deferred("run")
