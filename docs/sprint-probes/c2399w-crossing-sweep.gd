extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func run():
 var args=OS.get_cmdline_user_args()
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(25): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="story"; g.level=3; g.pieces=["amber","cyan","violet"].slice(0,3); g.start_level(); g.stop_audio()
 for f in range(3000):
  if g.hearts <= 1: g.hearts = 9
  if g.shadow_gap < 12.0: g.shadow_gap = 40.0
  g._process(1.0/60.0)
  if g.pending_advance: break
 print("1 card: %s | %s" % [g.message.text.replace("\n"," / "), g.action.text])
 g.on_action()
 for f in range(120): g._process(1.0/60.0)
 print("2 crossing hud: %s | prog: %s" % [g.hud.text.replace("\n"," / "), g.progress_label.text])
 g.toggle_pause()
 for f in range(3): g._process(1.0/60.0)
 print("3 pause: %s" % g.message.text.replace("\n"," / "))
 g.toggle_pause()
 for f in range(240):
  g._process(1.0/60.0)
  if g.level != 3: break
 print("4 after crossing: level=%d mode=%s hud=%s" % [g.level, g.mode, g.hud.text.replace("\n"," / ")])
 await shot(args[0]+"/sweep.png")
 quit(0)
