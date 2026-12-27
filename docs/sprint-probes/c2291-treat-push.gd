extends SceneTree
# C2291 probe: on the Shadow Comet chapter a treat taken while still inside the
# TOO CLOSE band pushes the Shadow back 1.4m. This walks a real level-4 run,
# parks the gap at 4.0m, hands the player a treat and prints what the HUD says.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=4; g.start_level()
 for i in range(60*3):
  g._process(1.0/60.0)
  if not g.running: break
  g.shadow_gap = 4.0
 var treat = null
 for e in g.entities:
  if is_instance_valid(e) and e.get_meta("kind","") == "orb": treat = e; break
 if treat == null:
  print("RESULT no treat in flight"); quit(0); return
 print("BEFORE gap=%.1f feedback=%s" % [g.shadow_gap, g.pickup_feedback])
 treat.position = g.player.position + Vector3(0, 0.2, 0)
 for i in range(4):
  g.shadow_gap = 4.0
  g._process(1.0/60.0)
 print("AFTER gap=%.1f feedback=%s" % [g.shadow_gap, g.pickup_feedback])
 g.shadow_gap = 5.2
 var treat2 = null
 for e in g.entities:
  if is_instance_valid(e) and e.get_meta("kind","") == "orb": treat2 = e; break
 if treat2 != null:
  treat2.position = g.player.position + Vector3(0, 0.2, 0)
  g._process(1.0/60.0)
  print("ESCAPE gap=%.1f feedback=%s" % [g.shadow_gap, g.pickup_feedback])
 quit(0)
