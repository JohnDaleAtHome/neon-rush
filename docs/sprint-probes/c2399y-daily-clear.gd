extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(25): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="daily"; g.start_level(); g.stop_audio()
 for f in range(6000):
  # survive: react to the nearest hazard ahead in our lane
  var best = null; var bz = -99.0
  for item in g.entities:
   var k = item.get_meta("kind","")
   if k in ["low","tall","beam"] and item.get_meta("lane",-1) == g.lane and item.position.z > -14.0 and item.position.z < 1.0:
    if item.position.z > bz: bz = item.position.z; best = item
  if best != null:
   var k2 = best.get_meta("kind","")
   if k2 == "low" and bz > -6.0: g.input_action(0)
   elif k2 == "beam" and bz > -6.0: g.input_action(2)
   elif k2 == "tall" and bz > -9.0:
    var free = -1
    for cand in [g.lane-1, g.lane+1]:
     if cand < 0 or cand > 2: continue
     var blocked = false
     for item in g.entities:
      if item.get_meta("lane",-1) == cand and item.get_meta("kind","") in ["low","tall","beam"] and item.position.z > -12.0 and item.position.z < 2.0:
       blocked = true
     if not blocked: free = cand; break
    if free >= 0: g.input_action(signi(free - g.lane))
  g._process(1.0/60.0)
  if f % 900 == 0:
   print("D f=%d dist=%.0f hud=%s" % [f, g.distance, g.hud.text.replace("\n"," / ")])
  if not g.running: break
 for f in range(200): g._process(1.0/60.0)
 print("CARD: %s" % g.message.text.replace("\n"," / "))
 print("ACTION: %s" % g.action.text)
 await shot(args[0]+"/daily-card.png")
 quit(0)
