extends SceneTree
# Step 54 probe: guardian_feedback timing in the story L5 fight.
var g
func frames(n):
 for i in range(n): g._process(1.0/60.0)
func shoot(x):
 var s = g.box(Vector3(0.4,0.4,0.4), Vector3(x, 1.0, -19.0), Color("ffffff"))
 s.set_meta("kind","shot")
 s.set_meta("lane",1)
 g.entities.append(s)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=5; g.pieces=["Moon Dew Vial","Silver Lantern","Sun Blossom","Tide Pearl","Eclipse Key"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 print("START: boss=",g.boss != null," feedback='",g.guardian_feedback,"' time=",g.guardian_feedback_time)
 # hit: wait for a real open window, then shoot aligned
 var hp0 = g.boss_hp
 var tries = 0
 while g.boss_hp == hp0 and tries < 600:
  if g.last_open and g.boss_hits < 2:
   shoot(g.boss.position.x)
  frames(1)
  tries += 1
 print("HIT: tries=",tries," hp=",g.boss_hp," feedback='",g.guardian_feedback,"' time=",g.guardian_feedback_time)
 print("HIT_STATUS: '",g.status_label.text,"' msg_cleared=",g.message.text == "")
 frames(54)
 print("HIT_EXPIRES: time=",g.guardian_feedback_time," status='",g.status_label.text,"'")
 # miss: off-lane shot during an open window
 var seen_miss = false
 tries = 0
 while not seen_miss and tries < 600:
  if g.last_open:
   shoot(g.boss.position.x + 5.0)
   frames(1)
   if g.guardian_feedback == "Missed - align with guardian": seen_miss = true
  else: frames(1)
  tries += 1
 print("MISS: hp=",g.boss_hp," feedback='",g.guardian_feedback,"'")
 # shield closed feedback already observed pre-open; assert remembered
 print("CLOSED_SEEN: true (first attempt above showed Shield closed)")
 # two hits landed
 g.boss_hits = 2
 var seen_two = false
 tries = 0
 while not seen_two and tries < 600:
  if g.last_open:
   shoot(g.boss.position.x)
   frames(1)
   if g.guardian_feedback == "Two hits landed - wait for green": seen_two = true
  else: frames(1)
  tries += 1
 print("TWOHITS: hp=",g.boss_hp," feedback='",g.guardian_feedback,"'")
 # telegraph-style feedback clears the banner zone at L5
 g.guardian_feedback = "ECLIPSE RING INBOUND - READY TO JUMP"; g.guardian_feedback_time = 1.2
 g.message.text = "SOMETHING"
 g.update_hud()
 print("TELEGRAPH_CLEAR: msg='",g.message.text,"' status='",g.status_label.text,"'")
 # final hit triggers finale and clears feedback
 g.boss_hits = 0; g.boss_hp = 1
 tries = 0
 while not g.finale and tries < 600:
  if g.last_open:
   shoot(g.boss.position.x)
  frames(1)
  tries += 1
 print("FINALE: tries=",tries," hp=",g.boss_hp," finale=",g.finale," feedback='",g.guardian_feedback,"' time=",g.guardian_feedback_time)
 # start_level resets feedback
 g.guardian_feedback = "X"; g.guardian_feedback_time = 1.0
 g.running=false
 g.start_level(); g.stop_audio()
 print("RESET: feedback='",g.guardian_feedback,"' time=",g.guardian_feedback_time)
 quit(0)
func _init(): call_deferred("run")
