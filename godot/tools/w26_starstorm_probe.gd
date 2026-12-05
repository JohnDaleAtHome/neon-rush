extends SceneTree
# Step 57 probe: star storm finale catch counting.
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func stars():
 var a = []
 for e in g.entities: if e.get_meta("kind","") == "star": a.append(e)
 return a
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=5; g.pieces=["Moon Dew Vial","Silver Lantern","Sun Blossom","Tide Pearl","Eclipse Key"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.begin_finale(); g.stop_audio()
 print("FINALE_START: finale=",g.finale," stars=",g.finale_stars," entities=",g.entities.size())
 # let a couple stars spawn
 frames(30)
 print("SPAWN: stars=",stars().size()," (>0)")
 # catch: move a star onto the player
 var s0 = g.score
 var st = stars()
 if st.size() > 0:
  st[0].position = Vector3(g.player.position.x, 1.0, -0.5)
 frames(1)
 print("CATCH: finale_stars=",g.finale_stars," score_delta=",int(g.score - s0)," feedback='",g.pickup_feedback,"'")
 # miss: drop a star to the ground, away from player
 var h0 = g.hearts
 st = stars()
 if st.size() > 0:
  st[0].position = Vector3(g.player.position.x + 5.0, 0.1, -5.0)
 frames(1)
 print("MISS: hearts_same=",g.hearts == h0," stars_left=",stars().size())
 # storm ends after 5s total -> reunion beat
 frames(400)
 print("END: finale=",g.finale," running=",g.running," action='",g.action.text,"'")
 quit(0)
func _init(): call_deferred("run")
