extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 for lvl in [1,4]:
  g.mode="story"; g.level=lvl; g.pieces=g.PIECES.slice(0,lvl); g.start_level(); g.stop_audio()
  g.speed=0.0
  for f in range(60):
   if g.hearts<=1: g.hearts=9
   g._process(1.0/60.0); await process_frame
  print("L%d draws=%d props=%d batched=%d" % [lvl, int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)), g.scene_props.size(), g.batched_props.size()])
 quit(0)
