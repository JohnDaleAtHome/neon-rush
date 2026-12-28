extends SceneTree
func _init(): call_deferred("run")
func bells(g) -> int:
 var n := 0
 for p in g.audio_players:
  if is_instance_valid(p) and p.stream != null and str(p.stream.resource_path).ends_with("bell.wav"): n += 1
 return n
func run_one(level:int, tag:String):
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=true; g.options.motion=false
 seed(4242); g.rng.seed = 4242
 g.mode="story"; g.level=level; g.pieces=["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"].slice(0,level)
 g.start_level()
 var ticks := []
 var prev := 99
 for f in range(2400):
  if g.hearts <= 1: g.hearts = 9
  g._process(1.0/60.0)
  if g.frost_tick_second != prev:
   prev = g.frost_tick_second
   if prev != 99: ticks.append(prev)
  if not g.running: break
 print("TICK %s level=%d left_at_end=%d ticks=%s bells_live=%d" % [tag, level, g.story_piece_seconds_left(), str(ticks), bells(g)])
 g.queue_free()
 for i in range(3): await process_frame
func run():
 for lvl in [1,2,3,4]:
  await run_one(lvl, "chapter")
 await run_one(0, "meadow-untimed")
 quit(0)
