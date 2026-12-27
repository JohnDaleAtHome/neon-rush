extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g);await process_frame
 g.set_process(false);g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level();g.options.sound=false;g.stop_audio()
 for t in range(30):g._process(1.0/60)
 assert(g.guardian_aim_event=="warning" and not g.guardian_aim.launched)
 var age=g.guardian_aim.warning_age
 g.toggle_pause()
 for t in range(300):g._process(1.0/60)
 assert(g.guardian_aim.warning_age==age and not g.guardian_aim.launched)
 g.toggle_pause();g.lane=0;g.player.position.x=g.LANES[0]
 for t in range(61):g._process(1.0/60)
 assert(g.guardian_aim.launched and g.guardian_aim.target_lane==1)
 for t in range(80):g._process(1.0/60)
 assert(g.hearts==3)
 assert(g.last_open and g.guardian_aim_event=="none")
 assert(g.lane == g.boss_lane and g.progress_label.text == "SHIELD OPEN · FIRE NOW (F)")
 g.start_level();assert(not g.guardian_aim.launched and g.guardian_aim.target_lane==-1)
 # Reduced motion keeps the lane paint, held steady instead of pulsing.
 g.options.motion_system=false;g.options.motion=true
 g.start_level();g.options.sound=false;g.stop_audio()
 for t in range(30):g._process(1.0/60)
 assert(g.guardian_aim_event=="warning")
 assert(g.bolt_warn_strip!=null and is_instance_valid(g.bolt_warn_strip))
 # C2223: standing in the aimed lane thickens the fill; the steady reduced
 # motion paint holds that emphasis instead of pulsing it.
 assert(g.guardian_aim.target_lane==g.lane)
 var steady=g.bolt_warn_strip.material_override.albedo_color.a
 assert(abs(steady-0.62)<0.001)
 for r in g.bolt_warn_strip.get_children():
  if r is MeshInstance3D: assert(abs(r.material_override.albedo_color.a-1.0)<0.001)
 # Stepping out of the lane cools the paint on the same frame.
 g.lane=2;g.player.position.x=g.LANES[2];g._process(1.0/60)
 assert(abs(g.bolt_warn_strip.material_override.albedo_color.a-0.28)<0.001)
 var cleared=g.bolt_warn_strip.material_override.albedo_color.a
 # W26 cycle 695: default red keeps its launch color.
 var dc=g.bolt_warn_strip.material_override.albedo_color
 assert(abs(dc.r-1.0)<0.001 and abs(dc.g-Color("ff5a4a").g)<0.001 and abs(dc.b-Color("ff5a4a").b)<0.001)
 # C2222: the aimed lane carries two bright edge rails so its boundaries read
 # against the ice paving. The rails sit on the lane edges, span the strip and
 # stay clearly brighter than the fill.
 var rails=[]
 for c in g.bolt_warn_strip.get_children():
  if c is MeshInstance3D: rails.append(c)
 assert(rails.size()==2)
 for r in rails:
  assert(abs(abs(r.position.x)-0.855)<0.01)
  assert(r.mesh is BoxMesh and abs(r.mesh.size.z-16.0)<0.01)
  assert(r.material_override.albedo_color.a > g.bolt_warn_strip.material_override.albedo_color.a + 0.2)
 assert(abs(rails[0].position.x+rails[1].position.x)<0.01)
 for t in range(20):g._process(1.0/60)
 assert(g.bolt_warn_strip!=null and abs(g.bolt_warn_strip.material_override.albedo_color.a-cleared)<0.001)
 g.options.motion_system=true
 for t in range(70):g._process(1.0/60)
 assert(g.bolt_warn_strip==null)
 # W26 cycle 695: the colorblind-safe palette paints the warning vermillion.
 g.options.cbsafe=true
 g.start_level();g.options.sound=false;g.stop_audio()
 for t in range(30):g._process(1.0/60)
 assert(g.guardian_aim_event=="warning" and g.bolt_warn_strip!=null)
 var cc=g.bolt_warn_strip.material_override.albedo_color
 assert(abs(cc.r-Color("d55e00").r)<0.001 and abs(cc.g-Color("d55e00").g)<0.001 and abs(cc.b-Color("d55e00").b)<0.001)
 # C2222: the colorblind-safe palette swaps the rail tint with the fill so the
 # edge stays distinct from the vermillion band.
 var cbsafe_rails=[]
 for c in g.bolt_warn_strip.get_children():
  if c is MeshInstance3D: cbsafe_rails.append(c)
 assert(cbsafe_rails.size()==2)
 for r in cbsafe_rails:
  assert(abs(r.material_override.albedo_color.r-Color("ffe9c9").r)<0.001)
 g.options.cbsafe=false
 # Existing two-hit cap and next-window win, with new loop active.
 g.boss_clock=2.5;g._process(.01);g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane]
 for n in range(3):
  g.fire_time=0;g.input_action(3)
  for t in range(18):g._process(1.0/60)
 assert(g.boss_hp==1 and g.boss_hits==2)
 g.boss_clock=4.79;g._process(.02);g.boss_clock=7.19;g._process(.02)
 g.lane=g.boss_lane;g.player.position.x=g.LANES[g.lane];g.boss.position.x=g.player.position.x
 for n in range(2):
  g.fire_time=0;g.input_action(3)
  for t in range(18):g._process(1.0/60)
 # The win opens the star-storm finale instead of ending instantly.
 assert(g.finale)
 for t in range(330):g._process(1.0/60)
 assert(g.action.text=="NEW JOURNEY" and g.boss==null)
 g.stop_audio();g.queue_free();await process_frame
 print("GUARDIAN_AIM_TEST_PASS pause/lock/dodge/open/reset/twohit/reunion SYNTHETIC")
 quit()
