extends SceneTree
func _init(): call_deferred("run")
func run():
 var help = load("res://scripts/visuals/how_to_play.gd").new()
 var chase := ""
 for section in help.SECTIONS:
  if "CHASE: the Shadow number" in String(section[1]): chase = String(section[1])
 print("HAS_ETA=", chase.contains("how long until it catches you"))
 print("HAS_GAP=", chase.contains("closest Shadow gap"))
 print("HAS_TREATS=", chase.contains("how many treats clear the band"))
 # The pause card really shows that ETA.
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(6): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 g.stats["chase"] = {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": 0}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 7.7
 g.score = 245
 g.elapsed = 40.0
 g.toggle_pause()
 print("CARD_ETA=", g.message.text.contains("TOO CLOSE in 1.5s"))
 print("CARD=", g.message.text.replace("\n"," | "))
 var args = OS.get_cmdline_user_args()
 if args.size() > 0:
  for i in range(4): await process_frame
  assert(root.get_viewport().get_texture().get_image().save_png(args[0]) == OK)
 quit()
