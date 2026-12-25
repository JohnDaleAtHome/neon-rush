extends SceneTree
# W8: Shadow Comet collapsing star bridge hazard (story level 4 and chase
# mode). Checks the authored full-width star-plank geometry fills its
# envelope, keeps the same cue color and labels the crack and collapse on
# approach, and enforces the new contact rule: harmless while whole, and
# once collapsed a grounded runner in ANY lane is caught - only a timed
# jump clears the gap.
func _init():call_deferred('run')
func clear(g):
 for e in g.entities:e.queue_free()
 g.entities.clear()
func bounds(h):
 # Recursive, rotation-aware: every descendant mesh's AABB corners in
 # hazard-local space.
 var mn=Vector3(1e9,1e9,1e9);var mx=Vector3(-1e9,-1e9,-1e9)
 var inv=h.global_transform.affine_inverse()
 for c in h.find_children('*','MeshInstance3D',true,false):
  if c.mesh and not (c is Label3D):
   var a=c.mesh.get_aabb()
   var t=inv*c.global_transform
   for i in range(8):
    var corner=Vector3(a.position.x if i&1==0 else a.end.x,a.position.y if i&2==0 else a.end.y,a.position.z if i&4==0 else a.end.z)
    var w=t*corner
    mn=mn.min(w)
    mx=mx.max(w)
 return [mn,mx]
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.mode='story';g.level=4;g.pieces=[];g.start_level();g.rng.seed=104729
 var kinds={}
 for i in 60:
  clear(g);g.spawn_wave()
  var h=g.entities[0];var kind=h.get_meta('kind')
  kinds[kind]=kinds.get(kind,0)+1
  if kind=='bridge':
   assert(h.get_meta('lane')==1)
   assert(h.get_meta('collapsed')==false and h.get_meta('warned')==false)
   assert(h.get_node_or_null('Deck/Span/Plank')!=null and h.get_node_or_null('Deck/Span/Stars/Star0')!=null and h.get_node_or_null('Deck/Span/Stars/Star4')!=null and h.get_node_or_null('Deck/Span/Rail0')!=null)
   assert(h.get_node_or_null('Gap')==null and h.get_node_or_null('Deck/Gap')!=null and not h.get_node_or_null('Deck/Gap').visible)
   assert(h.get_meta('action_cue').text=='BRIDGE')
   assert(h.get_meta('action_cue').modulate==Color('e4a35b'))
   var b=bounds(h)
   assert(b[0].x>=-2.85 and b[1].x<=2.85,'bridge width')
   assert(b[0].y>=-0.15 and b[1].y<=0.15,'bridge height')
   assert(b[0].z>=-0.81 and b[1].z<=0.81,'bridge depth')
 assert(kinds.get('bridge',0)>0 and kinds.get('low',0)>0 and kinds.get('tall',0)>0 and kinds.get('beam',0)>0,'all chase kinds spawned')
 # Warn flicker starts as the bridge nears, before it collapses.
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=0;g.player.position.x=-2.2;g.height=0;g.velocity=0;g.slide_time=0
 var h=g.box(Vector3(5.6,0.14,1.6),Vector3(0,0.07,-13.5),Color.WHITE)
 g.decorate_hazard(h,'bridge');h.set_meta('kind','bridge');h.set_meta('lane',1);h.set_meta('collapsed',false);h.set_meta('warned',false);g.add_cue(h,'bridge');g.entities.append(h)
 g._process(1./60)
 assert(h.get_meta('warned')==true and h.get_meta('collapsed')==false and h.get_node_or_null('Deck/Span/Stars/Flicker')!=null,'warn before collapse')
 assert(h.get_meta('action_cue').text=='WAIT','the crack does not tell the player to jump early')
 assert(g.hearts==3,'whole bridge is harmless')
 # The collapse state shows the broken gap, not a bare road (checked with
 # an airborne runner so the hazard survives the frames).
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=0;g.player.position.x=-2.2;g.height=1.0;g.velocity=0;g.slide_time=0
 var h2=g.box(Vector3(5.6,0.14,1.6),Vector3(0,0.07,-5.9),Color.WHITE)
 g.decorate_hazard(h2,'bridge');h2.set_meta('kind','bridge');h2.set_meta('lane',1);h2.set_meta('collapsed',false);h2.set_meta('warned',false);g.add_cue(h2,'bridge');g.entities.append(h2)
 for i in 12: g._process(1./60)
 assert(h2.get_meta('collapsed')==true,'bridge collapsed on approach')
 assert(h2.get_meta('action_cue').text=='JUMP','the jump cue begins only when the gap opens')
 assert(h2.get_node_or_null('Deck/Gap')!=null and h2.get_node('Deck/Gap').visible,'collapsed bridge shows the broken gap')
 assert(h2.get_node_or_null('Deck/Gap/Void')!=null and h2.get_node_or_null('Deck/Gap/Rim0')!=null,'gap has a dark void and glowing broken rims')
 h2.get_node('Deck/Span/Collapse')._process(0.4)
 assert(h2.get_node('Deck/Span').position.y<-0.2,'fallen span tips below the road')
 # A grounded runner in any lane is caught by the collapsed bridge.
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=0;g.player.position.x=-2.2;g.height=0;g.velocity=0;g.slide_time=0
 var h2b=g.box(Vector3(5.6,0.14,1.6),Vector3(0,0.07,-5.9),Color.WHITE)
 g.decorate_hazard(h2b,'bridge');h2b.set_meta('kind','bridge');h2b.set_meta('lane',1);h2b.set_meta('collapsed',false);h2b.set_meta('warned',false);g.entities.append(h2b)
 for i in 30: g._process(1./60)
 assert(g.hearts==2,'collapsed bridge catches a grounded runner in any lane')
 assert(g.status_label.text=='GAP HIT: -1 HEART (2 LEFT)','surviving gap impact names the gap and the lost heart')
 # A timed jump clears the gap even after the collapse.
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=0;g.player.position.x=-2.2;g.height=1.0;g.velocity=0;g.slide_time=0
 var h3=g.box(Vector3(5.6,0.14,1.6),Vector3(0,0.07,-0.05),Color.WHITE)
 g.decorate_hazard(h3,'bridge');h3.set_meta('kind','bridge');h3.set_meta('lane',1);h3.set_meta('collapsed',true);h3.set_meta('warned',true);g.entities.append(h3)
 g._process(1./60)
 assert(g.hearts==3,'a timed jump clears the collapsed gap')
 # Chase mode spawns the same bridge.
 clear(g);g.mode='chase';g.start_level();g.rng.seed=104729
 var chase_bridge=false
 for i in 60:
  clear(g);g.spawn_wave()
  if g.entities[0].get_meta('kind')=='bridge': chase_bridge=true
 assert(chase_bridge,'chase mode spawns bridges')
 # A shield blocks the impact without implying the bridge stayed whole.
 for mode in ['story','chase']:
  clear(g);g.mode=mode;g.level=4;g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.shield=true;g.lane=0;g.player.position.x=-2.2;g.height=0;g.velocity=0;g.slide_time=0
  var gap=g.box(Vector3(5.6,0.14,1.6),Vector3(0,0.07,-0.05),Color.WHITE)
  g.decorate_hazard(gap,'bridge');gap.set_meta('kind','bridge');gap.set_meta('lane',1);gap.set_meta('collapsed',true);gap.set_meta('warned',true);g.entities.append(gap)
  g._process(1./60)
  assert(g.last_hit_kind=='bridge' and g.running and g.hearts==3 and not g.shield,'both modes spend the shield, not a heart')
  assert(g.status_label.text=='GAP HIT BLOCKED · SHIELD USED','gap notice names the hit and the spent shield')
  g.guard=0;g.hearts=3
  var next_gap=g.box(Vector3(5.6,0.14,1.6),Vector3(0,0.07,-0.05),Color.WHITE)
  g.decorate_hazard(next_gap,'bridge');next_gap.set_meta('kind','bridge');next_gap.set_meta('lane',1);next_gap.set_meta('collapsed',true);next_gap.set_meta('warned',true);g.entities.append(next_gap)
  g._process(1./60)
  assert(g.running and g.hearts==2 and g.status_label.text=='GAP HIT: -1 HEART (2 LEFT)','both modes name the gap after an unshielded hit')
 print('OK')
 quit()
