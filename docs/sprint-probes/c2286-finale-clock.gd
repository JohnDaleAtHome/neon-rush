extends SceneTree
# C2286 probe: during the Starlight round the HUD's third row is the round's own
# clock, in Story, and the run clock is what the live chapter shows before it.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 for i in range(120): g._process(1.0/60.0)
 print("BEFORE finale=%s row3=[%s]" % [str(g.finale), g.hud.text.split("\n")[2]])
 g.begin_finale()
 for i in range(90): g._process(1.0/60.0)
 print("FINALE left=%d row3=[%s]" % [g.starlight_seconds_left(), g.hud.text.split("\n")[2]])
 for i in range(3): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2286-finale.png")
 quit(0)
