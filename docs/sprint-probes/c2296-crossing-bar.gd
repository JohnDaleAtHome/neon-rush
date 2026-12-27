extends SceneTree
# C2296 probe: the frost crossing bar's red channel before and inside its last
# three seconds, measured on a real Mission run that reaches the crossing.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="mission"; g.start_level()
 g.mission_cores = 6
 g.mission_phase = 1
 g.mission_time = 0.0
 var early := 0.0
 var late := 0.0
 var grabbed := false
 for i in range(60*22):
  g._process(1.0/60.0)
  if not g.running: break
  g.mission_cores = 6
  for e in g.entities.duplicate():
   if is_instance_valid(e) and e.get_meta("kind","") in ["low","tall","beam","bridge","bolt","shot"]:
    g.entities.erase(e); e.queue_free()
  if g.mission_phase != 1: break
  var left: int = g.mission_wake_seconds()
  var red: float = g.chain_bar.color.r
  if left > 3: early = maxf(early, red)
  else:
   late = maxf(late, red)
   if not grabbed and red > 0.85:
    for k in range(1): await process_frame
    root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2296-crossing-hot.png")
    print("FRAME left=%d bar=%s" % [left, g.chain_bar.color.to_html()])
    grabbed = true
 print("RED early_max=%.3f late_max=%.3f grabbed=%s" % [early, late, str(grabbed)])
 quit(0)
