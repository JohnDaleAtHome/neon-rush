extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g); await process_frame; g.set_process(false)
 for dims in [Vector2i(390,844),Vector2i(320,568),Vector2i(1280,800),Vector2i(844,390)]:
  root.size=dims; await process_frame
  for mode in ["mission","story"]:
   for compact in [true,false]:
    g.mode=mode; g.options.compact=compact; g.options.large=true; g.level=4 if mode=="story" else 0; g.pieces=g.PIECES.slice(0,g.level); g.start_level(); g.mission_phase=2; g.elapsed=999; g.dew=99; g.score=999999; g.distance=99999; g.collected=999; g.shadow_gap=28; g.boss_hp=4; g.boss_hits=1; g.update_hud()
    await process_frame
    var hr = g.hud.get_global_rect(); var pr = g.pause_button.get_global_rect()
    var hit = hr.intersects(pr)
    var widest := 0.0
    var widest_line := ""
    var f = g.hud.get_theme_default_font(); var fs = g.hud.get_theme_default_font_size()
    for line in g.hud.text.split("\n"):
     var w = f.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
     if w > widest: widest = w; widest_line = line
    print("DIAG dims=%s mode=%s compact=%s hud=%.0f..%.0f pause=%.0f..%.0f collide=%s widest=%.0f [%s]" % [str(dims), mode, str(compact), hr.position.x, hr.end.x, pr.position.x, pr.end.x, str(hit), widest, widest_line])
 quit(0)
