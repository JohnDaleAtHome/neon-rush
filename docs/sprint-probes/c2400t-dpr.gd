extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(15): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="story"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(40):
  if g.hearts<=1: g.hearts=9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0); await process_frame
 var t=Time.get_ticks_usec(); var n=90
 for f in range(n):
  if g.hearts<=1: g.hearts=9
  if g.shadow_gap<12.0: g.shadow_gap=40.0
  g._process(1.0/60.0); await process_frame
  await RenderingServer.frame_post_draw
 var ms=(Time.get_ticks_usec()-t)/1000.0/n
 var sz=root.get_visible_rect().size
 print("res=%dx%d pixels=%.2fMP frame=%.1f ms" % [int(sz.x), int(sz.y), sz.x*sz.y/1e6, ms])
 quit(0)
