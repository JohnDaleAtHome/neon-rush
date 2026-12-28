extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(30): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 var modes=["easy","normal","hard","chase","daily"]
 print("BOOT   static=%.1fMB vram=%.1fMB nodes=%d objs=%d" % [Performance.get_monitor(Performance.MEMORY_STATIC)/1048576.0, Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED)/1048576.0, int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT)), int(Performance.get_monitor(Performance.OBJECT_COUNT))])
 for cycle in range(12):
  g.mode = modes[cycle % modes.size()]
  g.start_level(); g.stop_audio()
  for f in range(60): g._process(1.0/60.0)
  g.finish_run("leak probe")
  for f in range(30): g._process(1.0/60.0)
  for f in range(3): await process_frame
  print("cycle %2d mode=%-6s static=%.1fMB vram=%.1fMB nodes=%d objs=%d entities=%d" % [cycle, g.mode, Performance.get_monitor(Performance.MEMORY_STATIC)/1048576.0, Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED)/1048576.0, int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT)), int(Performance.get_monitor(Performance.OBJECT_COUNT)), g.entities.size()])
 quit(0)
