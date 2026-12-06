extends SceneTree
# Step 63 probe: magnet pickup window (3.4/2.2 vs 1.0/1.1) and expiry.
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func orb(x, z):
 var o = g.box(Vector3(0.4,0.4,0.4), Vector3(x, 1.0, z), Color("9fd8ff"))
 o.set_meta("kind","orb")
 o.set_meta("lane",1)
 g.entities.append(o)
 return o
func collected_count():
 return g.collected
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="normal"; g.level=1; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.lane = 1
 # no magnet: orb at dx 1.5 passes uncollected
 var c0 = g.collected
 var o1 = orb(1.5, -0.5)
 frames(8)
 print("NOMAGNET: collected_delta=",g.collected - c0," (0) orb_gone=",not g.entities.has(o1))
 # magnet: dx 1.5 collected
 g.magnet_time = 3.0
 c0 = g.collected
 orb(1.5, -0.5)
 frames(3)
 print("MAGNET_DX15: collected_delta=",g.collected - c0," (1)")
 # magnet: dx 3.3 collected, dx 3.5 not
 c0 = g.collected
 orb(3.3, -0.5)
 frames(3)
 print("MAGNET_DX33: collected_delta=",g.collected - c0," (1)")
 c0 = g.collected
 orb(3.5, -0.5)
 frames(8)
 print("MAGNET_DX35: collected_delta=",g.collected - c0," (0)")
 # magnet: z window 2.2 - orb slightly behind at z=1.8 still caught as it sweeps through
 c0 = g.collected
 orb(0.0, 1.8)
 frames(2)
 print("MAGNET_Z: collected_delta=",g.collected - c0," (1)")
 # magnet does not widen hazard window: tall at dx 1.5 with magnet is not pulled but also not collected as orb; verify no orb-like collection
 c0 = g.collected
 var h0 = g.hearts
 var t = g.box(Vector3(0.8,2.6,0.8), Vector3(1.5, 1.3, -0.5), Color("b84569"))
 t.set_meta("kind","tall"); t.set_meta("lane",1)
 g.entities.append(t)
 frames(8)
 print("MAGNET_HAZARD: collected_delta=",g.collected - c0," (0) hearts_delta=",g.hearts - h0," (0, dodged at 1.5)")
 # expiry: magnet hits 0 -> window shrinks
 g.magnet_time = 0.05
 frames(10)
 print("EXPIRY: magnet_time=",g.magnet_time," (0.0) status='",g.status_label.text.left(10),"'")
 c0 = g.collected
 orb(1.5, -0.5)
 frames(8)
 print("POST_EXPIRY: collected_delta=",g.collected - c0," (0)")
 quit(0)
func _init(): call_deferred("run")
