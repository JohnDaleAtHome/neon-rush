extends SceneTree
func _init(): call_deferred("run")
func shot(p:String):
 for k in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png(p)
func report(g, tag:String):
 var v = g.get_viewport().get_visible_rect().size
 var hud = g.hud.get_global_rect(); var pause = g.pause_button.get_global_rect()
 var bad := []
 for b in [g.fire_button]:
  if b != null and b.is_visible_in_tree():
   var r = b.get_global_rect()
   if r.end.x > v.x + 0.5 or r.position.x < -0.5: bad.append(b.text)
 for n in g.controls.get_children():
  if n is Button and n.is_visible_in_tree():
   var r = n.get_global_rect()
   if r.end.x > v.x + 0.5 or r.end.y > v.y + 0.5: bad.append(n.text)
 print("ROT %s view=%s hud=%.0f..%.0f pause=%.0f..%.0f hud_over_pause=%s offscreen=%s msg_y=%.0f msg_size=%s" % [tag, str(v), hud.position.x, hud.end.x, pause.position.x, pause.end.x, str(hud.intersects(pause)), str(bad), g.message.global_position.y, str(g.message.size)])
func run():
 var args=OS.get_cmdline_user_args()
 var outdir:String=args[0]
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=5; g.pieces=["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]; g.start_level(); g.stop_audio()
 for f in range(120):
  if g.hearts <= 1: g.hearts = 9
  g._process(1.0/60.0)
 await process_frame
 report(g, "before-portrait")
 await shot(outdir+"/before.png")
 root.size = Vector2i(844, 390)
 for i in range(30): await process_frame
 for f in range(10): g._process(1.0/60.0)
 await process_frame
 report(g, "after-landscape")
 await shot(outdir+"/after-landscape.png")
 root.size = Vector2i(320, 568)
 for i in range(30): await process_frame
 for f in range(10): g._process(1.0/60.0)
 await process_frame
 report(g, "back-to-portrait")
 await shot(outdir+"/back.png")
 quit(0)
