extends SceneTree
func _init(): call_deferred("run")
var g
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots/mwin2")
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="mission"; g.level=0; g.pieces=[]; g.start_level(); g.stop_audio()
 for f in range(40): g._process(1.0/60.0); await process_frame
 g.mission_cores = 6
 var f := 0
 while g.running and g.mission_phase < 2 and f < 2400:
  if g.hearts<=1: g.hearts=9
  g._process(1.0/60.0); await process_frame; f += 1
 print("phase=", g.mission_phase, " f=", f, " cores=", g.mission_cores)
 while g.running and g.boss_hp > 0 and f < 9000:
  if g.hearts<=1: g.hearts=9
  if g.boss != null:
   if g.lane != g.boss_lane: g.input_action(1 if g.boss_lane > g.lane else -1)
   elif g.last_open: g.input_action(3)
  g._process(1.0/60.0); await process_frame; f += 1
 print("after fight running=", g.running, " hp=", g.boss_hp, " f=", f)
 for k in range(420):
  g._process(1.0/60.0); await process_frame
 print("MESSAGE:\n", g.message.text)
 print("ACTION=", g.action.text)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/mwin2/win.png")
 quit(0)
