extends SceneTree
# C2294 probe: run the Shadow Comet chapter to its timer, hold the gap at a
# known closest value, and print the clear card the player actually reads.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=4; g.start_level()
 for i in range(60*40):
  g._process(1.0/60.0)
  if not g.running: break
  g.shadow_gap = 4.2
  g.closest_shadow_gap = 4.2
  # Keep the road clear so the chapter reaches its timer, not a hazard card.
  for e in g.entities.duplicate():
   if is_instance_valid(e) and e.get_meta("kind","") in ["low","tall","beam","bridge","bolt","shot"]:
    g.entities.erase(e); e.queue_free()
  if g.pending_advance: break
 print("CARD pending=%s running=%s closest=%.1f" % [str(g.pending_advance), str(g.running), g.closest_shadow_gap])
 var card := ""
 for n in [g.message, g.status_label]:
  if is_instance_valid(n) and str(n.text) != "": card = str(n.text)
 print("CARD_TEXT %s" % card.replace("\n", " | "))
 quit(0)
