extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g)
 for i in range(4): await process_frame
 g.options.sound=false;g.options.motion=false;g.options.light=false
 g.stats["mission"]={"best":900,"distance":0,"treats":0,"seconds":0,"runs":3,"completions":0}
 for dim in [Vector2i(1082,500),Vector2i(390,844)]:
  root.size=dim
  for i in range(4): await process_frame
  g.mode="mission";g.start_level()
  for i in range(12): await process_frame
  var ceiling:float=g.hud_text_ceiling()
  assert(ceiling>0.0,"objective line has no ceiling at %s" % dim)
  g.set_process(false)
  g.score_pops.clear()
  for k in range(4): g.spawn_score_pop(g.player.position + Vector3(0,1.8,0),"C%d" % k,Color("ffffff"))
  assert(g.score_pops.size()>=1,"no callout placed at %s" % dim)
  for pop in g.score_pops:
   var y:float=g.camera.unproject_position(pop.node.position).y
   assert(y>=ceiling-0.5,"callout placed on the HUD text at %s (y %.1f, ceiling %.1f)" % [dim,y,ceiling])
   var cap_y:float=float(pop.get("cap_y",1.0e9))
   var cap_screen:float=g.camera.unproject_position(Vector3(pop.node.position.x,cap_y,pop.node.position.z)).y
   assert(cap_screen>=ceiling-2.5,"callout can rise into the HUD text at %s (cap y %.1f, ceiling %.1f)" % [dim,cap_screen,ceiling])
  g.set_process(true)
  g.running=false
  for i in range(3): await process_frame
 g.score_pops.clear()
 g.spawn_score_pop(g.player.position + Vector3(0,1.8,0),"GO!",Color("ffffff"))
 g.spawn_score_pop(g.player.position + Vector3(0,1.8,0),"THE GUARDIAN WAKES",Color("ffffff"))
 var short_life:=0.0
 var long_life:=0.0
 for pop in g.score_pops:
  if pop.node.text=="GO!": short_life=pop.life
  elif pop.node.text=="THE GUARDIAN WAKES": long_life=pop.life
 assert(is_equal_approx(short_life,0.7),"short callout life is %.2f" % short_life)
 assert(long_life>0.9,"long callout life is %.2f" % long_life)
 # C1912: a routine pop yields its slot before an announcement does.
 g.score_pops.clear()
 g.spawn_score_pop(g.player.position + Vector3(0,1.8,0),"THE GUARDIAN WAKES",Color("ffffff"))
 g.spawn_score_pop(g.player.position + Vector3(0,1.8,0),"+20",Color("ffffff"))
 for k in range(3): g.spawn_score_pop(g.player.position + Vector3(0,1.8,0),"+20",Color("ffffff"))
 var announced:=false
 for pop in g.score_pops:
  if pop.node.text=="THE GUARDIAN WAKES": announced=true
 assert(announced,"a routine pop retired the announcement")
 assert(g.score_pops.size()<=4,"callout list overran its cap")
 # Points pops print smaller than announcements, and both shrink on tall screens.
 var sizes := {}
 for dim in [Vector2i(1082,500),Vector2i(390,844)]:
  root.size=dim
  for i in range(4): await process_frame
  g.score_pops.clear()
  g.spawn_score_pop(g.player.position + Vector3(0,0.7,0),"+50",Color("ffffff"))
  g.spawn_score_pop(g.player.position + Vector3(0,2.0,0),"MAGNET!",Color("ffffff"))
  assert(g.score_pops[0].node.pixel_size < g.score_pops[1].node.pixel_size, "points pop is not smaller at %s" % dim)
  sizes[dim.x]=g.score_pops[1].node.pixel_size
 assert(sizes[390] < sizes[1082], "tall-screen callouts are not smaller")
 print("PASS callouts stay below the objective line, rise is capped, long text lives longer, announcements outlive routine pops")
 quit()
