extends SceneTree
func _init(): call_deferred("run")
var g
func run():
 DirAccess.make_dir_recursive_absolute("/tmp/shots/gwin")
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound=false; g.options.motion=false
 g.pieces = g.PIECES.duplicate()
 g.mode="story"; g.level=5; g.start_level(); g.stop_audio()
 print("start hp=", g.boss_hp, " lane=", g.lane, " running=", g.running)
 var f := 0
 while g.running and f < 9000 and g.boss_hp > 0:
  if g.hearts <= 1: g.hearts = 9
  var bl = g.boss_lane
  if g.lane != bl:
   g.input_action(1 if bl > g.lane else -1)
  elif g.last_open:
   g.input_action(3)
  g._process(1.0/60.0); await process_frame
  f += 1
  if f % 600 == 0: print("f=", f, " hp=", g.boss_hp, " hearts=", g.hearts, " open=", g.last_open, " lane=", g.lane, " bosslane=", g.boss_lane)
 for k in range(420):
  g._process(1.0/60.0); await process_frame
 print("END f=", f, " running=", g.running, " hp=", g.boss_hp)
 print("MESSAGE:\n", g.message.text)
 print("ACTION=", g.action.text)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/gwin/win.png")
 quit(0)
