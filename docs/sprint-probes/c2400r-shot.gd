extends SceneTree
# usage: -- <outdir>
func _init(): call_deferred("run")
func run():
 var out="/tmp/shots/" + OS.get_environment("SHOT_TAG")
 DirAccess.make_dir_recursive_absolute(out)
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 g.set_process(false); g.set_physics_process(false)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 for pair in [[0,"meadow"],[3,"stormsea"]]:
  g.mode="story"; g.level=pair[0]; g.pieces=g.PIECES.slice(0,pair[0]); g.start_level(); g.stop_audio()
  for f in range(150):
   if g.hearts<=1: g.hearts=9
   if g.shadow_gap<12.0: g.shadow_gap=40.0
   g._process(1.0/60.0); await process_frame
  await RenderingServer.frame_post_draw
  var img=root.get_texture().get_image()
  img.save_png(out + "/" + pair[1] + ".png")
  print("saved ", out + "/" + pair[1] + ".png ", img.get_width(), "x", img.get_height())
 quit(0)
