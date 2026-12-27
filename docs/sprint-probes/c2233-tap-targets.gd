extends SceneTree
# C2233 probe: every interactive control on the touch surfaces, with its size.
# Reports any button smaller than 44px in either dimension (the touch-target
# size the rest of the settings already meet), and saves the settings frame.
func _init(): call_deferred("run")
func sweep(g, tag: String, save_png: String = ""):
 var small: Array = []
 var stack: Array = [g]
 while not stack.is_empty():
  var node = stack.pop_back()
  if node is Control:
   var c: Control = node
   if c.is_visible_in_tree():
    stack.append_array(c.get_children())
    if c is BaseButton and not c.disabled:
     if c.size.x < 44.0 or c.size.y < 44.0:
      var label: String = str(c.text) if "text" in c else str(c.get_class())
      small.append("%s %s size=(%.0f,%.0f) %s" % [tag, c.get_class(), c.size.x, c.size.y, label])
  else:
   stack.append_array(node.get_children())
 for line in small: print("TAP " + line)
 print("TAP %s under44=%d" % [tag, small.size()])
 if save_png != "":
  root.get_viewport().get_texture().get_image().save_png(save_png)
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 for size in [Vector2i(320,568), Vector2i(390,844)]:
  root.size=size
  for i in range(6): await process_frame
  sweep(g,"menu-%dx%d" % [size.x,size.y])
  g.open_settings()
  for i in range(8): await process_frame
  var png := ""
  if args.size() > 0 and size.x == 390:
   png = "%s-settings.png" % args[0]
   # Scroll to the dropdown rows so the frame shows the controls measured here.
   for sc in g.find_children("*","ScrollContainer",true,false):
    if sc.is_visible_in_tree(): sc.scroll_vertical = 1500
   for i in range(6): await process_frame
  sweep(g,"settings-%dx%d" % [size.x,size.y], png)
  for ob in g.find_children("*","OptionButton",true,false):
   if ob.is_visible_in_tree():
    print("OPT %dx%d rect=%s" % [size.x, size.y, str(ob.get_global_rect())])
    break
  for child in g.popup_stack.duplicate(): child.queue_free()
  for i in range(6): await process_frame
  g.mode="story"; g.level=0; g.pieces=[]
  g.start_level(); g.options.sound=false; g.stop_audio(); g.spawn_time=9999.0
  for i in range(20): g._process(1.0/60.0)
  await process_frame
  sweep(g,"play-%dx%d" % [size.x,size.y])
  g.toggle_pause()
  for i in range(6): await process_frame
  sweep(g,"pause-%dx%d" % [size.x,size.y])
  g.toggle_pause()
  for i in range(4): await process_frame
  g.show_stats()
  for i in range(10): await process_frame
  sweep(g,"stats-%dx%d" % [size.x,size.y])
  for child in g.popup_stack.duplicate(): child.queue_free()
  for i in range(6): await process_frame
 quit(0)
