extends SceneTree
# C2259 probe: the cost of firing many cues, with and without the stream cache.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=true
 for kind in ["coin", "star", "piece", "bell", "shield_absorb"]:
  g.sound(kind)
 await process_frame
 var t0 := Time.get_ticks_usec()
 for i in range(2000):
  g.sound(["coin", "star", "piece", "bell", "shield_absorb"][i % 5])
 var elapsed := Time.get_ticks_usec() - t0
 print("CUES 2000 fired in %d us (%.1f us each)" % [elapsed, float(elapsed) / 2000.0])
 quit(0)
