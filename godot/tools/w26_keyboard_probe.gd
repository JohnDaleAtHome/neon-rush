extends SceneTree
# Step 46 probe: keyboard mapping, echo ignore, popup swallow, focus-loss auto-pause.
var g
func _init(): call_deferred("run")
func key(code, echo=false):
 var e = InputEventKey.new()
 e.keycode = code; e.pressed = true; e.echo = echo
 g._unhandled_key_input(e)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=1; g.pieces=["Moon Dew Vial"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # lane keys
 g.lane = 1
 key(KEY_A); var l0 = g.lane
 key(KEY_RIGHT); key(KEY_D)
 print("LANES: A->",l0," RIGHT,D->",g.lane," (0 then 2)")
 # jump keys
 key(KEY_SPACE); var v1 = g.velocity
 g.velocity = 0.0; g.height = 0.0
 key(KEY_W); var v2 = g.velocity
 print("JUMP: space=",v1," w=",v2," (9 both)")
 # slide key
 g.velocity = 0.0; g.height = 0.0
 key(KEY_S)
 print("SLIDE: s->",g.slide_time," (0.65)")
 # echo ignored
 g.velocity = 0.0; g.height = 0.0
 key(KEY_SPACE, true)
 print("ECHO: velocity=",g.velocity," (0 = echo ignored)")
 # M sound toggle
 var s0 = g.options.sound
 key(KEY_M)
 print("SOUND: ",s0," -> ",g.options.sound)
 # P pause
 key(KEY_P)
 print("PAUSE: paused=",g.paused)
 key(KEY_P)
 # focus loss auto-pauses
 g._notification(NOTIFICATION_APPLICATION_FOCUS_OUT)
 print("FOCUSOUT: paused=",g.paused," (true = auto-paused)")
 g.toggle_pause()
 # popup swallows keys; ESC closes
 var pop_list = g.popup_frame("TEST POPUP")
 print("POPUPSTACK: size=",g.popup_stack.size())
 g.lane = 1
 key(KEY_A)
 print("POPUP: lane_still=",g.lane," (1 = swallowed)")
 key(KEY_ESCAPE)
 for i in range(3): await process_frame
 print("POPUPESC: stack=",g.popup_stack.size()," (0 = closed)")
 quit(0)
