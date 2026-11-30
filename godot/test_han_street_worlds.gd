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
    # True AABB separation: the old ray formula |x|-3.06>=|ob.x|+ohx+0.2 wrongly
    # flagged far-from-lane rocks (e.g. sea rock at x=39) even when x-ranges
    # never overlap; compare center distances against summed half-extents.
    var clear_x=absf(t.origin.x-ob[0])>=ob[2]+3.06+0.2
    var clear_z=absf(t.origin.z-ob[1])>=2.88+ob[3]+0.1
    check(clear_x or clear_z,'grove house %d side %s clears tree/rock' % [k,side])
 var pads=0
 for pad in g.grove_visual.landscape.get_children():
  if pad.get_meta('house_pad',false):
   pads+=1
   var box=pad.global_transform*pad.get_aabb()
   check(box.end.x<-4.0 or box.position.x>4.0,'house pad outside the lane')
 check(pads==12,'grove houses grounded on twelve pads')
 # Sea: stilt houses beside the causeway, clear of every recorded rock.
 g.level=3;g.apply_world(3);await process_frame
 check(g.sea_visual.active,'sea active')
 check_street(g.sea_visual,3,6)
 check(not g.grove_visual.landscape.visible,'grove street hidden outside its world')
 var stilts=0
 for stilt in g.sea_visual.landscape.get_children():
  if stilt.get_meta('house_stilt',false):
   stilts+=1
   check(absf(stilt.position.x)>=4.2,'stilt outside the lane')
 check(stilts==48,'sea houses stand on forty-eight stilts')
 for side in [-1.0,1.0]:
  for k in range(6):
   var t=g.sea_visual._house_transform(side,k)
   for ob in g.sea_visual.obstacles:
    if signf(ob[0])!=side:continue
    # True AABB separation: the old ray formula |x|-3.06>=|ob.x|+ohx+0.2 wrongly
    # flagged far-from-lane rocks (e.g. sea rock at x=39) even when x-ranges
    # never overlap; compare center distances against summed half-extents.
    var clear_x=absf(t.origin.x-ob[0])>=ob[2]+3.06+0.2
    var clear_z=absf(t.origin.z-ob[1])>=2.88+ob[3]+0.1
    check(clear_x or clear_z,'sea house %d side %s clears rock' % [k,side])
   for j in range(k):
    var prev=g.sea_visual._house_transform(side,j)
    var gap_x=absf(t.origin.x-prev.origin.x)-6.12
    var gap_z=absf(t.origin.z-prev.origin.z)-5.76
    check(gap_x>=1.0 or gap_z>=1.0,'sea houses %d and %d side %s keep visual separation' % [j,k,side])
 # Comet coherence: ruined star-bridge pylons and lantern embers tie the chase home.
 g.level=4;g.apply_world(4);await process_frame
 check(g.comet_visual.active,'comet active')
 var ruins=0
 var embers=0
 for child in g.comet_visual.landscape.get_children():
  if child.get_meta('moon_ruin',false):
   ruins+=1
   check(absf(child.position.x)>=11.0,'ruin outside the lane')
  elif child.get_meta('lantern_ember',false):
   embers+=1
   check(absf(child.position.x)-0.31>=3.65,'ember outside the lane')
 check(ruins==8,'eight moon ruins watch the chase')
 check(embers==12,'twelve lantern embers mark the route')
 check(not g.sea_visual.landscape.visible,'sea street hidden outside its world')
 g.options.light=true;g.apply_options()
 check(not g.dunes_visual.landscape.visible and not g.grove_visual.landscape.visible,'Light mode omits the Han streets')
 check(not g.sea_visual.landscape.visible and not g.comet_visual.landscape.visible,'Light mode omits sea and comet scenery')
 check(g.comet_visual.light_landscape.visible and g.comet_visual.light_landscape.get_child_count()==14,'comet Light keeps only the plates')
 g.options.light=false;g.apply_options()
 print('HAN_STREET_WORLDS failures=',failures)
 quit(failures)
