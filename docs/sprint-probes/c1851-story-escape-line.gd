extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.mode = "story"; g.level = 4
 g.start_level()
 g.spawn_time = 999.0
 # Inside TOO CLOSE on Shadow Comet: the card gave advice but not the count.
 g.shadow_gap = 3.0
 g._process(0.01)
 g.toggle_pause()
 print("CARD=", g.message.text.replace("\n"," | "))
 print("HAS_ESCAPE=", g.message.text.contains("3 more treats to clear TOO CLOSE."))
 g.toggle_pause()
 # Outside the band the card keeps the pace line and no count.
 g.shadow_gap = 9.0
 g._process(0.01)
 g.toggle_pause()
 print("BAND_CARD=", g.message.text.replace("\n"," | "))
 print("BAND_NO_COUNT=", not g.message.text.contains("clear TOO CLOSE"))
 print("BAND_PACE=", g.message.text.contains("1.1m a second"))
 g.toggle_pause()
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  g.shadow_gap = 3.0
  g._process(0.01)
  g.toggle_pause()
  g.set_process(true)
  for i in range(6): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
