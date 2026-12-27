extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false); g.options.sound=false
 g.mode="mission"; g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.mission_phase=1; g.mission_time=18.0
 g._process(0.2)
 for i in range(30): g._process(1.0/60.0)
 g.update_hud()
 print("M2HUD phase=%d hud=%s" % [g.mission_phase, g.hud.text.replace("\n"," | ")])
 g.boss_hits=1; g.boss_hp=2
 g.update_hud()
 print("M2HUD hits=1 hud=%s" % g.hud.text.replace("\n"," | "))
 print("M2HUD width=%.0f needs=%.0f" % [g.hud.size.x, g.hud.get_minimum_size().x])
 quit(0)
