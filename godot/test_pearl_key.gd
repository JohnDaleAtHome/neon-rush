extends SceneTree
var failures=0
var g
func check(ok:bool,label:String):
 if not ok:failures+=1;push_error(label)
func sea():
 g.mode="story";g.level=3;g.pieces=g.PIECES.slice(0,3);g.start_level();g.save_checkpoint();g.begin_unlock()
func step(seconds:float):
 for i in range(roundi(seconds*60)):g._process(1.0/60)
func _init():call_deferred("run")
func run():
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 # The turtle choice previews the safe lane before the playable exit starts.
 g.mode="story";g.level=3;g.pieces=g.PIECES.slice(0,3);g.start_level()
 g.elapsed=g.STORY_DURATIONS[3]-0.005;g._process(1.0/60)
 check(g.pending_advance and not g.running and g.action.text=="SPEAK KINDLY TO THE TURTLE", "timer reaches the actual turtle choice")
 check("Center lane is clear. Pearl saves at the exit." in g.message.text and g.pieces.size()==3, "preview names safe lane and future save point")
 for light in [false,true]:
  for motion in [false,true]:
   g.options.light=light;g.options.motion_system=false;g.options.motion=motion;g.options.buttons=not light
   sea()
   check(g.playable_sea_exit() and g.entities.size()==2 and g.speed==7,"two slowed hazards")
   check(g.message.text.ends_with("Use center. Pearl saves at the far end."),"crossing starts with both the safe route and the actual save point")
   check(g.entities.all(func(item): return item.get_meta("lane") != 1),"neither exit hazard blocks the stated safe lane")
   check(g.entities[0].get_meta("kind")=="low" and g.entities[0].position==Vector3(-2.2,0.4,-18),"authored wave")
   check(g.entities[1].get_meta("kind")=="beam" and g.entities[1].position==Vector3(2.2,1.65,-28),"authored arch")
   g.update_hud()
   check(g.progress_label.text.ends_with("PEARL SAVES AT EXIT"), "center lane live HUD names the save point")
   # C2399m: the chapter clock stops when the crossing begins, so the run-stats
   # cell has to count the crossing - it froze at its 1s floor for the whole
   # five seconds before that.
   check("%ds left" % maxi(1, g.crossing_seconds_left()) in g.hud.text and g.crossing_seconds_left() > 1, "crossing HUD counts the crossing, not the stopped chapter clock")
   g.input_action(-1);g.update_hud()
   check(g.progress_label.text.ends_with("RIGHT/→ TO CENTER" if g.options.buttons else "SWIPE RIGHT/→ TO CENTER"), "left lane live HUD points right")
   g.input_action(1);g.input_action(1);g.update_hud()
   check(g.progress_label.text.ends_with("LEFT/← TO CENTER" if g.options.buttons else "SWIPE LEFT/← TO CENTER"), "right lane live HUD points left")
   g.input_action(-1);g.update_hud()
   check(g.progress_label.text.ends_with("PEARL SAVES AT EXIT"), "returning to center restores the save cue")
   var runs=g.totals.runs
   step(2)
   check(g.entities.size()==2 and g.entities[0].position.z < -3.9 and g.pieces.size()==3,"no random spawns or early reward")
   var z=g.entities[0].position.z;var t=g.unlock_time;var elapsed=g.elapsed
   g.toggle_pause();g._process(2)
   # C2399o added the seconds left to this line: the paused player on the one
   # playable crossing could read the percentage and the lane but not the
   # clock, which the auto crossings' cards and the HUD cell both carry.
   check("Crossing %d%% · %ds left · Center lane clear" % [int(t / 5 * 100), maxi(1, ceili(5.0 - t))] in g.message.text and "Next: Shadow Comet · Hearts 3" in g.message.text,"pause names the active crossing, its seconds left, safe lane, destination and hearts")
   check("Path to Tide Pearl" not in g.message.text,"pause does not show the finished chapter objective")
   check(g.message.text.begins_with("PAUSED - Pearl saves at the exit.\n") and g.pieces.size()==3,"pause names the future save without claiming an early reward")
   var expected_controls := "Left wave: JUMP or Space.\nRight arch: SLIDE or Down." if g.options.buttons else "Left wave: swipe up or Space.\nRight arch: swipe down or Down key."
   check(g.message.text.ends_with(expected_controls),"pause links both playable crossing hazards to their authored sides and active inputs")
   for move in [-1, 0, 1]:
    g.toggle_pause()
    if move != 0: g.input_action(move)
    g.toggle_pause()
    for destination in ["menu", "restart"]:
     g.request_discard(destination)
     var hint: String = ["move right to center.", "stay in the center.", "move left to center."][move+1]
     check(g.message.text.ends_with("You lose the unsaved Tide Pearl.\nKeep Run: " + hint), "Pearl discard names the right safe route and unsaved piece for every lane")
     check(g.unlock_time==t and g.pieces.size()==3 and g.lane==move+1, "confirmation preserves lane, freeze and old checkpoint")
    g.on_action()
    if move != 0: g.input_action(-move)
    g.toggle_pause()
   g.input_action(-1)
   check(g.entities[0].position.z==z and g.unlock_time==t and g.elapsed==elapsed and g.lane==1,"paused exit freezes input time hazards")
   root.size=Vector2i(844,390);await process_frame
   check(g.unlock_time==t,"resize does not advance exit")
   g.toggle_pause()
   check(g.message.text.ends_with("Use center. Pearl saves at the far end.") and g.pieces.size()==3,"resuming restores the safe lane and save-point cues without awarding the Pearl")
   step(3.1)
   check(g.level==4 and g.pieces==g.PIECES.slice(0,4) and not g.unlock,"clear lane completes once")
   check(g.totals.runs==runs+1,"one completion record")
   g.load_checkpoint();check(g.level==4 and g.pieces.size()==4,"completion checkpoint")
 # A new center target does not mean the runner has reached the safe lane.
 for direction in [-1, 1]:
  sea(); g.input_action(direction); step(0.7)
  g.input_action(-direction); g._process(1.0/60)
  check(g.lane==1 and absf(g.player.position.x)>1.2 and g.progress_label.text.ends_with("MOVING TO CENTER"), "HUD distinguishes steering toward center from arriving there")
  g.toggle_pause()
  var frozen_x: float = g.player.position.x
  var frozen_time: float = g.unlock_time
  check("Moving to center" in g.message.text, "Pause names the center movement in progress")
  for destination in ["menu", "restart"]:
   g.request_discard(destination)
   check(g.message.text.ends_with("Keep Run: finish moving to center."), "Keep Run does not claim the runner is already inside center")
  g._process(0.5)
  check(g.player.position.x==frozen_x and g.unlock_time==frozen_time, "all cards keep the same crossing state")
  g.on_action();step(0.3)
  check(g.hearts==3 and g.progress_label.text.ends_with("PEARL SAVES AT EXIT"), "reaching center restores the save cue without altering the crossing")
 # A grounded wave hit; last life returns to old checkpoint, no pearl.
 g.options.buttons=false
 sea();g.hearts=1;g.input_action(-1);var runs=g.totals.runs
 g.toggle_pause()
 check("Next: Shadow Comet · Last heart" in g.message.text and "Hearts 1" not in g.message.text,"wave lane pause warns when one more hit would end the attempt")
 check("Swipe right/→ to center" in g.message.text and g.lane==0,"wave lane pause names the safe right gesture and key")
 g.toggle_pause();step(2.7)
 check(not g.unlock and not g.running and g.hearts==0 and g.pieces.size()==3 and g.action.text=="RETRY CHECKPOINT","fallible wave and no early pearl")
 check("3 of 5 bridge pieces safe.\nTide Pearl not saved.\nTake center to the far end.\nLeft wave: swipe up or Space." in g.message.text, "wave defeat names the unsaved Pearl, safe lane and left-lane jump")
 check(g.totals.runs==runs+1,"one death record")
 g._process(3);check(g.totals.runs==runs+1,"no duplicate death")
 g.load_checkpoint();check(g.level==3 and g.pieces.size()==3,"reload before completion retains sea")
 g.on_action();check(g.gate==null and g.running and not g.unlock and g.level==3 and g.hearts==3,"retry sea not exit")
 g.options.buttons=true
 sea();g.hearts=1;g.input_action(1)
 g.toggle_pause()
 check("Next: Shadow Comet · Last heart" in g.message.text,"arch lane pause keeps the same last-heart warning for buttons")
 check("LEFT/← to center" in g.message.text and g.lane==2,"arch lane pause names the safe left button and key")
 g.toggle_pause();step(4.2)
 check(g.pieces.size()==3 and g.action.text=="RETRY CHECKPOINT" and "Tide Pearl not saved.\nTake center to the far end.\nRight arch: SLIDE or Down." in g.message.text,"arch defeat retains checkpoint and gives the matching right-lane slide advice")
 sea();g.input_action(-1);g.toggle_pause()
 check("RIGHT/→ to center" in g.message.text and g.lane==0,"wave lane pause names the safe right button and key")
 g.toggle_pause()
 # The pause card points out a near hazard only in the current lane.
 g.options.buttons = true
 sea();step(2.0);g.input_action(-1);g.toggle_pause()
 check("Left wave ahead: JUMP or Space.\nRight arch: SLIDE or Down." in g.message.text, "near wave is first when paused in its lane")
 g.options.buttons = false
 sea();step(3.4);g.input_action(1);g.toggle_pause()
 check("Right arch ahead: swipe down or Down key.\nLeft wave: swipe up or Space." in g.message.text, "near arch is first and names the active swipes")
 sea();step(2.9);g.input_action(-1);g.toggle_pause()
 check("Left wave ahead" not in g.message.text, "a wave already passed does not warn again")
 # A scripted crossing has no hazard instructions.
 g.mode="story";g.level=0;g.pieces=[];g.start_level();g.begin_unlock();g.toggle_pause()
 check(g.message.text.begins_with("PAUSED - your run is frozen.\nBridge crossing:") and g.message.text.ends_with("No moves needed.\nMoon Dew Vial saves on arrival.") and "Waves:" not in g.message.text,"scripted crossing says no input is needed")
 g.toggle_pause();step(5.1)
 check(g.level==1 and not g.unlock,"scripted crossing advances without input")
 # Same ordinary jump and slide controls/thresholds. No bonus farm.
 sea();g.input_action(-1);step(2.2);g.input_action(0);step(0.6)
 check(g.hearts==3 and g.jump_bonus==0 and g.risk_bonus==0,"jump wave without exit bonus")
 sea();g.input_action(1);step(3.6);g.input_action(2);step(0.6)
 check(g.hearts==3 and g.slide_time>0 and g.collected==0,"slide arch without pickups")
 sea();g.input_action(-1);step(2.7)
 check(g.hearts==2 and g.playable_sea_exit() and g.status_label.text=="LEFT WAVE HIT: -1 HEART (2 LEFT)","surviving a wave names the left hazard without ending the crossing")
 sea();g.input_action(1);step(4.2)
 check(g.hearts==2 and g.playable_sea_exit() and g.status_label.text=="RIGHT ARCH HIT: -1 HEART (2 LEFT)","surviving an arch names the right hazard without ending the crossing")
 sea();g.shield=true;g.input_action(-1);step(2.7)
 check(g.hearts==3 and not g.shield and g.playable_sea_exit() and g.status_label.text=="LEFT WAVE BLOCKED · SHIELD USED","shield names the wave it blocked and saves all hearts")
 sea();g.shield=true;g.input_action(1);step(4.2)
 check(g.hearts==3 and not g.shield and g.playable_sea_exit() and g.status_label.text=="RIGHT ARCH BLOCKED · SHIELD USED","shield names the arch it blocked and saves all hearts")
 sea();g.hearts=2;g.guard=0.8;g.input_action(-1);step(0.1)
 check(g.guard<0.8 and g.player.position.x<0,"ordinary guard and movement progress")
 g.toggle_pause();g.request_discard("restart");g.request_discard("restart")
 check(g.gate==null and g.level==3 and not g.unlock and g.pieces.size()==3,"discard restart retains prior checkpoint")
 sea();g.return_menu();check(not g.running and not g.unlock and g.entities.is_empty() and g.gate==null,"menu cleans exit")
 g.mode="story";g.level=4;g.pieces=g.PIECES.slice(0,4);g.start_level();g.begin_unlock()
 check(g.message.text=="ECLIPSE KEY opens the Palace.\nIt breaks one Guardian light.","key crossing names the benefit before the fight")
 # Story and Mission independently own max HP; reset never stacks key effect.
 g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level()
 check(g.boss_hp==3 and g.guardian_max_hp()==3 and "The Eclipse Key breaks one Guardian light." in g.message.text,"key visibly weakens story")
 check("Match its lane. Shield open: FIRE/F." in g.message.text,"palace opening teaches when, where and how to fire")
 g.update_hud();check("Guardian 3 / 3" in g.hud.text,"story correct max display")
 g.guardian_feedback_time=.9;g.toggle_pause();g.update_hud()
 check("PAUSED" in g.message.text,"combat feedback cannot clear pause message")
 g.toggle_pause();g.hearts=1;g.guard=0;g.hurt();g.update_hud()
 check("silver bell" in g.message.text,"combat feedback cannot clear death message")
 g.boss_hp=1;g.start_level();check(g.boss_hp==3,"retry resets not stacks")
 g.mode="mission";g.start_level();g.mission_phase=2;g.update_hud()
 check(g.boss_hp==4 and g.guardian_max_hp()==4 and "Guardian 4 / 4" in g.hud.text,"mission remains four")
 g.boss=g.create_guardian();g.spawn_time=999;g.boss_clock=2.5;g._process(.01)
 g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane]
 for n in range(3):
  g.fire_time=0;g.input_action(3);step(.3)
 check(g.boss_hp==2 and g.boss_hits==2,"mission still two hits per window")
 g.boss_clock=4.79;g._process(.02);g.boss_clock=7.19;g._process(.02)
 g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane];g.boss.position.x=g.player.position.x
 for n in range(2):
  g.fire_time=0;g.input_action(3);step(.3)
 check(g.finale and g.running,"mission win opens the star-storm finale")
 step(6)
 check(not g.running and g.message.text.begins_with("MISSION COMPLETE"),"mission four hits completes second window")
 var caught: int = g.finale_stars
 var bonus_note := "Bonus stars are optional." if caught == 0 else "%d bonus %s caught." % [caught, "star" if caught == 1 else "stars"]
 check("Guardian calmed. " + bonus_note in g.message.text,"mission results frame starlight as a bonus")
 check(g.history[0].outcome.begins_with("Mission complete! Mochi gathered"),"mission keeps its stored outcome")
 # W26 cycle 693: starlight points read as their own breakdown line, not as distance.
 g.finale_stars=7;g.score=470;g.collected=4;g.chain_bonus=0;g.jump_bonus=0;g.risk_bonus=0
 check(g.score_breakdown()=="Distance: 200 pts · Treats: 200 pts\n+70\u00a0starlight","breakdown names starlight apart from distance")
 g.finale_stars=0
 check(g.score_breakdown()=="Distance: 270 pts · Treats: 200 pts","no starlight line without catches")
 print("PEARL_KEY failures=",failures);quit(failures)
