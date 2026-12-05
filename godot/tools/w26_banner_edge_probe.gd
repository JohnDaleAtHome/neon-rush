extends SceneTree
# Step 53 probe: banner_time expiry edges (step 26 follow-up).
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func boot(mode="easy"):
 g.mode=mode; g.level=1; g.pieces=["Moon Dew Vial"]; g.options.sound=false; g.options.banners=true
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 boot("easy")
 print("START: banner=",g.banner_time," (7.0) msg='",g.message.text.left(30),"'")
 frames(413)
 print("NEAR_EXPIRY: banner=",g.banner_time," msg_set=",g.message.text != "")
 frames(10)
 print("EXPIRED: banner=",g.banner_time," msg='",g.message.text,"' (cleared)")
 # banners off -> 0.1s clear
 g.running=false
 boot("easy")
 g.options.banners=false; g.start_level(); g.stop_audio()
 print("NOBANNER: banner=",g.banner_time," (0.1)")
 frames(10)
 print("NOBANNER_EXPIRED: msg='",g.message.text,"' (cleared)")
 # pause freezes banner
 g.running=false
 boot("easy")
 frames(60)
 var b0 = g.banner_time
 g.toggle_pause()
 frames(120)
 print("PAUSE: banner_frozen=",abs(g.banner_time - b0) < 0.001," msg_set=",g.message.text != "")
 g.toggle_pause()
 # gold unlock on a near-expiry frame: message must survive (step 26 regression)
 g.running=false
 boot("normal")
 g.banner_time = 0.004
 g.distance = 249.9; g.collected = 10
 frames(1)
 print("GOLD_SAME_FRAME: msg='",g.message.text,"' banner=",g.banner_time)
 frames(180)
 print("GOLD_EXPIRES: msg='",g.message.text,"' (cleared after 3s)")
 # daily finish on a near-expiry frame: completion beat must survive
 g.running=false
 boot("daily")
 g.banner_time = 0.004
 g.distance = 299.9
 frames(1)
 print("DAILY_SAME_FRAME: running=",g.running," msg='",g.message.text.left(40),"'")
 # unlock freezes banner decrement
 g.running=false
 boot("story")
 g.banner_time = 5.0
 g.begin_unlock()
 frames(60)
 print("UNLOCK: banner=",g.banner_time," (5.0 frozen) msg='",g.message.text.left(30),"'")
 quit(0)
func _init(): call_deferred("run")
