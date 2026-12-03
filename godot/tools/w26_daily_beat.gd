extends SceneTree
func field_step(g):
 var acts=[]
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
  if item.position.z <= -9 or item.position.z >= 1: continue
  var il=int(item.get_meta("lane"))
  if il==g.lane:
   if k=="low" and g.height==0 and item.position.z > -0.45*g.speed: acts.append(0)
   elif k=="tall": acts.append(1 if il==2 else -1)
 for a in acts: g.input_action(a)
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="daily";g.level=0;g.pieces=[];g.options.sound=false
 g.start_level();g.stop_audio()
 var steps=0
 while g.running and steps<6000:
  steps+=1
  field_step(g)
  g._process(1.0/60.0)
 print("DIST ",int(g.distance)," HEARTSDEATH? action=",g.action.text)
 print("MSG=[",g.message.text,"]")
 quit(0)
