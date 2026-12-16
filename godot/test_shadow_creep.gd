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
 assert(rows.size()==4 and rows[0].ends_with("3 HEARTS") and rows[3]=="Shadow 6.0m")
 g.hearts=1;g.shadow_gap=5.99;g.update_hud()
 rows=g.hud.text.split("\n")
 assert(rows.size()==4 and rows[0].ends_with("1 HEART") and rows[3]=="Shadow 5.9m - TOO CLOSE!")
 print("PASS shadow motion settings, warning threshold, separate Chase health and danger rows")
 quit()
