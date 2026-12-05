extends SceneTree
# Step 51 probe: story intro/outro line timing and status priority.
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=1; g.pieces=["Moon Dew Vial"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 print("INTRO: '",g.story_line,"' time=",g.story_line_time," status='",g.status_label.text,"'")
 frames(30)
 print("INTRO_DECAY: time=",g.story_line_time," (5.5) status_set=",g.status_label.text == g.story_line)
 g.story_line_time = 0.005
 frames(1)
 print("INTRO_EXPIRED: time=",g.story_line_time," status='",g.status_label.text,"'")
 # pause freezes the line timer
 g.story_line = g.STORY_INTRO_LINES[1]; g.story_line_time = 6.0
 g.update_hud()
 g.toggle_pause()
 frames(20)
 print("PAUSE_FROZEN: time=",g.story_line_time," (6.0) status='",g.status_label.text,"'")
 g.toggle_pause()
 frames(20)
 print("UNPAUSE_DECAYS: time=",g.story_line_time," (<6.0)")
 # outro via begin_unlock
 g.begin_unlock()
 print("OUTRO: '",g.story_line,"' time=",g.story_line_time," unlock=",g.unlock)
 frames(60)
 print("OUTRO_DURING: time=",g.story_line_time," status='",g.status_label.text,"' progress='",g.progress_label.text,"'")
 frames(300)
 print("OUTRO_ADVANCED: level=",g.level," line='",g.story_line,"' (INTRO[2] after crossing)")
 # priority ladder via update_hud
 g.story_line = g.STORY_INTRO_LINES[1]; g.story_line_time = 6.0
 g.pickup_feedback = "YUM"; g.pickup_feedback_time = 1.0
 g.update_hud()
 print("P_PICKUP: '",g.status_label.text,"'")
 g.pickup_feedback_time = 0.0
 g.shield = true; g.update_hud()
 print("P_SHIELD: '",g.status_label.text,"'")
 g.shield = false; g.magnet_time = 2.0; g.update_hud()
 print("P_MAGNET: '",g.status_label.text,"'")
 g.magnet_time = 0.0; g.chain = 2; g.update_hud()
 print("P_CHAIN: '",g.status_label.text,"'")
 g.chain = 0; g.update_hud()
 print("P_STORY: '",g.status_label.text,"'")
 # guardian feedback only at story L5 / mission phase 2
 g.guardian_feedback = "G"; g.guardian_feedback_time = 1.0
 g.update_hud()
 print("P_GUARDIAN_L1: '",g.status_label.text,"' (story line, not G)")
 g.level = 5; g.update_hud()
 print("P_GUARDIAN_L5: '",g.status_label.text,"' (G)")
 g.level = 1; g.guardian_feedback_time = 0.0
 # non-story start: no story line
 g.unlock = false; g.running = false
 g.mode = "easy"
 g.start_level(); g.stop_audio()
 print("NONSTORY: line='",g.story_line,"' time=",g.story_line_time," status='",g.status_label.text,"'")
 quit(0)
func _init(): call_deferred("run")
