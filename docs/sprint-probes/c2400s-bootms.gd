extends SceneTree
func _init(): call_deferred("run")
func run():
 var t0=Time.get_ticks_msec()
 var scene=load("res://scenes/main.tscn")
 var t1=Time.get_ticks_msec()
 var g=scene.instantiate()
 var t2=Time.get_ticks_msec()
 root.add_child(g)
 var t3=Time.get_ticks_msec()
 for i in range(2): await process_frame
 var t4=Time.get_ticks_msec()
 print("load_tscn=%d ms  instantiate=%d ms  add_child(_ready)=%d ms  first_frames=%d ms  total=%d ms" % [t1-t0, t2-t1, t3-t2, t4-t3, t4-t0])
 print("static_mem_MB=%.1f nodes=%d" % [Performance.get_monitor(Performance.MEMORY_STATIC)/1048576.0, int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))])
 # second boot in the same process (warm caches) for comparison
 var t5=Time.get_ticks_msec()
 var g2=scene.instantiate(); root.add_child(g2)
 var t6=Time.get_ticks_msec()
 print("second instance add_child(_ready)=%d ms" % [t6-t5])
 quit(0)
