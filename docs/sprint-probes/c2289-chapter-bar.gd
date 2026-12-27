extends SceneTree
# C2289 probe: the chapter bar stays mint through the run and swings warm in the
# last three seconds. Measured as the red channel reached in each window, plus a
# frame grabbed inside the closing window while the run is still live.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=1; g.start_level()
 var early_red := 0.0
 var late_red := 0.0
 var grabbed := false
 for i in range(60*40):
  g._process(1.0/60.0)
  if not g.running:
   if grabbed: break
   g.start_level()
   continue
  var left: int = g.story_piece_seconds_left()
  var red: float = g.chain_bar.color.r
  if left > 3:
   early_red = maxf(early_red, red)
  else:
   late_red = maxf(late_red, red)
   if not grabbed and red > 0.85:
    for k in range(3): await process_frame
    root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2289-late.png")
    print("FRAME left=%d bar=%s running=%s" % [left, g.chain_bar.color.to_html(), str(g.running)])
    grabbed = true
 if not grabbed: print("FRAME missed")
 print("RED early_max=%.3f late_max=%.3f" % [early_red, late_red])
 quit(0)
