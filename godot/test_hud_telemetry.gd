extends SceneTree
var failures=0
func check(ok:bool,msg:String):
 if not ok:failures+=1;push_error(msg)
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 for dims in [Vector2i(390,844),Vector2i(320,568),Vector2i(1280,800),Vector2i(844,390)]:
  root.size=dims;await process_frame
  for mode in ["story","chase","mission"]:
   for compact in [true,false]:
    g.mode=mode;g.options.compact=compact;g.options.large=true;g.level=4 if mode=="story" else 0;g.pieces=g.PIECES.slice(0,g.level);g.start_level();g.mission_phase=2;g.elapsed=999;g.dew=99;g.score=999999;g.distance=99999;g.collected=999;g.shadow_gap=28;g.boss_hp=4;g.update_hud()
    await process_frame
    check(not g.hud.get_global_rect().intersects(g.pause_button.get_global_rect()),"HUD clear of pause "+mode)
    check(g.hud.get_global_rect().end.x<g.get_viewport().get_visible_rect().size.x,"HUD on screen "+mode)
    check(g.hud.get_global_rect().end.y<=g.status_label.get_global_rect().position.y,"HUD above feedback "+mode)
    check(g.hud.get_theme_font_size("font_size")==14,"dense metrics compact font")
    g.apply_options()
    check(g.hud.get_theme_font_size("font_size")==14,"applying settings preserves the dense metrics font in "+mode)
    if mode in ["chase","story"]:check(g.hud.text.contains("\nShadow 28.0m"),"shadow own line")
    if mode=="chase":check("999,999 pts" in g.hud.text and "99,999 m" in g.hud.text,"Chase groups long counters")
    if mode=="mission":check(g.hud.text.contains("\nGuardian 4 / 4"),"guardian own line")
  g.mode="story";g.level=5;g.boss_hp=3;g.update_hud();await process_frame
  check(g.hud.text.contains("\nGuardian 3 / 3"),"storyguardian ownline")
  check(not g.hud.get_global_rect().intersects(g.pause_button.get_global_rect()),"storyguardian clear pause")
  g.level=0;g.options.compact=false;g.update_hud()
  check(g.hud.get_theme_font_size("font_size")==17,"ordinaryfont restored")
  g.apply_options()
  check(g.hud.get_theme_font_size("font_size")==17,"ordinary layout keeps its regular font when applying settings")
 g.mode="chase";g.start_level();g.elapsed=15100;g.update_hud()
 check("4h 11m 40s" in g.hud.text,"live timer rolls into hours and still shows seconds")
 for time_case in [[59,"59s"],[60,"1m 00s"],[3599,"59m 59s"],[3600,"1h 00m 00s"],[3601,"1h 00m 01s"]]:
  check(g.format_hud_elapsed(time_case[0])==time_case[1],"exact timer boundary %d" % time_case[0])
 print("HUD_TELEMETRY failures=",failures);quit(failures)
