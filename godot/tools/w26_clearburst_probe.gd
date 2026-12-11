extends SceneTree
# Clear-burst probe: score a jump clear over a staged low hazard, count bursts.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.level = 0
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 var hz = g.box(Vector3(0.8, 0.5, 0.5), Vector3(0, 0.25, -16), Color("e4a35b"))
 hz.set_meta("kind", "low")
 hz.set_meta("lane", 1)
 g.entities.append(hz)
 # jump with enough lead to be airborne over the hazard
 var jumped = false
 var bursts_at_clear = 0
 var pop_seen = false
 for i in range(200):
  if not jumped and hz.position.z > -4.4:
   g.input_action(0)
   jumped = true
  g._process(dt)
  for p in g.score_pops:
   if p.node.text == "+20": pop_seen = true
  if pop_seen:
   bursts_at_clear = g.feel_bursts.size()
   break
 print("PROBE jumped=", jumped, " pop=", pop_seen, " bursts=", bursts_at_clear, " jump_bonus=", g.jump_bonus)
 quit(0)
