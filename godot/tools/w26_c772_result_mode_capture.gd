extends SceneTree
# Render the classic Normal run after a Rush run, while selecting Chill.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(104729)
 g.mode="hard"
 g.options.sound=false
 g.options.motion_system=false
 g.options.motion=true
 g.options.light=false
 g.stats["hard"]={"best":1000,"distance":283,"treats":10,"seconds":23,"runs":1}
 g.start_level()
 g.stop_audio()
 g.spawn_time=999
 for i in range(45): g._process(1.0/60.0)
 g.distance=249.0
 g.elapsed=23.0
 g.collected=10
 g.score=1000.0
 g.guard=0.0
 g.last_hit_kind="low"
 g.hurt()
 assert(not g.running)
 for i in range(30): g._process(1.0/60.0)
 g.mode_select.select(1)
 g.mode_select.item_selected.emit(1)
 assert(g.mode == "easy" and g.action.text == "START CHILL")
 await process_frame
 print("RUSH ",g.message.text.replace("\n"," | ")," / streak=",g.stats.get("daily_streak",0)," / ",g.action.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
