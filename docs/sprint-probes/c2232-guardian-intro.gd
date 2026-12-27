extends SceneTree
# C2232 probe: the Mission guardian wake banner on a touch layout and on a
# keyboard layout, rendered at the narrowest phone width.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="mission"; g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.mission_phase = 1; g.mission_time = 18.0
 g._process(0.2)
 await process_frame
 for buttons in [true, false]:
  g.options.buttons = buttons
  print("INTRO buttons=%s text=%s" % [str(buttons), g.mission_guardian_intro().replace("\n"," | ")])
  if args.size() > 0 and buttons:
   g.message.text = g.mission_guardian_intro()
   g.banner_time = 5.0
   g.adapt_layout()
   for i in range(4): await process_frame
   root.get_viewport().get_texture().get_image().save_png("%s-buttons.png" % args[0])
 quit(0)
