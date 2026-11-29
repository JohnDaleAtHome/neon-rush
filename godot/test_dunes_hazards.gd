extends SceneTree
# W5: Silver Dunes authored hazards (sand serpent tall, crater pit low).
# Checks the authored geometry fills its collision envelope, keeps the
# action cue and color, and leaves contact rules unchanged.
func _init():call_deferred('run')
func clear(g):
 for e in g.entities:e.queue_free()
 g.entities.clear()
func bounds(h):
 var mn=Vector3(1e9,1e9,1e9);var mx=Vector3(-1e9,-1e9,-1e9)
 for c in h.get_children():
  if c is MeshInstance3D and c.mesh:
   var a=c.mesh.get_aabb()
   var p=c.position
   var s=c.scale
   mn=mn.min(p+Vector3(a.position.x*s.x,a.position.y*s.y,a.position.z*s.z))
   mx=mx.max(p+Vector3(a.end.x*s.x,a.end.y*s.y,a.end.z*s.z))
 return [mn,mx]
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.mode='story';g.level=1;g.pieces=[];g.start_level();g.rng.seed=104729
 var talls=0;var lows=0
 for i in 60:
  clear(g);g.spawn_wave()
  var h=g.entities[0];var kind=h.get_meta('kind')
  if kind=='tall':
   talls+=1
   assert(h.has_meta('sway'))
   assert(h.get_node_or_null('Head')!=null and h.get_node_or_null('Coil0')!=null)
   var ap=null
   for c in h.get_node('Head').find_children('*','AnimationPlayer',true,false):ap=c
   assert(ap!=null,'serpent rig')
   assert(ap.current_animation=='SnakeArmature|Snake_Idle','serpent idle anim')
   assert(h.get_meta('action_cue').text=='DODGE')
   assert(h.get_meta('action_cue').modulate==Color('b84569'))
   var b=bounds(h)
   assert(b[0].x>=-0.71 and b[1].x<=0.71,'serpent width')
   assert(b[0].y>=-1.26 and b[1].y<=1.26,'serpent height')
   assert(b[0].z>=-0.61 and b[1].z<=0.61,'serpent depth')
  else:
   assert(kind=='low')
   lows+=1
   assert(h.get_node_or_null('Pit')!=null and h.get_node_or_null('Lip')!=null)
   assert(h.get_node_or_null('PitDeep1')!=null and h.get_node_or_null('RimRock0')!=null)
   assert(h.get_meta('action_cue').text=='JUMP')
   assert(h.get_meta('action_cue').modulate==Color('e4a35b'))
   var b=bounds(h)
   assert(b[0].x>=-0.71 and b[1].x<=0.71,'crater width')
   assert(b[0].y>=-0.41 and b[1].y<=0.41,'crater height')
   assert(b[0].z>=-0.61 and b[1].z<=0.61,'crater depth')
 assert(talls>0 and lows>0)
 # Contact rules unchanged: tall hurts at every pose in-lane; low hurts on
 # the ground and clears on a jump.
 for pose in [0.,1.,2.0]:
  clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=1;g.player.position.x=0;g.height=pose;g.velocity=0;g.slide_time=.5 if pose==0 else 0
  var h=g.box(Vector3(1.4,2.5,1.2),Vector3(0,1.25,-.05),Color.WHITE)
  g.decorate_hazard(h,'tall');h.set_meta('kind','tall');h.set_meta('lane',1);g.entities.append(h)
  g._process(1./60);assert(g.hearts==2)
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=1;g.player.position.x=0;g.height=0;g.velocity=0;g.slide_time=0
 var h=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,-.05),Color.WHITE)
 g.decorate_hazard(h,'low');h.set_meta('kind','low');h.set_meta('lane',1);g.entities.append(h)
 g._process(1./60);assert(g.hearts==2)
 clear(g);g.start_level();g.spawn_time=999;g.guard=0;g.hearts=3;g.lane=1;g.player.position.x=0;g.height=1.0;g.velocity=0;g.slide_time=0
 var h2=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,-.05),Color.WHITE)
 g.decorate_hazard(h2,'low');h2.set_meta('kind','low');h2.set_meta('lane',1);g.entities.append(h2)
 g._process(1./60);assert(g.hearts==3)
 clear(g);g.queue_free();await process_frame;print('DUNES_HAZARDS ',talls,' serpents ',lows,' craters, envelopes, cue text+color, contact rules unchanged');quit()
