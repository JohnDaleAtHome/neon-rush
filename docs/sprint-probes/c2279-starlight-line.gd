extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="mission"; g.start_level()
 for i in range(30): g._process(1.0/60.0)
 g.score=700; g.distance=240.0; g.mission_phase=2; g.boss_hp=0; g.finale_stars=4
 g.finish_run("test")
 print("STARS card=[%s]" % g.message.text.replace("\n"," | "))
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2279-stars.png")
 g.mode="mission"; g.start_level()
 for i in range(30): g._process(1.0/60.0)
 g.score=700; g.distance=240.0; g.mission_phase=2; g.boss_hp=0; g.finale_stars=0
 g.finish_run("test")
 print("NOSTARS card=[%s]" % g.message.text.replace("\n"," | "))
 quit(0)
