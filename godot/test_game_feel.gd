extends SceneTree
# W16 game feel (plan week 16): hit-stop, bursts and camera shake, gated
# behind the quality setting and reduced motion; machine-measured perf
# budget only, no device clearance.
func _init():call_deferred("run")
func avg_process_frames(n):
 var total=0.0
 for i in range(n):
  await process_frame
  total+=Performance.get_monitor(Performance.TIME_PROCESS)
 return total/n
func run():
 # Gated: light quality disables every effect.
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 # Production order: options are applied before the run starts, so a light-mode
 # player never gets the W26 cycle 48 run-start GO! burst either.
 g.mode="story";g.level=0;g.options.light=true;g.apply_options();g.start_level()
 # W26 cycle 699: light mode still names the start moment in the text channel.
 assert(g.pickup_feedback=="GO!" and g.pickup_feedback_time>0.0,"light quality gets the GO! text")
 assert(g.run_fade==null,"light quality skips the start fade")
 g.hurt()
 await process_frame
 assert(g.find_children("FeelBurst","Node3D",true,false).is_empty(),"light quality skips bursts")
 assert(g.shake==0.0 and Engine.time_scale==1.0,"light quality skips shake and hit-stop")
 # W26 cycle 700: the hit-direction band is information, not juice - light
 # mode gets the one-shot side fade while the full-screen flash stays gated.
 g.guard=0;g.hurt(1.0)
 await process_frame
 assert(g.hurt_edge!=null and g.hurt_edge.visible,"light quality still shows the hit direction band")
 assert(absf(g.hurt_edge.anchor_left-0.62)<0.001 and absf(g.hurt_edge.anchor_right-1.0)<0.001,"a right-side hit paints the right band")
 assert(g.hurt_edge_t<0.35 and g.hurt_edge_t>0.0,"the band fades under light quality")
 assert(g.hurt_flash==null,"light quality keeps the full-screen flash gated")
 assert(g.dimmer.get_index()<g.hurt_edge.get_index() and g.hurt_edge.get_index()<g.hud.get_index(),"light quality hit band stays behind the readouts")
 # W26 cycle 702: the magnet aura dims out over 0.4s for everyone; it used
 # to pop out of existence on the expiry frame outside full motion.
 g.magnet_time=1.0
 await process_frame
 assert(g.magnet_ring!=null,"magnet aura ring exists while the magnet is active")
 await process_frame
 g.magnet_time=0.0;g.magnet_fade_t=0.2
 await process_frame
 assert(g.magnet_ring.visible,"light quality keeps the aura through its fade")
 var ring_alpha: float = g.magnet_ring.material_override.albedo_color.a
 assert(ring_alpha<0.54 and ring_alpha>0.05,"the aura dims partway through the fade")
 g.magnet_fade_t=0.001
 await process_frame
 await process_frame
 assert(not g.magnet_ring.visible and absf(g.magnet_ring.material_override.albedo_color.a-0.55)<0.001,"the aura hides and re-arms after the fade")
 # W26 cycle 703: a shield save fades the bubble out for everyone; outside
 # full motion there is no expanding pop, but the dim-out still plays.
 g.guard=0;g.shield=true
 await process_frame
 assert(g.shield_bubble!=null and g.shield_bubble.visible,"shield bubble shows while held")
 g.hurt()
 await process_frame
 assert(not g.shield and g.pickup_feedback=="SHIELD SAVED YOU","the save consumes the shield")
 assert(g.shield_pop_t>0.0,"the save fade runs under light quality")
 g.shield_pop_t=0.175
 await process_frame
 assert(g.shield_bubble.visible,"light quality keeps the bubble through its save fade")
 assert(g.shield_bubble.scale==Vector3.ONE,"light quality skips the expanding pop")
 var pop_alpha: float = g.shield_bubble.material_override.albedo_color.a
 assert(pop_alpha<=0.30 and pop_alpha>0.05,"the bubble dims partway through the save fade")
 g.shield_pop_t=0.001
 await process_frame
 await process_frame
 assert(not g.shield_bubble.visible and g.shield_bubble.scale==Vector3.ONE,"the bubble hides after the save fade")
 # W26 cycle 706: the flinch is feel-gated - light quality keeps Run.
 g.hearts=2;g.guard=0;g.hurt()
 await process_frame
 assert(g.current_action!="HitReact" and g.react_t==0.0,"light quality skips the HitReact flinch")
 # W26 cycle 709: the takeoff clip is feel-gated - light quality goes
 # straight to the air pose as before.
 g.input_action(0)
 await process_frame
 assert(g.takeoff_t==0.0 and g.current_action=="Jump_Idle","light quality skips the takeoff clip")
 assert(g.player_shadow.scale.x<1.0,"light quality keeps the landing-spot shadow")
 # W26 cycle 710: the landing clip is feel-gated too - light quality hands
 # straight back to Run on touchdown. Frame-based wait: a real-time wait
 # leaves later instances' frame budget at the mercy of machine load.
 var land_frames=0
 while g.height>0.05 and land_frames<600: await process_frame; land_frames+=1
 await process_frame
 assert(g.land_t==0.0 and g.current_action=="Run","light quality skips the landing clip")
 g.queue_free();await process_frame
 # Effects on: hurt triggers burst, shake and a brief hit-stop that restores.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.mode="story";g.level=0;g.start_level();g.apply_options()
 assert(g.pickup_feedback!="GO!","full motion keeps the pop, not the text")
 assert(g.run_fade.visible and g.run_fade.get_index()<g.hud.get_index() and g.run_fade.get_index()<g.controls.get_index(),"world fades in behind the controls and HUD")
 assert(g.run_fade.mouse_filter==Control.MOUSE_FILTER_IGNORE,"the startup fade does not block touch controls")
 var original_elapsed: float = g.elapsed
 g.hearts=1;g.elapsed=TAU*0.75/6.0;g.update_hud()
 assert(g.hud.modulate.g >= 0.51 and g.hud.modulate.r == 1.0 and "Last heart" in g.hud.text,"the pulse trough keeps the stats bright and the health warning explicit")
 g.elapsed=TAU*0.25/6.0;g.update_hud()
 assert(g.hud.modulate.is_equal_approx(Color.WHITE),"full motion still reaches the same pulse peak")
 g.options.motion=true;g.update_hud()
 assert(g.hud.modulate.is_equal_approx(Color(1.0,0.75,0.75)),"reduced motion keeps the original steady tint")
 g.options.motion=false;g.hearts=3;g.elapsed=original_elapsed;g.update_hud()
 # The feel windows below wait in real time with the runner idle. On a slow
 # renderer a stray hazard could end the run and leave the later cues unbuilt,
 # which surfaced as a Nil crash rather than a failed check.
 g.hearts=99
 g.spawn_time=9999.0
 # W26 cycle 741: the collect-spark pass must not erase the HUD tint.
 g.spawn_collect_spark(g.player.position)
 g.hud_pulse_score=g.score-12.0
 g.update_feel(1.0/60.0)
 assert(g.collect_sparks.size()==1 and g.hud.self_modulate.b<0.8 and g.hud.scale.x>1.0,"a score jump paints and scales the HUD while a spark is active")
 assert(g.collect_sparks[0].node.get_index()<g.hud.get_index() and g.collect_sparks[0].node.mouse_filter==Control.MOUSE_FILTER_IGNORE,"pickup spark flies behind readouts without intercepting controls")
 g.options.motion=true
 g.update_feel(1.0/60.0)
 assert(g.hud.self_modulate==Color.WHITE and g.hud.scale==Vector2.ONE and g.hud_pulse==0.0,"reduced motion clears the active pulse")
 g.options.motion=false
 await avg_process_frames(40) # warm-up: world build spikes settle
 var baseline=await avg_process_frames(60)
 # Clear the W26 cycle 48 run-start GO! burst so the hurt check counts only
 # the hurt burst (the GO! spark is intended behavior, tested separately).
 for old_burst in g.find_children("FeelBurst","Node3D",true,false): old_burst.queue_free()
 await process_frame
 g.hurt()
 # hit-stop runs for 80ms, which can be shorter than one frame on a software
 # renderer, so this used to assert a state that had already ended on a slow
 # machine (reported as FAIL or TIMEOUT depending on speed). Check the start,
 # the slowed clock and the guard where they are set, then the restoration.
 assert(g.hit_stop_active,"hit-stop engages")
 assert(Engine.time_scale<1.0,"hit-stop slows the clock while it runs")
 var hit_stop_clock: float = Engine.time_scale
 g.hit_stop(0.08)
 assert(g.hit_stop_active and Engine.time_scale==hit_stop_clock,"a second hit-stop does not restack the clock")
 await process_frame
 assert(g.find_children("FeelBurst","Node3D",true,false).size()==1,"hurt spawns one burst")
 assert(g.shake>0.2,"hurt shakes the camera")
 await create_timer(0.3,true,false,true).timeout
 assert(Engine.time_scale==1.0 and not g.hit_stop_active,"hit-stop restores the clock")
 var with_effects=await avg_process_frames(60)
 # Budget is relative: effects may add at most ~50% over the warm baseline
 # (llvmpipe frame times are far above device budgets, so no absolute cap).
 assert(with_effects<baseline*1.5+0.002,"feel effects hold the frame budget (baseline %.5f with %.5f)" % [baseline,with_effects])
 await create_timer(0.8,true,false,true).timeout
 assert(g.find_children("FeelBurst","Node3D",true,false).is_empty(),"bursts retire after their life")
 assert(g.camera.position==g.FEEL_CAMERA_BASE,"camera settles back")
 # W26 cycle 700: full motion paints the band on the hit side too.
 g.guard=0;g.hurt(-1.0)
 # hurt() paints these itself; a frame later a long frame can outlive the fade.
 assert(g.hurt_edge.visible and g.hurt_edge.anchor_left<0.001 and absf(g.hurt_edge.anchor_right-0.38)<0.001,"full motion paints the left band on a left-side hit")
 assert(g.hurt_flash.visible,"full motion keeps the full-screen flash")
 await process_frame
 assert(g.dimmer.get_index()<g.hurt_flash.get_index() and g.hurt_flash.get_index()<g.hurt_edge.get_index() and g.hurt_edge.get_index()<g.hud.get_index(),"full-motion hit cues compose in front of dimming, behind the readouts")
 # W26 cycle 702: full motion keeps the same aura fade, with its motion.
 g.magnet_time=1.0
 await process_frame
 await process_frame
 g.magnet_time=0.0;g.magnet_fade_t=0.2
 await process_frame
 assert(g.magnet_ring.visible and g.magnet_ring.material_override.albedo_color.a<0.55,"full motion keeps the aura fade")
 # W26 cycle 703: full motion keeps the bubble save fade.
 g.guard=0;g.shield=true
 await process_frame
 g.hurt()
 await process_frame
 assert(g.shield_bubble.visible and g.shield_pop_t>0.0,"full motion keeps the bubble save fade")
 # W26 cycle 706: a surviving hit plays the shipped HitReact flinch, then
 # Run resumes once the lockout ends.
 g.hearts=3;g.guard=0;g.hurt()
 await process_frame
 assert(g.current_action=="HitReact" and g.react_t>0.0,"a surviving hit plays the HitReact flinch")
 assert(g.find_children("FeelBurst","Node3D",true,false).size()>=1,"the hit burst still fires")
 await create_timer(0.7,true,false,true).timeout
 assert(g.current_action=="Run" and g.react_t==0.0,"Run resumes after the flinch")
 # W26 cycle 709: a jump opens with the shipped takeoff clip, holds the air
 # pose, and lands back into Run. All waits are frame-based: headless FPS is
 # uncapped, so real-time waits drift against game time.
 # C2018: these waits are frame-based, and on a software renderer one frame can
 # be longer than the takeoff, landing or slide clip it is meant to observe.
 # Slow the game clock so a frame always spans less game time than the clips.
 Engine.time_scale=0.25
 # C2019b: step the jump arc with a fixed delta. On a loaded box a headless
 # frame can be longer than the takeoff, air or landing clip it is meant to
 # observe, which skipped the air pose entirely (this assert failed on the
 # unmodified tree at 00:05). Fixed steps keep every clip observable.
 var step: float = 1.0/60.0
 g.set_process(false)
 g.input_action(0)
 g._process(step)
 assert(g.current_action=="Jump" and g.takeoff_t>0.0,"a jump opens with the takeoff clip")
 var air_steps=0
 while g.takeoff_t>0.0 and air_steps<600: g._process(step); air_steps+=1
 assert(g.current_action=="Jump_Idle" and g.height>0.05,"the air pose holds after takeoff")
 # W26 cycle 717: the landing-spot shadow spreads and fades with height,
 # then hugs the road again on touchdown - in every motion mode.
 assert(g.player_shadow.scale.x<0.95 and g.player_shadow.material_override.albedo_color.a<0.28,"the shadow spreads mid-jump")
 # The air pose has to hold across the arc, not just on one frame.
 var hold_steps=0
 var pose_steps=0
 while g.height>0.05 and hold_steps<600:
  g._process(step); hold_steps+=1
  if g.current_action=="Jump_Idle": pose_steps+=1
 assert(pose_steps>=5,"the air pose holds across the arc")
 # W26 cycle 710: touchdown plays the shipped landing clip briefly, then Run.
 assert(g.current_action=="Jump_Land" and g.land_t>0.0,"touchdown plays the landing clip")
 var run_frames=0
 while g.current_action=="Jump_Land" and run_frames<600: g._process(step); run_frames+=1
 assert(g.current_action=="Run" and g.land_t==0.0,"Run resumes after the landing clip")
 assert(g.player_shadow.scale.x==1.0 and absf(g.player_shadow.material_override.albedo_color.a-0.3)<0.001,"the shadow hugs the road on the ground")
 # W26 cycle 714: a slide entry squashes like takeoff and landing do, then
 # the scale settles while the Duck clip holds.
 g.input_action(2)
 g._process(step)
 assert(g.current_action=="Duck" and g.squash_t>0.0 and g.squash_amp<0.0,"a slide entry squashes")
 var squash_frames=0
 while g.squash_t>0.0 and squash_frames<600: g._process(step); squash_frames+=1
 assert(g.player.scale==Vector3.ONE,"the slide squash settles")
 # W26 cycle 715: the release springs back with a small stretch, then
 # settles into Run.
 var release_frames=0
 while g.slide_time>0.0 and release_frames<900: g._process(step); release_frames+=1
 assert(g.squash_t>0.0 and g.squash_amp>0.0,"the slide release stretches")
 release_frames=0
 while g.squash_t>0.0 and release_frames<600: g._process(step); release_frames+=1
 assert(g.player.scale==Vector3.ONE and g.current_action=="Run","the slide release settles into Run")
 # W26 cycle 713: the launch-pad crossing hop opens with the takeoff clip
 # and meets the ground with the landing clip, like an ordinary jump.
 g.options.sound=false;g.stop_audio()
 g.begin_unlock()
 var hop_frames=0
 while g.takeoff_t==0.0 and hop_frames<900: g._process(step); hop_frames+=1
 assert(g.current_action=="Jump","the crossing hop opens with the takeoff clip")
 var shadow_frames=0
 while g.height<1.0 and shadow_frames<600: g._process(step); shadow_frames+=1
 assert(g.player_shadow.scale.x<0.85 and g.player_shadow.material_override.albedo_color.a<0.24,"the launch-pad hop updates the shadow in the air")
 hop_frames=0
 while g.land_t==0.0 and hop_frames<900: g._process(step); hop_frames+=1
 assert(g.current_action=="Jump_Land","the crossing hop lands with the landing clip")
 assert(is_equal_approx(g.player_shadow.scale.x,1.0),"the launch-pad shadow restores at touchdown")
 # Back to real time for the sections that measure lockouts in game seconds.
 Engine.time_scale=1.0
 g.set_process(true)
 g.queue_free();await process_frame
 # W26 cycle 708: a moonlight shot throws the shipped Punch clip in full
 # motion, hands back to Run, and stays a plain shot under light quality.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level()
 g.options.sound=false;g.stop_audio()
 await process_frame
 g.input_action(3)
 assert(g.current_action=="Punch" and g.react_t>0.0,"a guardian shot throws a punch")
 # Poll the lockout instead of assuming real time and game time match.
 var punch_frames=0
 while g.current_action=="Punch" and punch_frames<900: await process_frame; punch_frames+=1
 assert(g.current_action=="Run","Run resumes after the punch")
 # W26 cycle 711: a landed hit flashes the guardian's body in full motion,
 # then the state art returns. The boss clock and lane are pinned mid-window
 # so the shot connects deterministically.
 g.boss_clock=3.0;g.boss_lane=1;g.boss.position.x=0.0
 while g.fire_time>0.0: await process_frame
 g.input_action(3)
 var hp_before: int = g.boss_hp
 var flash_frames=0
 while g.boss_flash_t==0.0 and flash_frames<600: g.boss_clock=3.0;g.boss_lane=1; await process_frame; flash_frames+=1
 assert(g.boss_flash_t>0.0 and g.boss.material_override.albedo_color==Color("ffd9a0"),"a landed hit flashes the guardian")
 assert(g.boss_hp==hp_before-1,"the hit still lands")
 while g.boss_flash_t>0.0: g.boss_clock=3.0; await process_frame
 await process_frame
 var restored: Color = Color("69533c") if g.boss_hits>=2 else Color("526463")
 assert(g.boss.material_override.albedo_color==restored,"the state art returns after the flash")
 g.options.light=true;g.apply_options()
 while g.fire_time>0.0: await process_frame
 g.input_action(3)
 assert(g.current_action=="Run","light quality skips the punch")
 hp_before=g.boss_hp
 flash_frames=0
 while g.boss_hp==hp_before and flash_frames<600: g.boss_clock=3.0;g.boss_lane=1; await process_frame; flash_frames+=1
 assert(g.boss_hp==hp_before-1 and g.boss_flash_t==0.0,"light quality skips the guardian flash")
 g.options.light=false;g.apply_options()
 # W26 cycle 712: a shot into the closed shield pops the eclipse ring in
 # full motion; light quality keeps the ring steady. Clock pinned at 10.0s:
 # closed window, center lane.
 g.boss_clock=10.0;g.boss.position.x=0.0
 while g.fire_time>0.0: await process_frame
 g.input_action(3)
 var pop_frames=0
 while g.boss_ring_pop_t==0.0 and pop_frames<600: g.boss_clock=10.0; await process_frame; pop_frames+=1
 g.boss_clock=10.0; await process_frame # the absorb sets the timer; the scale pass reads it next frame
 assert(g.boss_ring_pop_t>0.0 and g.boss.get_node("EclipseRing").scale.x>1.02,"a blocked shot pops the shield ring")
 while g.boss_ring_pop_t>0.0: g.boss_clock=10.0; await process_frame
 assert(g.boss.get_node("EclipseRing").scale.x==1.0,"the ring settles after the pop")
 g.options.light=true;g.apply_options()
 while g.fire_time>0.0: await process_frame
 g.input_action(3)
 pop_frames=0
 while g.entities.any(func(e): return e.get_meta("kind","")=="shot") and pop_frames<600: g.boss_clock=10.0; await process_frame; pop_frames+=1
 assert(g.boss_ring_pop_t==0.0 and g.boss.get_node("EclipseRing").scale.x==1.0,"light quality skips the ring pop")
 g.input_action(2)
 await process_frame
 assert(g.squash_t==0.0 and g.player.scale==Vector3.ONE,"light quality skips the slide squash")
 var light_slide_frames=0
 while g.slide_time>0.0 and light_slide_frames<900: await process_frame; light_slide_frames+=1
 assert(g.squash_t==0.0 and g.player.scale==Vector3.ONE,"light quality skips the slide release")
 # W26 cycle 716: the killing blow's flash restores even after the fight
 # loop hands off to the finale (the art pass no longer runs there).
 g.options.light=false;g.apply_options()
 g.boss_hp=1
 g.boss_clock=3.0;g.boss_lane=1;g.boss.position.x=0.0
 while g.fire_time>0.0: await process_frame
 g.input_action(3)
 var fin_frames=0
 while not g.finale and fin_frames<600: g.boss_clock=3.0;g.boss_lane=1; await process_frame; fin_frames+=1
 assert(g.finale,"the killing blow starts the finale")
 fin_frames=0
 while g.boss_flash_t>0.0 and fin_frames<600: await process_frame; fin_frames+=1
 assert(g.boss_flash_t==0.0 and g.boss.material_override.albedo_color!=Color("ffd9a0"),"the flash restores inside the finale")
 g.queue_free();await process_frame
 # W26 cycle 718: the landing-spot shadow hides with Mochi on the kindness
 # encounters (the run loop's visibility sync stops under the beat card).
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.mode="story";g.level=2;g.pieces=["dew","lantern"];g.options.sound=false;g.start_level();g.stop_audio()
 g.elapsed=26.0-1.0/60.0
 var enc_frames=0
 while not g.pending_advance and enc_frames<600: await process_frame; enc_frames+=1
 assert(g.pending_advance and not g.player.visible,"the kindness encounter hides Mochi")
 assert(not g.player_shadow.visible,"the shadow hides with Mochi on the encounter")
 g.queue_free();await process_frame
 # W26 cycle 719: the results count-up ticks the breakdown alongside the
 # points - the lines add up mid-count and settle on the final breakdown.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.mode="normal";g.pieces=[];g.options.sound=false;g.start_level();g.stop_audio()
 await process_frame
 g.score=237;g.distance=180;g.collected=2;g.chain_bonus=20;g.jump_bonus=15;g.risk_bonus=10
 g.elapsed=47.0
 g.hearts=1;g.guard=0.0;g.hurt()
 assert(g.message.text.contains("0\u00a0pts / 0m / 0\u00a0treats / 0s"),"the results first paint starts all counters together")
 assert(g.message.text.contains("Distance: 0 pts · Treats: 0 pts"),"the first breakdown matches zero points")
 assert(g.format_breakdown_parts([1, 50, 0, 0, 0, 0]) == "Distance: 1 pt · Treats: 50 pts", "one distance point uses the singular unit")
 var opening_back_y: float = g.story_back.size.y
 for i in range(30): await process_frame
 # W26 cycle 720: the run time ticks with the same ease as the other
 # numbers during the count-up instead of sitting at its final value.
 var tick_f: float = clampf(g.beat_countup_t, 0.0, 1.0)
 var tick_e: float = 1.0 - (1.0 - tick_f) * (1.0 - tick_f)
 var expected_time: String = g.format_hud_elapsed(int(round(47 * tick_e)))
 # C1834: the card now opens with the cause, so find the totals row by its
 # content instead of a fixed line index.
 var mid_lines: PackedStringArray = g.message.text.split("\n")
 var pts_idx := -1
 for i in range(mid_lines.size()):
  if "pts /" in mid_lines[i] or " pt /" in mid_lines[i]: pts_idx = i
 assert(pts_idx >= 0, "the results card names the run totals")
 assert(mid_lines[pts_idx].ends_with("/ " + expected_time), "the run time ticks with the count-up")
 var shown_pts: int = int(mid_lines[pts_idx].split(" ")[0].replace(",", ""))
 var breakdown_idx := pts_idx + 1
 while breakdown_idx < mid_lines.size() and not mid_lines[breakdown_idx].begins_with("Distance: "):
  breakdown_idx += 1
 assert(breakdown_idx < mid_lines.size(), "the results card names the distance and treat points")
 var breakdown_lines := [mid_lines[breakdown_idx]]
 if breakdown_idx + 1 < mid_lines.size() and mid_lines[breakdown_idx + 1].begins_with("+"):
  breakdown_lines.append(mid_lines[breakdown_idx + 1])
 var parts_sum := 0
 for ln in breakdown_lines:
  for tok in ln.replace("\u00a0", " ").replace(",", "").split(" "):
   if tok.is_valid_int(): parts_sum += int(tok)
 assert(parts_sum==shown_pts,"the count-up breakdown adds up mid-count")
 var cu_frames=0
 while g.beat_countup_target>=0 and cu_frames<3000: await process_frame; cu_frames+=1
 assert(g.message.text.contains(g.score_breakdown()),"the settled breakdown matches")
 assert(g.story_back.size.y > opening_back_y,"results backing grows to fit the settled bonus row")
 assert(g.message.text.contains("/ 47s"),"the settled run time is the final value")
 assert(absf(g.get("beat_countup_dur")-1.0)<0.001,"an ordinary score counts in 1s")
 g.queue_free();await process_frame
 # W26 cycle 721: hazard action cues hide when the run ends - no stale
 # JUMP / SLIDE / DODGE words hang over the results menu.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.rng.seed=104729
 g.mode="normal";g.pieces=[];g.options.sound=false;g.start_level();g.stop_audio()
 var cue_run_frames=0
 while g.running and cue_run_frames<6000: await process_frame; cue_run_frames+=1
 assert(not g.running,"the seeded run ends")
 var visible_cues=0
 for hazard in g.entities:
  if is_instance_valid(hazard) and hazard.has_meta("action_cue") and hazard.get_meta("action_cue").visible: visible_cues+=1
 assert(visible_cues==0,"no hazard action cue stays visible over the results menu")
 g.queue_free();await process_frame
 # W26 cycle 723: once the run passes the stored best, the HUD names the
 # live record instead of the stale pinned one.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.rng.seed=104729
 g.mode="normal";g.pieces=[];g.options.sound=false
 g.stats["normal"]={"best":1234,"distance":312}
 g.start_level();g.stop_audio()
 await process_frame
 g.update_hud()
 assert(g.hud.text.contains("Best 1,234 pts - 312m"),"below the best the HUD keeps the stored record")
 g.score=1209.0;g.update_hud()
 assert(g.hud.text.contains("Best 1,234 pts - 312m"), "26 points needed is outside the near-record cue")
 g.score=1210.0;g.update_hud()
 assert(g.hud.text.contains("25 pts to beat best"))
 g.score=1234.75;g.update_hud()
 assert(g.hud.text.contains("1 pt to beat best"), "a fractional tie still needs one displayed point")
 g.score=4129.0;g.distance=839.0;g.update_hud()
 assert(g.hud.text.contains("Score + distance records") and g.hud.text.contains("4,129 pts") and g.hud.text.contains("839m"),"the HUD names two broken records and keeps both live numbers")
 g.distance=312.75;g.update_hud()
 assert(g.hud.text.contains("Score record / Best 312m") and not g.hud.text.contains("distance records"),"a fractional distance tie is not a second record")
 g.distance=300.0;g.update_hud()
 assert(g.hud.text.contains("Score record / Best 312m"),"a score record keeps the higher stored distance")
 g.score=1200.0;g.distance=350.0;g.update_hud()
 assert(g.hud.text.ends_with("Distance record · Best 1,234 pts"),"a distance record keeps the higher stored score with its unit")
 g.stats["normal"] = {"best": 1, "distance": 312}
 g.score = 0; g.update_hud()
 assert(g.hud.text.ends_with("Distance record · Best 1 pt"), "one saved point uses the singular unit")
 g.stats["normal"] = {"best": 0, "distance": 312}
 g.update_hud()
 assert(g.hud.text.ends_with("Distance record"), "no score record is invented for a distance-only save")
 g.stats["normal"] = {"best": 1234, "distance": 312}
 g.score = 1200.0
 g.distance=312.0;g.update_hud()
 assert(g.hud.text.contains("Best 1,234 pts - 312m"),"tying distance does not claim a new record")
 g.stats["normal"]={"best":1234,"distance":312,"treats":4,"seconds":30,"runs":1}
 g.distance=350.0;g.guard=0.0;g.hurt()
 assert(g.message.text.begins_with("CLASSIC DISTANCE RECORD") and g.message.text.contains("34 points short!"),"results keep the distance record and the score comparison")
 g.queue_free();await process_frame
 # W26 cycle 725: a held shield shows a soft ground ring on Mochi; it
 # follows the shield state live.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.rng.seed=104729
 g.mode="normal";g.pieces=[];g.options.sound=false;g.start_level();g.stop_audio()
 await process_frame
 var shield_ring=g.get("player_shield_ring")
 assert(not shield_ring.visible,"no ring without a shield")
 g.shield=true
 await process_frame
 assert(shield_ring.visible,"a held shield shows the ring")
 g.guard=0.0;g.hearts=3;g.hurt()
 await process_frame
 assert(not g.shield and not shield_ring.visible,"the ring goes when the shield is spent")
 assert(g.status_label.text == "HIT BLOCKED · SHIELD USED" and g.hearts == 3, "ordinary shield saves name what got spent without taking a heart")
 for shield_case in [["easy", "low", "LOW"], ["normal", "tall", "TALL"], ["hard", "low", "LOW"]]:
  g.mode = shield_case[0]
  g.start_level()
  g.guard = 0.0
  g.shield = true
  g.last_hit_kind = shield_case[1]
  g.hurt()
  g.update_hud()
  assert(g.running and not g.shield and g.hearts == 3)
  assert(g.status_label.text == shield_case[2] + " BLOCK STOPPED · SHIELD USED")
 g.queue_free();await process_frame
 # W26 cycle 726: shield held + magnet running names both on the status
 # line - the time-critical magnet countdown was masked by SHIELD READY.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.rng.seed=104729
 g.mode="normal";g.pieces=[];g.options.sound=false;g.start_level();g.stop_audio()
 await process_frame
 g.shield=true;g.magnet_time=2.4;g.update_hud()
 assert(g.status_label.text.begins_with("SHIELD + MAGNET"),"shield plus magnet names both")
 assert(g.status_back.get_rect().encloses(g.chain_bar.get_rect()),"the magnet meter is backed beneath its status")
 g.magnet_time=1.0;g.update_hud()
 assert(g.status_label.text=="SHIELD + MAGNET 1.0s")
 g.magnet_time=0.8;g.update_hud()
 assert(g.status_label.text=="SHIELD + MAGNET ENDING · 0.8s")
 g.shield=false;g.update_hud()
 assert(g.status_label.text=="MAGNET ENDING · 0.8s")
 g.shield=true
 g.magnet_time=0.0;g.update_hud()
 assert(g.status_label.text=="SHIELD READY · BLOCKS 1 HIT","the standalone shield line says what it absorbs")
 g.chain=1;g.chain_time=3.1;g.update_hud()
 assert(g.status_label.text=="SHIELD + 2 TREATS TO MAGNET · 3.1s", "the first link names the payoff, count and time")
 assert(g.pause_chain_status()=="2 treats to magnet (3.1s)", "pause names the same first-link payoff")
 g.chain=2;g.update_hud()
 assert(g.status_label.text=="SHIELD + 1 TREAT TO MAGNET · 3.1s", "the last link names the payoff without hiding shield or timer")
 g.shield=false;g.update_hud()
 assert(g.status_label.text=="1 TREAT TO MAGNET · 3.1s", "the last link names the payoff without a shield")
 g.magnet_time = 2.4; g.chain_time = 0.4; g.update_hud()
 assert(g.status_label.text == "MAGNET 2.4s · 1 TREAT TO +25 (0.4s)")
 g.shield = true; g.chain_time = 0.07; g.update_hud()
 assert(g.status_label.text == "SHIELD + MAGNET 2.4s\n1 TREAT TO +25 (<0.1s)")
 g.shield = false; g.magnet_time = 0.0; g.chain_time = 3.1; g.update_hud()
 var chain_extent=g.status_label.get_theme_default_font().get_height(g.status_label.get_theme_default_font_size())
 assert(g.status_label.position.y+chain_extent<g.chain_bar.position.y and g.chain_bar.get_rect().end.y<g.message.position.y,"the chain meter fits between status and objective")
 assert(is_equal_approx(g.chain_bar.position.x+90.0,g.status_label.position.x+g.status_label.size.x/2.0),"the timer track aligns with the centered status")
 # C2229: the fill drains across a dim track, so a partial meter shows how much
 # of the window is left instead of a short line with nothing to measure it by.
 assert(g.chain_track != null and g.chain_track.visible == g.chain_bar.visible,"the meter track shows exactly when its fill does")
 assert(is_equal_approx(g.chain_track.position.x,g.chain_bar.position.x) and is_equal_approx(g.chain_track.size.x,180.0),"the track is the full span the fill drains across")
 assert(g.chain_bar.size.x<g.chain_track.size.x,"a partial window leaves part of the track empty")
 g.queue_free();await process_frame
 # Let the magnet expire with and without an independently held shield.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.mode="normal";g.options.sound=false;g.start_level();g.stop_audio()
 g.spawn_time=999.0
 for held in [true, false]:
  g.shield=held;g.magnet_time=0.01;g._process(0.02)
  assert(g.magnet_time==0.0 and g.shield==held and g.pickup_feedback=="MAGNET FADED")
  assert(g.status_label.text==("MAGNET FADED · SHIELD READY" if held else "MAGNET FADED"))
 for count in [1, 2]:
  g.chain=count;g.chain_time=3.2;g.magnet_time=0.01;g._process(0.02)
  assert(g.magnet_time==0.0 and g.chain==count and g.chain_bar.visible)
  assert(g.status_label.text==("MAGNET FADED · 1 TREAT LEFT (3.2s)" if count==2 else "MAGNET FADED · 2 TREATS LEFT (3.2s)"))
 g.shield=true
 for count in [1, 2]:
  g.chain=count;g.chain_time=3.2;g.magnet_time=0.01;g._process(0.02)
  assert(g.shield and g.magnet_time==0.0 and g.chain==count and g.chain_bar.visible)
  assert(g.status_label.text==("SHIELD + 1 TREAT TO MAGNET · 3.2s" if count==2 else "SHIELD + 2 TREATS TO MAGNET · 3.2s"))
 g.shield=false
 g.chain=2;g.chain_time=0.01;g._process(0.02)
 assert(g.chain==0 and g.magnet_time==0.0)
 assert(g.status_label.text=="CHAIN EXPIRED · 1 TREAT SHORT")
 g.shield=true;g.chain=2;g.chain_time=0.01;g._process(0.02)
 assert(g.shield and g.chain==0 and g.magnet_time==0.0)
 assert(g.status_label.text=="SHIELD READY · CHAIN LOST")
 g.shield=false
 g.chain=2;g.chain_time=0.01;g.magnet_time=1.6;g._process(0.02)
 assert(g.chain==0 and is_equal_approx(g.magnet_time,1.58) and g.chain_bar.visible)
 assert(g.status_label.text=="MAGNET 1.6s · CHAIN EXPIRED")
 g._process(0.65)
 assert(g.status_label.text=="MAGNET ENDING · 0.9s · CHAIN EXPIRED")
 g.queue_free();await process_frame
 # W26 cycle 729: a big score stretches the count-up toward 2s.
 g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame
 g.options.motion_system=false;g.options.motion=false;g.options.light=false
 g.rng.seed=104729
 g.mode="normal";g.pieces=[];g.options.sound=false;g.start_level();g.stop_audio()
 await process_frame
 g.score=9000;g.distance=180;g.collected=2;g.elapsed=47.0
 g.hearts=1;g.guard=0.0;g.hurt()
 assert(absf(g.get("beat_countup_dur")-2.0)<0.001,"a big score counts over 2s")
 var big_frames=0
 while g.beat_countup_target>=0 and big_frames<3000: await process_frame; big_frames+=1
 assert(g.message.text.contains("9,000\u00a0pts"),"the long count settles on the final score")
 g.queue_free();await process_frame
 print("GAME_FEEL_TEST_PASS: gating, burst lifecycle, hit-stop restore, camera settle, hit-direction band, frame budget baseline %.5f with %.5f" % [baseline,with_effects])
 Engine.time_scale=1.0
 quit()
