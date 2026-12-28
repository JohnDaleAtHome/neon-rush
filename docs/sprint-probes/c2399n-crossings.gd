extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var lvl:int=int(args[1])
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="story"; g.level=lvl; g.pieces=["amber","cyan","violet","green"].slice(0,lvl); g.start_level(); g.stop_audio()
 for f in range(4000):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  if lvl == 0 and f == 30: g.dew = 6
  g._process(1.0/60.0)
  if g.pending_advance: break
 print("L%d card: pending=%s action=%s" % [lvl, g.pending_advance, g.action.text])
 await shot(outdir+"/l%d-card.png" % lvl)
 if not g.pending_advance:
  print("no card"); quit(0); return
 g.on_action()
 for f in range(360):
  g._process(1.0/60.0)
  if f % 30 == 0:
   print("L%d X f=%d unlock=%.2f hud=%s | msg=%s | prog=%s | status=%s" % [lvl, f, g.unlock_time, g.hud.text.replace("\n"," / "), g.message.text.replace("\n"," / "), g.progress_label.text if g.progress_label else "", g.status_label.text if g.status_label else ""])
   await shot(outdir+"/l%d-x%03d.png" % [lvl, f])
 print("L%d after: level=%d running=%s" % [lvl, g.level, g.running])
 quit(0)
