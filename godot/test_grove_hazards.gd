extends SceneTree
# W6: Cinnamon Grove authored hazards (swinging crystal branch beam,
# icy slide low). Checks the authored geometry fills its collision
# envelope, keeps the action cue and color, and leaves contact rules
# unchanged.
func _init():call_deferred('run')
func clear(g):
 for e in g.entities:e.queue_free()
 g.entities.clear()
func bounds(h):
 # Rotation-aware: transform each child mesh's AABB corners by the
 # child's full local transform (rotation included), in hazard space.
 var mn=Vector3(1e9,1e9,1e9);var mx=Vector3(-1e9,-1e9,-1e9)
 for c in h.get_children():
  if c is MeshInstance3D and c.mesh:
   var a=c.mesh.get_aabb()
   for i in range(8):
    var corner=Vector3(a.position.x if i&1==0 else a.end.x,a.position.y if i&2==0 else a.end.y,a.position.z if i&4==0 else a.end.z)
    var w=c.transform*corner
    mn=mn.min(w)
    mx=mx.max(w)
 return [mn,mx]
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.mode='story';g.level=2;g.pieces=[];g.start_level();g.rng.seed=104729
 var beams=0;var lows=0
 for i in 60:
  clear(g);g.spawn_wave()
  var h=g.entities[0];var kind=h.get_meta('kind')
  if kind=='beam':
   beams+=1
   assert(h.get_node_or_null('Post0')!=null and h.get_node_or_null('Pod0')!=null and h.get_node_or_null('Bough0')!=null)
   assert(h.get_meta('action_cue').text=='SLIDE')
   assert(h.get_meta('action_cue').modulate==Color('9eccec'))
   var b=bounds(h)
   assert(b[0].x>=-0.71 and b[1].x<=0.71,'branch width')
   assert(b[0].y>=-0.21 and b[1].y<=0.21,'branch height')
   assert(b[0].z>=-0.61 and b[1].z<=0.61,'branch depth')
  elif kind=='low':
   lows+=1
   assert(h.get_node_or_null('Sheet')!=null and h.get_node_or_null('Lip')!=null and h.get_node_or_null('Shard0')!=null)
   assert(h.get_meta('action_cue').text=='JUMP')
   assert(h.get_meta('action_cue').modulate==Color('e4a35b'))
   var b=bounds(h)
   assert(b[0].x>=-0.71 and b[1].x<=0.71,'ice width')
   assert(b[0].y>=-0.41 and b[1].y<=0.41,'ice height')
   assert(b[0].z>=-0.61 and b[1].z<=0.61,'ice depth')
 assert(beams>0 and lows>0)
 # Contact rules unchanged: beam hurts standing and clears on a slide;
 # low hurts on the ground and clears on a jump.
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=1;g.player.position.x=0;g.height=0;g.velocity=0;g.slide_time=0
 var h=g.box(Vector3(1.4,0.4,1.2),Vector3(0,1.65,-.05),Color.WHITE)
 g.decorate_hazard(h,'beam');h.set_meta('kind','beam');h.set_meta('lane',1);g.entities.append(h)
 g._process(1./60);assert(g.hearts==2)
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=1;g.player.position.x=0;g.height=0;g.velocity=0;g.slide_time=.5
 var hb=g.box(Vector3(1.4,0.4,1.2),Vector3(0,1.65,-.05),Color.WHITE)
 g.decorate_hazard(hb,'beam');hb.set_meta('kind','beam');hb.set_meta('lane',1);g.entities.append(hb)
 g._process(1./60);assert(g.hearts==3)
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=1;g.player.position.x=0;g.height=0;g.velocity=0;g.slide_time=0
 var h2=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,-.05),Color.WHITE)
 g.decorate_hazard(h2,'low');h2.set_meta('kind','low');h2.set_meta('lane',1);g.entities.append(h2)
 g._process(1./60);assert(g.hearts==2)
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=1;g.player.position.x=0;g.height=1.0;g.velocity=0;g.slide_time=0
 var h3=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,-.05),Color.WHITE)
 g.decorate_hazard(h3,'low');h3.set_meta('kind','low');h3.set_meta('lane',1);g.entities.append(h3)
 g._process(1./60);assert(g.hearts==3)
 clear(g);g.queue_free();await process_frame;print('GROVE_HAZARDS ',beams,' branches ',lows,' icy slides, envelopes, cue text+color, contact rules unchanged');quit()
