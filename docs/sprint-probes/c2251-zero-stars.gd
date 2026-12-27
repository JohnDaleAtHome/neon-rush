extends SceneTree
# C2251 probe: the card shown when a run ends during Starlight, with no stars
# caught and with two caught, so the zero case can be compared with the named one.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2251z"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 for i in range(6): await process_frame
 for stars in [0, 2]:
  g.finale_stars = stars
  g.score = 900 + stars * 10
  # The discard prompt needs the run paused.
  if not g.paused: g.toggle_pause()
  for i in range(4): await process_frame
  g.request_discard("menu")
  for i in range(6): await process_frame
  print("CARD stars=%d :: %s" % [stars, g.message.text.replace("\n"," | ")])
  if stars == 0:
   root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
  for c in g.popup_stack.duplicate(): c.queue_free()
  for i in range(4): await process_frame
 quit(0)
