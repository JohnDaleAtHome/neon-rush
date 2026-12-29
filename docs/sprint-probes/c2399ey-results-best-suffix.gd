extends SceneTree
# C2399ey: the results card's best line and its distance line sit one under the
# other, so they must not use two different separators. Renders the three
# suffixes the best line can carry.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func card(tag: String, best: int, score: int, name: String):
 g.stats["normal"] = {"best": best, "distance": 500, "treats": 20, "seconds": 200, "runs": 4, "golds": 0}
 g.mode = "normal"
 g.start_level()
 g.spawn_time = 999.0
 g.score = score; g.distance = 480.0; g.collected = 12; g.elapsed = 190.0
 g.hearts = 1
 g.finish_run("A hit ended the run.")
 for i in range(4): await process_frame
 g.panel.modulate.a = 1.0
 await process_frame
 print("-- ", tag)
 for line in g.message.text.split("\n"): print("   | ", line)
 await shot(name)
 g.return_menu()
 for i in range(8): await process_frame
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = false
 await card("near best", 1000, 999, "z15-suffix-near")
 await card("matched", 1000, 1000, "z16-suffix-matched")
 await card("first record", 0, 800, "z17-suffix-first")
 print("done")
 quit()
