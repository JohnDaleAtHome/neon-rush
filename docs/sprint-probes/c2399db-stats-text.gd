extends SceneTree
# C2399db: do the RUN STATS settings actually change the live HUD? Renders the
# same run twice - defaults, then with "Yellow run stats text" (contrast) and
# "Smaller run stats text" (compact) on - so the two HUDs can be compared.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/" + name + ".png")
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 for variant in ["default", "stats"]:
  g.options.contrast = variant == "stats"
  g.options.compact = variant == "stats"
  g.apply_options()
  g.mode = "normal"; g.level = 0; g.pieces = []
  g.start_level(); g.stop_audio()
  for i in range(60):
   if g.hearts <= 1: g.hearts = 3
   g._process(1.0/60.0); await process_frame
  print(variant, " contrast=", g.options.contrast, " compact=", g.options.compact,
   " status=", g.status_label.text, " progress=", g.progress_label.text)
  await shot("stats-" + variant)
  g.return_menu()
  for i in range(10): await process_frame
 print("done")
 quit()
