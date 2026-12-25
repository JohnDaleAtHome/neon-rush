extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g)
 for i in range(4): await process_frame
 g.options.sound=false;g.options.motion=false;g.options.light=false
 g.stats["mission"]={"best":900,"distance":0,"treats":0,"seconds":0,"runs":3,"completions":0}
 for dim in [Vector2i(1082,500),Vector2i(1200,800),Vector2i(590,844)]:
  root.size=dim
  for i in range(4): await process_frame
  for mode in ["mission","daily","easy"]:
   g.mode=mode;g.start_level()
   for i in range(12): await process_frame
   assert(g.running,"%s did not start at %s" % [mode,dim])
   assert(g.message.text!="","%s banner empty at %s" % [mode,dim])
   var h:float=g.banner_text_height()
   assert(h>0.0,"banner height unmeasured for %s" % mode)
   assert(g.message.position.y+h<=g.progress_label.position.y,
    "%s progress line overlaps the banner at %s (banner bottom %.1f, progress %.1f)" % [mode,dim,g.message.position.y+h,g.progress_label.position.y])
   assert(g.progress_label.position.y-(g.message.position.y+h)>=4.0,
    "%s progress line is tight under the banner at %s" % [mode,dim])
   g.running=false
   for i in range(3): await process_frame
 # Display preferences and resizes also run layout before the next gameplay
 # frame. The portrait Gold line must never snap back over a three-line hint.
 g.set_process(false)
 g.options.motion_system=false;g.options.motion=true
 g.mode="normal";g.gold_unlocked=false
 root.size=Vector2i(390,844)
 for i in range(4): await process_frame
 g.start_level()
 g.apply_options()
 for dim in [Vector2i(390,844),Vector2i(1082,500),Vector2i(390,844)]:
  root.size=dim
  for i in range(3): await process_frame
  assert(g.progress_label.text.begins_with("EARN GOLD:"))
  var lower: float=g.message.position.y+g.banner_text_height()
  assert(g.progress_label.position.y-lower>=9.0, "the Gold line has clearance before the next gameplay update")
  assert(g.story_back.get_global_rect().end.y>=g.progress_label.position.y+30.0, "the backing follows the latest readout placement")
 print("PASS opening banner and progress line never overlap, including a live resize without a gameplay update")
 quit()
