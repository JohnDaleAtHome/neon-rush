extends SceneTree
# C2304 proposal mockup (probe only, not a game change): what a Story chapter
# would look like if a hair's-breadth dodge got the acknowledgement the endless
# modes give. Uses the game's own score-pop so the shape and motion are real;
# no score is awarded here, because that is the decision Vic has to make.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=1; g.start_level()
 for i in range(60*4):
  g._process(1.0/60.0)
  if not g.running: break
  for e in g.entities.duplicate():
   if is_instance_valid(e) and e.get_meta("kind","") in ["low","tall","beam","bridge","bolt","shot"]:
    g.entities.erase(e); e.queue_free()
 g.spawn_score_pop(g.player.position + Vector3(0, 1.8, 0), "CLOSE!", Color("ffe9a8"))
 for k in range(10): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2304-near-miss.png")
 print("MOCK pop saved, pops=%d" % g.score_pops.size())
 quit(0)
