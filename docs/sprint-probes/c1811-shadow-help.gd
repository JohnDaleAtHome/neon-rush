extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = true
 var args := OS.get_cmdline_user_args()
 var list = load("res://scripts/visuals/how_to_play.gd").open(g)
 for i in range(8): await process_frame
 var sc := list.get_parent() as ScrollContainer
 var body: Label = null
 var heading: String = ""
 for i in range(list.get_child_count()):
  var c = list.get_child(i)
  if c is Label and String(c.text).contains("SHADOW COMET"):
   body = c
   if i > 0 and list.get_child(i-1) is Label: heading = list.get_child(i-1).text
 print("HEADING=", heading, " INDEX_FOUND=", body != null)
 print("HAS_CREEP=", body != null and body.text.contains("The shadow creeps in over time."))
 sc.scroll_vertical = maxi(0, int(body.position.y + body.size.y) - (490 if args[0].contains("844x390") else 448))
 for i in range(7): await process_frame
 assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 print("SHOT_SAVED")
 quit()
