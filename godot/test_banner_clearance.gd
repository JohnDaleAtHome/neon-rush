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
 # On short landscape, the Meadow opening leaves the lane horizon visible.
 # The same banner must still clear the side controls, and portrait keeps
 # its normal stack when it has no room alongside the stats and Pause.
 g.mode = "story"
 g.level = 0
 g.start_level()
 g.story_line = "Where the journey begins."
 g.story_line_time = 4.0
 g.options.motion = false
 for dim in [Vector2i(1082,500), Vector2i(667,375), Vector2i(390,844), Vector2i(1082,500)]:
  root.size = dim
  for i in range(4): await process_frame
  g.update_hud()
  var height: float = root.get_visible_rect().size.y
  if height < 650.0:
   assert(g.status_back.get_rect().end.y < g.message.position.y, "chapter quote clears the hint")
   assert(g.story_back.get_rect().end.y < height * 0.40, "the opening backing stays above the Meadow lane approach")
   assert(g.story_back.position.x >= g.hud.position.x + g.hud.size.x + 12.0, "the header leaves room for the stats chip")
   assert(g.story_back.get_rect().end.x + 12.0 <= g.pause_button.position.x, "the header leaves room for Pause")
   assert(g.story_back.get_rect().encloses(g.chain_bar.get_rect()), "the raised header still covers the objective meter")
   print("Meadow landscape backing: ", g.story_back.get_rect(), " of ", root.get_visible_rect().size)
  else:
   assert(g.status_label.position.y == 112.0, "portrait still stacks the live readouts")
  assert(g.progress_label.position.y >= g.message.position.y + g.banner_text_height() + 9.0, "the objective clears the Meadow hint")
 # At five seconds a Chase magnet can coexist with the opening tip. Cover
 # the objective and show the magnet without a tall panel over the track.
 g.mode = "chase"
 for dim in [Vector2i(1082,500), Vector2i(667,375), Vector2i(320,568)]:
  root.size = dim
  for i in range(4): await process_frame
  g.start_level()
  g.elapsed = 5.0
  g.distance = 71.0
  g.magnet_time = 2.9
  g.update_hud()
  var height: float = root.get_visible_rect().size.y
  assert(g.message.get_line_count() == 2, "the Chase opener keeps two readable lines")
  assert("MAGNET" in g.status_label.text and g.chain_bar.visible, "magnet notice and timer remain visible")
  assert(g.status_back.get_rect().end.y < g.message.position.y, "Chase magnet stays above the hint")
  assert(g.progress_label.position.y >= g.message.position.y + g.banner_text_height() + 9.0, "Chase gold caption stays below the hint")
  assert(g.story_back.get_rect().end.y < height * 0.35, "Chase hint and objective above the lane approach")
  print("Chase banner: ", g.story_back.get_rect(), " of ", root.get_visible_rect().size)
 print("PASS opening banner and progress line never overlap, including a live resize without a gameplay update")
 quit()
