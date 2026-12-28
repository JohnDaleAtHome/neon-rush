extends SceneTree
func _init(): call_deferred("run")
func click(g, at:Vector2):
 var press=InputEventMouseButton.new(); press.button_index=MOUSE_BUTTON_LEFT; press.pressed=true; press.position=at; g._input(press)
 var rel=InputEventMouseButton.new(); rel.button_index=MOUSE_BUTTON_LEFT; rel.pressed=false; rel.position=at; g._input(rel)
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false; g.options.tap=true
 seed(4242); g.rng.seed=4242
 g.mode="normal"; g.start_level(); g.stop_audio()
 for f in range(60): g._process(1.0/60.0)
 var v = g.get_viewport().get_visible_rect().size
 # play-area click (middle of the screen)
 var mid = Vector2(v.x*0.5, v.y*0.5)
 print("M before jump height=%.2f vel=%.2f" % [g.height, g.velocity])
 click(g, mid)
 for f in range(3): g._process(1.0/60.0)
 print("M after play-area click height=%.2f vel=%.2f (expect a jump: height>0 or vel>0)" % [g.height, g.velocity])
 # wait to land
 for f in range(90): g._process(1.0/60.0)
 print("M landed height=%.2f vel=%.2f" % [g.height, g.velocity])
 # HUD-band click (top)
 click(g, Vector2(v.x*0.5, 30))
 for f in range(3): g._process(1.0/60.0)
 print("M after HUD-band click height=%.2f vel=%.2f (expect no jump)" % [g.height, g.velocity])
 # bottom control strip click (on empty space between buttons)
 click(g, Vector2(4, v.y-4))
 for f in range(3): g._process(1.0/60.0)
 print("M after control-strip click height=%.2f vel=%.2f (expect no jump)" % [g.height, g.velocity])
 # tap option off
 g.options.tap=false
 click(g, mid)
 for f in range(3): g._process(1.0/60.0)
 print("M with tap off height=%.2f vel=%.2f (expect no jump)" % [g.height, g.velocity])
 quit(0)
