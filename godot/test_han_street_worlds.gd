extends SceneTree
# W10: the approved Han-street look reaches the Silver Dunes and Cinnamon
# Grove. Batched authored houses (the same CC BY-SA house as the palace
# street) recede along both world edges, grounded on local terrain, outside
# the running lane, hidden in other worlds and in Light mode.
var failures=0
func check(ok:bool,message:String):
 if not ok:failures+=1;push_error(message)
func _init():call_deferred('run')
func check_street(visual,world:int,count:int)->void:
 var streets=[]
 for child in visual.landscape.get_children():
  if child is MultiMeshInstance3D:streets.append(child)
 check(streets.size()==2,'two bounded Han house batches in world %d' % world)
 for street in streets:
  check(street.multimesh.instance_count==count,'street house count world %d' % world)
  check(street.multimesh.mesh.get_faces().size()/3==1000,'full authored house topology world %d' % world)
  for k in range(street.multimesh.instance_count):
   var xf=visual._house_transform(street.get_meta('street_side'),k)
   if DisplayServer.get_name()!='headless':check(street.multimesh.get_instance_transform(k).is_equal_approx(xf),'stored house transform world %d' % world)
   for v in street.multimesh.mesh.get_faces():
    var w=street.global_transform*xf*v
    check(w.is_finite(),'finite house vertex world %d' % world)
    check(absf(w.x)>=4.2,'house stays outside the running lane world %d' % world)
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.mode='story'
 g.level=1;g.apply_world(1);await process_frame
 check(g.dunes_visual.active,'dunes active')
 check_street(g.dunes_visual,1,8)
 check(g.dunes_visual.landscape.visible,'dunes street visible in its world')
 g.level=2;g.apply_world(2);await process_frame
 check(g.grove_visual.active,'grove active')
 check_street(g.grove_visual,2,6)
 check(not g.dunes_visual.landscape.visible,'dunes street hidden outside its world')
 for side in [-1.0,1.0]:
  for k in range(6):
   var t=g.grove_visual._house_transform(side,k)
   for ob in g.grove_visual.obstacles:
    if signf(ob[0])!=side:continue
    var clear_x=absf(t.origin.x)-3.06>=absf(ob[0])+ob[2]+0.2
    var clear_z=absf(t.origin.z-ob[1])>=2.88+ob[3]+0.1
    check(clear_x or clear_z,'grove house %d side %s clears tree/rock' % [k,side])
 var pads=0
 for pad in g.grove_visual.landscape.get_children():
  if pad.get_meta('house_pad',false):
   pads+=1
   var box=pad.global_transform*pad.get_aabb()
   check(box.end.x<-4.0 or box.position.x>4.0,'house pad outside the lane')
 check(pads==12,'grove houses grounded on twelve pads')
 g.options.light=true;g.apply_options()
 check(not g.dunes_visual.landscape.visible and not g.grove_visual.landscape.visible,'Light mode omits the Han streets')
 g.options.light=false;g.apply_options()
 print('HAN_STREET_WORLDS failures=',failures)
 quit(failures)
