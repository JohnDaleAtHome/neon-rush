extends SceneTree
# C2400f: the Shadow's red creep dims the lower screen as it closes in. Does it
# clear when the run ends and when the player goes back to the menu, or does it
# stay over whatever comes next?
func _init(): call_deferred("run")
var g
func state(tag: String):
 print("   ", tag, ": running=", g.running, " gap=", snappedf(g.shadow_gap,0.01), " creep_visible=", g.shadow_creep.visible, " alpha=", snappedf(g.shadow_creep.modulate.a,0.001), " rgb=", g.shadow_creep.modulate.r, ",", snappedf(g.shadow_creep.modulate.g,0.01), ",", snappedf(g.shadow_creep.modulate.b,0.01))
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 root.size = Vector2i(390,844)
 for i in range(6): await process_frame
 g.mode = "chase"; g.level = 0; g.pieces = []
 g.start_level(); g.stop_audio()
 for f in range(20): g._process(1.0/60.0); await process_frame
 state("fresh chase")
 g.shadow_gap = 9.0
 for f in range(10): g._process(1.0/60.0); await process_frame
 state("gap 9")
 g.shadow_gap = 4.0
 for f in range(6): g._process(1.0/60.0); await process_frame
 state("gap 4 (TOO CLOSE band, still running)")
 g.shadow_gap = 13.0
 for f in range(6): g._process(1.0/60.0); await process_frame
 state("gap 13 (out of the band, still running)")
 g.shadow_gap = 4.0
 for f in range(6): g._process(1.0/60.0); await process_frame
 g.finish_run("The Shadow caught you.")
 for f in range(10): g._process(1.0/60.0); await process_frame
 g.panel.modulate.a = 1.0
 state("run over card up")
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots15/z58-card-after-creep.png")
 g.return_menu()
 for f in range(20): g._process(1.0/60.0); await process_frame
 state("back in the menu")
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots15/z58-menu-after-creep.png")
 print("done")
 quit()
