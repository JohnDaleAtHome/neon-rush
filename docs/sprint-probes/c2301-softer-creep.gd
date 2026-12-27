extends SceneTree
# C2301 probe: the Shadow creep's alpha at a fixed gap, with the new opt-in
# softer dimming off and on, measured on a real Shadow Comet run.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=4; g.start_level()
 for i in range(60*3):
  g._process(1.0/60.0)
  if not g.running: break
  g.shadow_gap = 9.0
  for e in g.entities.duplicate():
   if is_instance_valid(e) and e.get_meta("kind","") in ["low","tall","beam","bridge","bolt","shot"]:
    g.entities.erase(e); e.queue_free()
 for soft in [false, true]:
  g.options["softercreep"] = soft
  for gap in [9.0, 3.0]:
   for k in range(3):
    g.shadow_gap = gap
    g._process(1.0/60.0)
   var a: float = g.shadow_creep.modulate.a if is_instance_valid(g.shadow_creep) else -1.0
   print("CREEP softer=%s gap=%.1f alpha=%.3f" % [str(soft), gap, a])
   if gap == 3.0:
    for k in range(2): await process_frame
    root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2301-creep-%s.png" % ("soft" if soft else "full"))
 quit(0)
