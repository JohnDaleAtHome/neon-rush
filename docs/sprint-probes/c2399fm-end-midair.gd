extends SceneTree
# C2399fm: a run can end while the player is in the air (a hazard at the top of a
# jump, a Shadow catch on the way up). The card draws over the world, so a model
# left hanging mid-jump would be visible behind it.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = "normal"; g.start_level(); g.stop_audio()
 for i in range(20): g._process(1.0/60.0); await process_frame
 # Jump, then end the run while the player is off the ground.
 g.input_action(0)
 for i in range(8): g._process(1.0/60.0); await process_frame
 print("height at end: ", snappedf(g.player.position.y, 0.01), " vel=", snappedf(g.velocity, 0.01))
 g.hearts = 1
 g.score = 640; g.distance = 180.0
 g.hurt()
 for i in range(2): g._process(1.0/60.0)
 g.panel.modulate.a = 1.0
 await process_frame
 print("height after card: ", snappedf(g.player.position.y, 0.01), " vel=", snappedf(g.velocity, 0.01), " running=", g.running)
 await shot("z32-card-after-midair-end")
 # And a moment later, in case the model settles on its own.
 for i in range(30): await process_frame
 print("height 30 frames later: ", snappedf(g.player.position.y, 0.01))
 await shot("z33-card-after-midair-end-later")
 print("done")
 quit()
