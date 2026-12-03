extends SceneTree
# Step 35 probe: pause behavior during the pending_advance encounter and the unlock segment.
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
 g.mode="story"; g.level=0; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 g.dew = 6
 step(2)
 print("ENCOUNTER: pending=",g.pending_advance," running=",g.running," action=[",g.action.text,"]")
 # 1: pause attempt during the encounter is a no-op
 g.toggle_pause()
 print("ENCOUNTER pause: paused=",g.paused," action_still=[",g.action.text,"] msg_has_vial=",g.message.text.find("vial")>=0 or g.message.text.find("Dew")>=0)
 # 2: pause mid-unlock freezes the unlock clock
 g.on_action()
 step(60)
 var t0 = g.unlock_time
 g.toggle_pause()
 print("UNLOCK paused: paused=",g.paused," pause_btn=[",g.pause_button.text,"] msg=[",g.message.text,"]")
 step(120)
 print("UNLOCK frozen: t0=",t0," t_after_2s=",g.unlock_time," level_still=",g.level)
 # 3: resume completes the unlock
 g.toggle_pause()
 print("UNLOCK resumed: paused=",g.paused," msg_cleared=",g.message.text==""," pause_btn=[",g.pause_button.text,"]")
 step(60*6)
 print("UNLOCK done: level=",g.level," pieces=",g.pieces," unlock=",g.unlock)
 quit(0)
