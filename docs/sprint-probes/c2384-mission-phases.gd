extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(6): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="mission"; g.start_level(); g.stop_audio()
 var got_phase := false
 var got_boss := false
 for f in range(2400):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0)
  if not got_phase and g.mission_phase == 1:
   got_phase = true
   await shot(outdir+"/phase1.png")
   print("MISSION phase1 hud=%s msg=%s" % [g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / ")])
  if not got_boss and g.mission_phase == 2:
   got_boss = true
   await shot(outdir+"/phase2.png")
   print("MISSION phase2 hud=%s msg=%s" % [g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / ")])
   break
 print("MISSION done phase=%d boss=%s" % [g.mission_phase, str(g.boss != null)])
 quit(0)
