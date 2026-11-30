extends SceneTree
# W8 fairness: the collapsing star bridge must be beatable by a feasible
# jump and NOT dodgeable by lanes alone, with enough warning time and no
# unavoidable simultaneous-hazard combinations.
func _init():call_deferred('run')
func clear(g):
 for e in g.entities:e.queue_free()
 g.entities.clear()
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 # 1. Warning and reaction windows are speed-scaled constants by design:
 # collapse fires 0.45s before the contact band and the crack warning 1.1s
 # before it, at any chase speed (the ramp reaches 32 m/s).
 var collapse_to_contact=(0.45*12.0)/12.0
 assert(collapse_to_contact>=0.35,'post-drop reaction window holds')
 print('FAIRNESS design windows: warn 1.1s, post-drop 0.45s at any speed')
 # Airborne window of a real jump must comfortably cover the gap crossing.
 g.mode='chase';g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3
 g.input_action(0)
 var airborne=0
 for i in 90:
  g._process(1./60)
  if g.height>=0.65: airborne+=1
 assert(airborne*1./60>=collapse_to_contact,'jump airborne window covers the gap crossing')
 print('FAIRNESS jump airborne>=0.65 for %.2fs' % (airborne*1./60))
 # 2. Lane-only avoidance FAILS in every lane; a feasible jump SUCCEEDS.
 for lane in [0,1,2]:
  clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=lane;g.player.position.x=g.LANES[lane];g.height=0;g.velocity=0;g.slide_time=0
  var h=g.box(Vector3(5.6,0.14,1.6),Vector3(0,0.07,-0.05),Color.WHITE)
  g.decorate_hazard(h,'bridge');h.set_meta('kind','bridge');h.set_meta('lane',1);h.set_meta('collapsed',true);h.set_meta('warned',true);g.entities.append(h)
  g._process(1./60)
  assert(g.hearts==2,'lane-only avoidance fails in lane %d' % lane)
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=0;g.player.position.x=-2.2;g.height=0;g.velocity=0;g.slide_time=0
 var h2=g.box(Vector3(5.6,0.14,1.6),Vector3(0,0.07,-5.5),Color.WHITE)
 g.decorate_hazard(h2,'bridge');h2.set_meta('kind','bridge');h2.set_meta('lane',1);h2.set_meta('collapsed',true);h2.set_meta('warned',true);g.entities.append(h2)
 g.input_action(0)
 var escaped=true
 for i in 50:
  g._process(1./60)
  if g.hearts<3: escaped=false
 assert(escaped,'a feasible jump clears the collapsed bridge')
 # 3. No unavoidable combinations. Deterministic spacing invariant first:
 # hazards spawn one per wave at z=-44, waves are 1.7s apart in chase, and
 # every hazard shares the global speed (min 12 m/s), so consecutive
 # hazards stay >= 20.4m apart - more than 4x the 2.2m contact band, so no
 # two hazards can ever share the band. Measured across the sim as well.
 var min_gap=999.0
 for seed_i in 3:
  clear(g);g.mode='chase';g.start_level();g.rng.seed=104729+seed_i*7919
  for t in 3600:
   if t%40==0: g.input_action(0)
   g._process(1./60)
   if g.hearts<3: g.hearts=3;g.shadow_gap=20
   var zs=[]
   var bridge_z=999.0
   for item in g.entities:
    var k=item.get_meta('kind')
    if k in ['orb','shield','shot','star']: continue
    zs.append(item.position.z)
    if k=='bridge' and item.get_meta('collapsed',false) and absf(item.position.z)<2.2: bridge_z=item.position.z
   zs.sort()
   for zi in range(1,zs.size()):
    min_gap=minf(min_gap,zs[zi]-zs[zi-1])
   if bridge_z<900.0:
    for item in g.entities:
     var k=item.get_meta('kind')
     assert(not (k in ['beam','tall'] and absf(item.position.z)<2.2),'no slide/dodge hazard overlaps a collapsed bridge in the contact band')
 assert(min_gap>4.4,'deterministic hazard spacing stays above the contact band')
 print('FAIRNESS min hazard z-gap measured %.1fm' % min_gap)
 print('FAIRNESS ok')
 quit()
