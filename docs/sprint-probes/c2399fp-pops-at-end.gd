extends SceneTree
# C2399fp: after C2399fn the world settles on run end. Check whether the other
# transient effects (score pops, dust, rings, whooshes) also survive into the
# results card, which draws over a frozen frame.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = true
 g.mode = "normal"; g.start_level(); g.stop_audio()
 for i in range(20): g._process(1.0/60.0); await process_frame
 # Put a burst of effects in flight, then end the run on the next frame.
 g.spawn_score_pop(g.player.position + Vector3(0, 2.0, 0), "+10", Color("ffb347"))
 g.spawn_score_pop(g.player.position + Vector3(0, 2.4, 0), "1 MORE!", Color("ffe9a8"))
 if g.has_method("spawn_burst"): g.spawn_burst(g.player.position + Vector3(0, 1.0, 0), Color("8affd8"), 7, 1.8, 2.2)
 if g.has_method("spawn_dust"): g.spawn_dust(g.player.position)
 print("pops=", g.score_pops.size(), " bursts=", g.feel_bursts.size())
 g.hearts = 1; g.score = 640; g.distance = 180.0
 g.hurt()
 for i in range(2): g._process(1.0/60.0)
 g.panel.modulate.a = 1.0
 await process_frame
 print("after card: pops=", g.score_pops.size(), " bursts=", g.feel_bursts.size())
 await shot("z34-pops-at-end")
 for i in range(40): await process_frame
 print("40 frames later: pops=", g.score_pops.size(), " bursts=", g.feel_bursts.size())
 await shot("z35-pops-at-end-later")
 print("done")
 quit()
