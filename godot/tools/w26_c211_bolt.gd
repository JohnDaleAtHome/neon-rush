extends SceneTree
func sweep(g):
 for item in g.entities.duplicate():
  if item.get_meta("kind") not in ["ring","orb"]:
   g.entities.erase(item); item.queue_free()
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g); await process_frame
 g.set_process(false); g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.options.sound=true; g.stop_audio()
 g.boss_clock=9.62; g._process(0.02)
 g.audio_players.clear()
 var heard = []
 for t in range(600):
  g._process(1.0/60); sweep(g)
  for p in g.audio_players:
   var k = p.stream.resource_path if p.stream else "none"
   if not (k in heard): heard.append(k)
  if g.guardian_aim_event=="released" and "res://assets/whoosh.wav" in heard: break
 print("AIM_EVENT=", g.guardian_aim_event, " HEARD=", heard)
 quit(0)
