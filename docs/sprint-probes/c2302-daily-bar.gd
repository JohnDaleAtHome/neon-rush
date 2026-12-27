extends SceneTree
# C2302 probe: the Daily bar's red channel before and inside the last 25m of the
# 300m route, measured on a real Daily run.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="daily"; g.start_level()
 g.distance = 250.0
 var early := 0.0
 var late := 0.0
 var grabbed := false
 for i in range(60*14):
  g._process(1.0/60.0)
  if not g.running: break
  for e in g.entities.duplicate():
   if is_instance_valid(e) and e.get_meta("kind","") in ["low","tall","beam","bridge","bolt","shot"]:
    g.entities.erase(e); e.queue_free()
  var left: float = g.DAILY_GOAL - g.distance
  if left > 25.0: early = maxf(early, g.chain_bar.color.r)
  else:
   late = maxf(late, g.chain_bar.color.r)
   if not grabbed and g.chain_bar.color.r > 0.85:
    for k in range(1): await process_frame
    root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2302-daily-hot.png")
    print("FRAME left=%.1fm bar=%s" % [left, g.chain_bar.color.to_html()])
    grabbed = true
  if left <= 0.0: break
 print("RED early_max=%.3f late_max=%.3f grabbed=%s" % [early, late, str(grabbed)])
 quit(0)
