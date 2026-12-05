extends SceneTree
# Step 60 probe: comet bridge warn/collapse thresholds and contact rules (story L4).
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func bridge(z):
 var b = g.box(Vector3(5.6,0.2,1.5), Vector3(0, 0.0, z), Color("2c2a4a"))
 b.set_meta("kind","bridge")
 b.set_meta("lane",1)
 g.comet_bridge.build(b)
 g.entities.append(b)
 return b
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=4; g.pieces=["Moon Dew Vial","Silver Lantern","Sun Blossom","Tide Pearl"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 var sp = g.speed
 print("SPEED: ",sp)
 # visual structure built
 var b0 = bridge(-40)
 print("BUILD: deck=",b0.get_node_or_null("Deck") != null," span=",b0.get_node_or_null("Deck/Span") != null)
 b0.queue_free(); g.entities.erase(b0)
 # warn threshold: z >= -(1.1 + 1.1*speed)
 var warn_z = -(1.1 + 1.1*sp) + 0.05
 var bw = bridge(warn_z)
 frames(1)
 print("WARN: z=",bw.position.z," warned=",bw.get_meta("warned",false)," collapsed=",bw.get_meta("collapsed",false))
 frames(1)
 var warned_still = bw.get_meta("warned",false)
 print("WARN_ONCE: still_warned=",warned_still," collapsed_not_yet=",not bw.get_meta("collapsed",false))
 bw.queue_free(); g.entities.erase(bw)
 # collapse threshold: z >= -(1.1 + 0.45*speed)
 var col_z = -(1.1 + 0.45*sp) + 0.05
 var bc = bridge(col_z)
 frames(1)
 print("COLLAPSE: z=",bc.position.z," collapsed=",bc.get_meta("collapsed",false))
 bc.queue_free(); g.entities.erase(bc)
 # grounded on collapsed bridge: hurt
 var h0 = g.hearts
 var bg = bridge(-0.5)
 bg.set_meta("collapsed", true)
 g.height = 0.0
 frames(1)
 print("GROUNDED: hearts_delta=",g.hearts - h0," (-1) bridge_gone=",not g.entities.has(bg))
 # airborne over collapsed bridge: safe
 h0 = g.hearts
 var ba = bridge(-0.5)
 ba.set_meta("collapsed", true)
 g.height = 1.0
 frames(1)
 print("AIRBORNE: hearts_delta=",g.hearts - h0," (0)")
 ba.queue_free(); if g.entities.has(ba): g.entities.erase(ba)
 g.height = 0.0
 # whole bridge contact: harmless
 h0 = g.hearts
 var bw2 = bridge(-0.5)
 frames(1)
 print("WHOLE_SAFE: hearts_delta=",g.hearts - h0," (0)")
 quit(0)
func _init(): call_deferred("run")
