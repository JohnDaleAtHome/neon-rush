extends SceneTree
# W26 cycle 696: the shadow-creep vignette reaches reduced-motion players.
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g)
 await process_frame
 g.set_process(false);g.options.sound=false
 # Full motion: the creep exists and pulses.
 g.mode="chase";g.start_level();g.stop_audio();g.spawn_time=999
 g.shadow_gap=10.0
 g._process(0.05)
 assert(g.shadow_creep!=null and is_instance_valid(g.shadow_creep))
 var full_a=g.shadow_creep.modulate.a
 var ck=clampf((14.0-g.shadow_gap)/11.5,0.0,1.0)
 assert(full_a>=ck*0.69 and full_a<=ck*1.001)
 var pulsed=false
 var prev=full_a
 for t in range(40):
  g._process(1.0/60)
  if abs(g.shadow_creep.modulate.a-prev)>0.001:pulsed=true
  prev=g.shadow_creep.modulate.a
 assert(pulsed)
 # Reduced motion: the same cue, held steady instead of hidden.
 g.options.motion_system=false;g.options.motion=true
 g.start_level();g.stop_audio();g.spawn_time=999
 g.shadow_gap=10.0
 g._process(0.05)
 assert(g.shadow_creep!=null and is_instance_valid(g.shadow_creep))
 var ck2=clampf((14.0-g.shadow_gap)/11.5,0.0,1.0)
 var steady=g.shadow_creep.modulate.a
 assert(abs(steady-ck2*0.85)<0.02)
 for t in range(40):
  g._process(1.0/60)
  var ck3=clampf((14.0-g.shadow_gap)/11.5,0.0,1.0)
  assert(abs(g.shadow_creep.modulate.a-ck3*0.85)<0.02)
 assert(g.shadow_creep.modulate.r==1.0 and g.shadow_creep.modulate.g==1.0)
 # Inside the TOO CLOSE window the steady frame still flushes red.
 g.shadow_gap=5.0
 g._process(0.05)
 assert(g.shadow_creep.modulate.r==1.0 and g.shadow_creep.modulate.g<1.0)
 var ck4=clampf((14.0-g.shadow_gap)/11.5,0.0,1.0)
 assert(abs(g.shadow_creep.modulate.a-ck4*(0.85+0.15*0.6))<0.02)
 # Health stays on the score row and the warning stays on the gap row.
 g.hearts=3;g.shadow_gap=6.01;g.update_hud()
 var rows: PackedStringArray=g.hud.text.split("\n")
 assert(rows.size()==4 and rows[0].ends_with("3 HEARTS") and rows[3]=="Shadow 6.0m · TOO CLOSE in <0.1s")
 assert(g.status_label.text != "GRAB TREATS TO REPEL SHADOW", "the rescue hint stays hidden outside the danger window")
 g.hearts=1;g.shadow_gap=5.99;g.update_hud()
 rows=g.hud.text.split("\n")
 # C1826: the danger row also names the treats that clear the band.
 # C2192: the cue leads so the row clears the pause button.
 assert(rows.size()==4 and rows[0].ends_with("LAST HEART") and rows[3]=="TOO CLOSE! 1 treat · 5.9m")
 g.pickup_feedback_time=0.0;g.chain=0;g.magnet_time=0.0;g.update_hud()
 assert(g.status_label.text=="GRAB TREATS TO REPEL SHADOW", "the live warning gives an action when the status strip is free")
 g.magnet_time=1.5;g.update_hud()
 assert(g.status_label.text=="MAGNET 1.5s", "a live power-up still has priority")
 g.magnet_time=0.0
 g.run_goal=true;g.shadow_gap=14.0;g.update_hud()
 assert(g.progress_label.text=="GOLD EARNED · SHADOW 14.0m BACK" and is_equal_approx(g.chain_bar.size.x,90.0))
 assert(g.chain_bar.position.y>g.progress_label.position.y and g.story_back.get_rect().encloses(g.chain_bar.get_rect()))
 g.magnet_time=1.5;g.pickup_feedback_time=0.0;g.update_hud()
 assert(g.progress_label.text=="GOLD EARNED" and g.status_label.text=="MAGNET 1.5s")
 assert(g.chain_bar.position.y<g.progress_label.position.y)
 g.shadow_gap=5.7;g.elapsed=69.9;g.toggle_pause()
 # C1820: the pause card names the run's closest Shadow gap when it differs
 # from the current one, between the gold line and the power-up line.
 # C1822: inside the TOO CLOSE band the card also names how many treats clear it.
 assert(g.message.text.ends_with("Time 1m 09s · Gold goal met!\nClosest Shadow %.1fm.\n1 more treat to clear TOO CLOSE.\nMagnet 1.5s\nGrab treats to push Shadow back." % g.closest_shadow_gap))
 assert("Shadow 5.7m (too close!)" in g.message.text)
 g._process(1.0)
 assert(g.magnet_time==1.5 and g.elapsed==69.9 and is_equal_approx(g.shadow_gap,5.7))
 g.toggle_pause()
 g.magnet_time=0.0;g.update_hud()
 assert(g.progress_label.text=="SHADOW CLOSE: 5.7m · GOLD EARNED" and g.chain_bar.position.y>g.progress_label.position.y)
 assert(g.story_back.get_rect().encloses(g.chain_bar.get_rect()) and is_equal_approx(g.chain_bar.size.x, 180.0 * 5.7 / 28.0))
 g.shadow_gap=6.0;g.update_hud()
 assert(g.progress_label.text=="GOLD EARNED · SHADOW 6.0m BACK")
 g.shadow_gap=5.7
 g.toggle_pause()
 assert(not "Magnet" in g.message.text)
 g.toggle_pause()
 g.shield=true;g.magnet_time=1.5
 g.toggle_pause()
 assert(g.message.text.ends_with("Shield blocks 1 hit · Magnet 1.5s\nGrab treats. Shield won't stop Shadow."))
 assert("Last heart  /  Shadow 5.7m (too close!)" in g.message.text, "the last-heart warning leads the danger row even with a shield")
 g.toggle_pause();g.guard=0.0;g.hurt()
 assert(not g.shield and g.hearts==1 and is_equal_approx(g.shadow_gap,5.7))
 g.toggle_pause()
 assert(not "Shield blocks 1 hit" in g.message.text and "Magnet 1.5s" in g.message.text)
 g.toggle_pause()
 g.magnet_time=0.0;g.chain=2;g.chain_time=2.25
 g.toggle_pause()
 assert(g.message.text.ends_with("1 treat to magnet (%.1fs)\nGrab treats to push Shadow back." % g.chain_time))
 assert("Last heart  /  Shadow 5.7m (too close!)" in g.message.text)
 g._process(1.0)
 assert(g.chain==2 and g.chain_time==2.25 and is_equal_approx(g.shadow_gap,5.7))
 g.toggle_pause()
 g.chain=0;g.chain_time=0.0
 g.toggle_pause()
 assert(not "1 treat to magnet" in g.message.text and g.message.text.ends_with("Grab treats to push Shadow back."))
 g.toggle_pause()
 g.shield = true
 g.pickup_feedback_time = 0.0
 g.shadow_gap = 6.0
 g.update_hud()
 assert(g.status_label.text == "SHIELD READY · BLOCKS 1 HIT")
 g.shadow_gap = 5.7
 g.update_hud()
 assert(g.status_label.text == "TREATS REPEL SHADOW · SHIELD WON'T")
 g.pickup_feedback = "SHIELD UP"
 g.pickup_feedback_time = 1.0
 g.update_hud()
 assert(g.status_label.text == "SHIELD UP · BLOCKS 1 HIT")
 g.shadow_gap = 2.5
 g._process(0.01)
 assert(not g.running and g.shield and g.hearts == 1 and "Shadow caught you" in g.message.text, "the Shadow can end a run without consuming an equipped shield")
 assert("Shadow caught you: 1 heart left.\nTreats push Shadow back. Shields can't." in g.message.text)
 assert(g.action.text == "RETRY CHASE")
 # Verify the player-visible recovery text, not the internal feedback key.
 g.start_level();g.stop_audio();g.spawn_time=999
 g.shadow_gap=5.5
 g._process(0.01)
 assert(g.running and g.shadow_gap < 6.0 and "TOO CLOSE!" in g.hud.text)
 for destination in ["menu", "restart"]:
  for example in [[6.0, 120.0, 5, "Keep Run: 130m and 5 treats to Gold."], [5.99, 120.0, 5, "Keep Run: Shadow close. Grab treats."], [5.5, 120.0, 5, "Keep Run: Shadow close. Grab treats."], [5.5, 252.0, 9, "Keep Run: 1 treat to Gold."]]:
   g.shadow_gap = example[0];g.distance = example[1];g.collected = example[2]
   g.toggle_pause();g.request_discard(destination)
   assert(g.message.text.split("\n")[1] == example[3])
   g._process(0.3)
   assert(g.shadow_gap == example[0] and g.distance == example[1] and g.collected == example[2])
   g.on_action()
 g.shadow_gap=5.5;g.distance=120.0;g.collected=0
 var rescue = g.box(Vector3.ONE, Vector3(g.LANES[g.lane],1.0,0.65), Color.WHITE)
 rescue.set_meta("kind", "orb")
 g.entities.append(rescue)
 g._process(0.016)
 assert(g.collected == 1 and g.shadow_gap >= 6.0 and not "TOO CLOSE!" in g.hud.text)
 # C1825: the strip names the gap the treat bought, so only the phrase is fixed.
 assert(g.status_label.text.begins_with("TREAT REPELLED SHADOW · ") and g.status_label.text.ends_with("m"))
 var help = load("res://scripts/visuals/how_to_play.gd")
 assert("TREAT REPELLED SHADOW" in help.SECTIONS[4][1].split("\n")[3])
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0,4)
 g.start_level()
 g.shield = true
 g.pickup_feedback_time = 0.0
 g.shadow_gap = 6.0
 g.update_hud()
 assert(g.status_label.text == "SHIELD READY · BLOCKS 1 HIT")
 g.shadow_gap = 5.9
 g.update_hud()
 assert(g.status_label.text == "TREATS REPEL SHADOW · SHIELD WON'T")
 g.magnet_time = 1.5
 g.update_hud()
 assert(g.status_label.text == "SHIELD + MAGNET 1.5s")
 g.magnet_time = 0.0
 g.shadow_gap = 2.5
 g._process(0.01)
 assert(not g.running and g.shield and g.action.text == "RETRY CHECKPOINT")
 assert("Treats push Shadow back. Shields can't.\n4 of 5 bridge pieces safe." in g.message.text)
 print("PASS shadow motion, Chase HUD, and post-gold shadow meter respects magnet priority")
 quit()
