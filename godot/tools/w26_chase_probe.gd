extends SceneTree
# Step 32 probe: chase mode - shadow decay, orb pushback (+cap), hurt penalty, catch -> beat, retry reset.
var g
func _init(): call_deferred("run")
func step(n):
 for i in range(n):
  g.spawn_time = 9999
  g._process(1.0/60.0)
func spawn_orb():
 var orb = g.box(Vector3(0.3,0.3,0.3), Vector3(g.player.position.x, 0.9, 0.5), Color("9fd8ff"))
 orb.set_meta("kind","orb"); orb.set_meta("lane",1)
 g.entities.append(orb)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="chase"; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # 1: decay rate over 5s
 var g0 = g.shadow_gap
 step(60*5)
 var g1 = g.shadow_gap
 print("DECAY: ",g0," -> ",g1," rate=", (g0-g1)/5.0, "/s hud=", g.hud.text.find("Shadow")>=0)
 # 2: orb pickup pushes back
 g.shadow_gap = 10.0
 spawn_orb()
 step(3)
 print("ORB: gap after pickup ~10 -> ", g.shadow_gap)
 # 3: cap at 28
 g.shadow_gap = 27.95
 spawn_orb()
 step(3)
 print("CAP: 27.95 + pickup -> ", g.shadow_gap, " (<=28: ", g.shadow_gap <= 28.0, ")")
 # 4: hurt costs 4.5
 g.shadow_gap = 15.0
 g.guard = 0
 g.hurt()
 print("HURT: 15.0 -> ", g.shadow_gap, " hearts=", g.hearts)
 # 5: shadow catch
 g.shadow_gap = 2.7
 step(30)
 print("CATCH: running=", g.running, " beat=", g.message.text.find("shadow caught up")>=0, " action=", g.action.text)
 # 6: retry reset
 g.start_level(); g.stop_audio()
 print("RETRY: gap=", g.shadow_gap, " running=", g.running, " hearts=", g.hearts)
 quit(0)
