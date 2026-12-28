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
 g.mode="story"; g.level=3; g.pieces=["amber","cyan","violet"].slice(0,3); g.start_level(); g.stop_audio()
 # Play the level out to the turtle card.
 for f in range(3000):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0)
  if g.pending_advance: break
 print("card up: pending=%s action=%s" % [g.pending_advance, g.action.text])
 await shot(outdir+"/sea-card.png")
 g.on_action()
 for f in range(400):
  g._process(1.0/60.0)
  if f % 20 == 0:
   print("X f=%d unlock=%.2f prog=%s status=%s lane=%d x=%.2f hud=%s" % [f, g.unlock_time, g.progress_label.text if g.progress_label else "", g.status_label.text if g.status_label else "", g.lane, g.player.position.x, g.hud.text.replace("\n"," / ")])
  if f % 40 == 0:
   await shot(outdir+"/sea-x%03d.png" % f)
 print("after crossing: level=%d mode=%s running=%s" % [g.level, g.mode, g.running])
 await shot(outdir+"/sea-after.png")
 quit(0)
