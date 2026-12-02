extends SceneTree
# W26 step 21: endless best-recording edge cases (machine data only).
func beat_text(g) -> String:
 return g.message.text
func fresh_game(root) -> Node:
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 return g
func _init(): call_deferred("run")
func run():
 var doc={"note":"machine data only, scripted scores","cases":[]}
 var g = fresh_game(root)
 for i in range(8): await process_frame
 g.set_process(false)
 g.stats = {}
 g.history = []
 g.mode="easy";g.options.sound=false
 # case 1: first-ever run, score 500
 g.start_level();g.stop_audio()
 g.score=500;g.distance=100;g.collected=3;g.elapsed=20
 g.finish_run("test first run")
 doc.cases.append({"case":"first run, no prior best","beat":beat_text(g),"best_after":int(g.stats.easy.best),"new_best_shown":beat_text(g).find("NEW BEST")>=0})
 # case 2: retry from beat, lower score 300
 g.on_action()
 g.score=300;g.distance=60;g.collected=1;g.elapsed=10
 g.finish_run("test lower")
 doc.cases.append({"case":"second run lower score","beat":beat_text(g),"best_after":int(g.stats.easy.best),"new_best_shown":beat_text(g).find("NEW BEST")>=0})
 # case 3: tie score 500
 g.on_action()
 g.score=500;g.distance=100;g.collected=3;g.elapsed=20
 g.finish_run("test tie")
 doc.cases.append({"case":"tie with best","beat":beat_text(g),"best_after":int(g.stats.easy.best),"new_best_shown":beat_text(g).find("NEW BEST")>=0})
 # case 4: beat best with 700
 g.on_action()
 g.score=700;g.distance=140;g.collected=4;g.elapsed=25
 g.finish_run("test beat")
 doc.cases.append({"case":"exceed best","beat":beat_text(g),"best_after":int(g.stats.easy.best),"new_best_shown":beat_text(g).find("NEW BEST")>=0})
 # case 5: discard mid-run records partial score as best
 g.on_action()
 g.score=900;g.distance=200;g.collected=5;g.elapsed=15
 g.return_menu()
 doc.cases.append({"case":"discard mid-run at 900","best_after":int(g.stats.easy.best),"runs_recorded":int(g.stats.easy.runs)})
 # case 6: boss fire while shield closed - shot spawns but cannot damage
 g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate()
 g.start_level();g.stop_audio()
 var shots_before=0
 for item in g.entities:
  if item.get_meta("kind")=="shot": shots_before+=1
 g.input_action(3)
 var shots_after=0
 for item in g.entities:
  if item.get_meta("kind")=="shot": shots_after+=1
 doc.cases.append({"case":"fire with shield closed","shot_spawned":shots_after>shots_before,"fire_cooldown":snapped(g.fire_time,0.2),"shield_open":g.last_open})
 var f=FileAccess.open("/tmp/w26_stats.json",FileAccess.WRITE);f.store_string(JSON.stringify(doc,"  "));f.close()
 print("wrote /tmp/w26_stats.json")
 quit(0)
