extends SceneTree
# C2400i: the run chip grows with its lines, and the pause button sits to its
# right. C2192 fixed one overflow by hand; C2400g added a chip line and had to
# move it off the mode line for the same reason. This walks the states that
# lengthen the chip (score magnitude, hearts, shield, magnet, chain, the Shadow
# row) across every mode and reports any rect that reaches the pause button.
func _init(): call_deferred("run")
var g
func check(tag: String) -> float:
 var h: Rect2 = g.hud.get_global_rect()
 var p: Rect2 = g.pause_button.get_global_rect()
 var gap := p.position.x - h.end.x
 if h.intersects(p) or gap < 0.0:
  print("!! ", tag, " hud=", h, " pause=", p, " gap=", snappedf(gap, 0.1), " last='", g.hud.text.split("\n")[-1], "'")
 return gap
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 var worst := 999.0
 var worst_tag := ""
 for dims in [Vector2i(390,844), Vector2i(320,568), Vector2i(844,390)]:
  root.size = dims
  for i in range(8): await process_frame
  for mode in ["easy", "hard", "chase", "daily", "mission"]:
   g.mode = mode; g.level = 0; g.pieces = []
   g.start_level(); g.stop_audio()
   for f in range(20): g._process(1.0/60.0); await process_frame
   for spec in [[0, 3], [999, 2], [12000, 1], [99999, 1]]:
    g.score = spec[0]; g.hearts = spec[1]
    g.shield = false; g.magnet_time = 0.0; g.chain = 0; g.chain_time = 0.0
    for f in range(3): g._process(1.0/60.0); await process_frame
    var tag := "%dx%d %s score %d hearts %d" % [dims.x, dims.y, mode, spec[0], spec[1]]
    var gap: float = check(tag)
    if gap < worst: worst = gap; worst_tag = tag
    # the Shadow rows: the countdown row (14m -> 6m) and the TOO CLOSE row
    if mode == "chase":
     g.shadow_gap = 9.0
     for f in range(3): g._process(1.0/60.0); await process_frame
     gap = check(tag + " shadow countdown row")
     if gap < worst: worst = gap; worst_tag = tag + " shadow countdown row"
     g.shadow_gap = 4.5
     for f in range(3): g._process(1.0/60.0); await process_frame
     gap = check(tag + " TOO CLOSE row")
     if gap < worst: worst = gap; worst_tag = tag + " TOO CLOSE row"
     g.shadow_gap = 30.0
     for f in range(8): g._process(1.0/60.0); await process_frame
    g.shield = true; g.shield_time = 12.0; g.magnet_time = 2.0; g.chain = 2; g.chain_time = 3.0
    for f in range(3): g._process(1.0/60.0); await process_frame
    tag += " +shield+magnet+chain"
    gap = check(tag)
    if gap < worst: worst = gap; worst_tag = tag
   g.shield = false; g.magnet_time = 0.0; g.chain = 0
   g.return_menu()
   for i in range(6): await process_frame
 print("tightest gap=", snappedf(worst, 0.1), "px at ", worst_tag)
 print("done")
 quit()
