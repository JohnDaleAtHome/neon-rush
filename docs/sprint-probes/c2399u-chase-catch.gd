extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(30): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="chase"; g.start_level(); g.stop_audio()
 for f in range(900):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap < 5.0: g.shadow_gap = 12.0
  g._process(1.0/60.0)
  if f % 300 == 0:
   print("C f=%d gap=%.1f hud=%s | prog=%s | status=%s" % [f, g.shadow_gap, g.hud.text.replace("\n"," / "), g.progress_label.text, g.status_label.text])
   await shot(args[0]+"/chase%03d.png" % f)
 # now let the shadow catch
 g.shadow_gap = 2.4
 for f in range(120):
  g._process(1.0/60.0)
  if not g.running: break
 for f in range(140): g._process(1.0/60.0)
 print("CATCH: %s" % g.message.text.replace("\n"," / "))
 print("ACTION: %s" % g.action.text)
 await shot(args[0]+"/chase-catch.png")
 quit(0)
