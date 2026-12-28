extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="mission"; g.start_level(); g.stop_audio()
 var seen := {}
 for f in range(4200):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap < 12.0: g.shadow_gap = 40.0
  g._process(1.0/60.0)
  var key := "p%d" % g.mission_phase
  if not seen.has(key):
   seen[key] = true
   print("PHASE %s f=%d hud=%s msg=%s prog=%s status=%s" % [key, f, g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / "), g.progress_label.text if g.progress_label else "", g.status_label.text if g.status_label else ""])
   await shot(outdir+"/%s.png" % key)
  if f % 600 == 0:
   await shot(outdir+"/m-f%04d.png" % f)
  if not g.running:
   print("MISSION ended f=%d phase=%d" % [f, g.mission_phase])
   await shot(outdir+"/m-end.png")
   break
 print("MISSION final phase=%d hud=%s" % [g.mission_phase, g.hud.text.replace("\n"," / ")])
 quit(0)
