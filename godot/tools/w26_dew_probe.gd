extends SceneTree
# Step 58 probe: L0 dew counter cap and progress label.
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func orb_near(dx=0.0, dz=0.0):
 var o = g.box(Vector3(0.4,0.4,0.4), Vector3(g.player.position.x + dx, 1.0, g.player.position.z + dz), Color("9eccec"))
 o.set_meta("kind","orb")
 o.set_meta("lane",1)
 g.entities.append(o)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=0; g.pieces=[]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # collect 5 one at a time
 for i in range(5):
  orb_near()
  frames(1)
 print("FIVE: dew=",g.dew," running=",g.running," progress='",g.progress_label.text,"'")
 # two orbs in the same frame for the 6th/7th
 orb_near(); orb_near(0.0, -0.3)
 frames(1)
 print("SAMEFRAME: dew=",g.dew," hud='",g.hud.text.replace("\n","|"),"'")
 frames(2)
 print("BEAT: running=",g.running," action='",g.action.text,"' progress='",g.progress_label.text,"'")
 # dew_prompt default off: fresh level, orb passes z>0.5 without pickup
 g.start_level(); g.stop_audio()
 g.spawn_time=9999
 var o = g.box(Vector3(0.4,0.4,0.4), Vector3(g.player.position.x + 5.0, 1.0, 1.0), Color("9eccec"))
 o.set_meta("kind","orb"); o.set_meta("lane",1)
 g.entities.append(o)
 frames(3)
 print("PROMPT_DEFAULT_OFF: status='",g.status_label.text,"' (story line, no dew nudge) prompt_flag=",g.dew_prompt_shown)
 # with variant on
 g.tuning.dew_prompt = true
 g.dew_prompt_shown = false
 g.options.banners = true
 var o2 = g.box(Vector3(0.4,0.4,0.4), Vector3(g.player.position.x + 5.0, 1.0, 1.0), Color("9eccec"))
 o2.set_meta("kind","orb"); o2.set_meta("lane",1)
 g.entities.append(o2)
 frames(3)
 print("PROMPT_ON: prompt_flag=",g.dew_prompt_shown," (true, one-time)")
 quit(0)
func _init(): call_deferred("run")
