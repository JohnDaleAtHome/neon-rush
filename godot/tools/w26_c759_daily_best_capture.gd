extends SceneTree
# Render a successful same-day Daily replay with a five-day streak and a prior best score of 900.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(104729)
 g.mode="daily"
 g.options.sound=false
 g.options.motion_system=false
 g.options.motion=true
 g.options.light=false
 g.stats["daily_last_date"]=g.daily_date()
 g.stats["daily_streak"]=5
 g.stats["daily"]={"best":900,"distance":300,"treats":6,"seconds":24,"runs":1}
 g.start_level()
 g.stop_audio()
 g.spawn_time=999
 for i in range(45): g._process(1.0/60.0)
 g.distance=g.DAILY_GOAL-0.1
 g.elapsed=23.0
 g.collected=8
 g.score=999.8
 g._process(1.0/60.0)
 for i in range(30): g._process(1.0/60.0)
 await process_frame
 print("DAILY ",g.message.text.replace("\n"," | ")," / streak=",g.stats["daily_streak"]," / ",g.action.text)
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
