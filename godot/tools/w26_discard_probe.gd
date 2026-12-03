extends SceneTree
# Step 36 probe: discard-run confirm flow (menu + restart), KEEP RUN, arm switching, record banking.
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
 g.mode="chase"; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 step(120)
 # 1: not paused -> request_discard is a no-op
 g.request_discard("menu")
 print("NOTPAUSED: pending=[",g.discard_pending,"] running=",g.running)
 # 2: pause + first press arms the confirm
 g.toggle_pause()
 g.request_discard("menu")
 var d0 = g.distance
 print("ARMED: action=[",g.action.text,"] menu=[",g.menu_button.text,"] running=",g.running," dist_preserved=",g.distance==d0)
 # 3: KEEP RUN (action while paused) unpauses and resets the arm
 g.on_action()
 print("KEEPS: paused=",g.paused," pending=[",g.discard_pending,"] menu_reset=[",g.menu_button.text,"] running=",g.running)
 # 4: arm menu then press restart -> re-arms, does not execute
 g.toggle_pause()
 g.request_discard("menu")
 g.request_discard("restart")
 print("SWITCH: pending=[",g.discard_pending,"] fresh=[",g.fresh_button.text,"] running=",g.running)
 # 5: second restart press executes: run restarts clean
 g.request_discard("restart")
 print("RESTART: running=",g.running," paused=",g.paused," dist=",g.distance," hearts=",g.hearts," chase_runs=",g.stats.get("chase",{}).get("runs","?"))
 # 6: menu path banks the record and shows the menu beat
 step(120)
 g.toggle_pause()
 g.request_discard("menu")
 g.request_discard("menu")
 print("MENU: running=",g.running," action=[",g.action.text,"] chase_runs=",g.stats.get("chase",{}).get("runs","?")," best=",g.stats.get("chase",{}).get("best","?"))
 quit(0)
