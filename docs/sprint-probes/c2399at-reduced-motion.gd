extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false
 g.options.motion=true   # reduced motion holds the scenery still
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,5); g.start_level(); g.stop_audio()
 for f in range(30):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame
 var before={}
 for b in g.batched_props:
  var zs=[]
  for i in range(b.base_z.size()): zs.append(b.base_z[i])
  before[String(b.kind)]=zs
 for f in range(180):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame
 var moved=0
 for b in g.batched_props:
  var zs=before.get(String(b.kind),[])
  for i in range(mini(zs.size(), b.base_z.size())):
   if absf(zs[i]-b.base_z[i])>0.001: moved+=1
 print("REDUCED_MOTION batches=%d instances_moved=%d" % [g.batched_props.size(), moved])
 # and with motion allowed they must move
 g.options.motion=false
 for f in range(60):
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame
 var moved2=0
 for b in g.batched_props:
  var zs=before.get(String(b.kind),[])
  for i in range(mini(zs.size(), b.base_z.size())):
   if absf(zs[i]-b.base_z[i])>0.001: moved2+=1
 print("FULL_MOTION instances_moved=%d" % moved2)
 quit(0)
