extends SceneTree
# Ring-burst capture: clear a staged eclipse ring, screenshot the burst + pop.
# usage: xvfb-run Godot ... -s tools/w26_ringburst_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"
 g.level = 5
 g.options.sound = false
 g.options.light = false
 g.options.motion = false
 g.pieces = ["a","b","c","d","e"]
 g.start_level(); g.stop_audio()
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 g.eclipse_ring_event = "incoming"
 var dt = 1.0 / 60.0
 for i in range(30): g._process(dt)
 var ring = g.box(Vector3(2.0, 0.4, 0.3), Vector3(0, 0.4, -14), Color("d5a8ff"))
 ring.set_meta("kind", "ring")
 ring.set_meta("lane", 1)
 g.entities.append(ring)
 var jumped = false
 var pop_seen = false
 for i in range(200):
  if not jumped and ring.position.z > -4.4:
   g.input_action(0)
   jumped = true
  g._process(dt)
  for p in g.score_pops:
   if p.node.text == "+20": pop_seen = true
  if pop_seen: break
 for i in range(4): g._process(dt)
 await process_frame
 print("SHOT jumped=", jumped, " pop=", pop_seen, " bursts=", g.feel_bursts.size(), " jump_bonus=", g.jump_bonus)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
