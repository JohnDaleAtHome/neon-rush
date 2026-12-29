extends SceneTree
# C2400g: a held mint shield reads in three places - the HUD line, the bubble
# around Mochi and the ground ring. Check they come up together, survive a
# frame of play, and all clear when the shield absorbs a hit.
func _init(): call_deferred("run")
var g
func state(tag: String):
 print("   ", tag, ": shield=", g.shield, " bubble=", (g.shield_bubble.visible if is_instance_valid(g.shield_bubble) else "none"), " ring=", (g.player_shield_ring.visible if is_instance_valid(g.player_shield_ring) else "none"), " hud_has_shield=", g.hud.text.to_lower().contains("shield"), " feedback='", g.pickup_feedback, "'")
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 root.size = Vector2i(390,844)
 for i in range(6): await process_frame
 g.mode = "hard"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for f in range(30): g._process(1.0/60.0); await process_frame
 state("no shield")
 g.shield = true; g.shield_time = 12.0
 for f in range(6): g._process(1.0/60.0); await process_frame
 state("shield on")
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots15/z59-shield-on.png")
 for f in range(120): g._process(1.0/60.0); await process_frame
 state("shield on, 2s of play")
 g.hurt(0.0)
 for f in range(8): g._process(1.0/60.0); await process_frame
 state("after the hit it absorbed")
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots15/z59-shield-absorbed.png")
 print("   running=", g.running, " hearts=", g.hearts, " shield_saves=", g.shield_saves)
 print("done")
 quit()
