extends SceneTree
func _init(): call_deferred("run")
func run_case(tag:String, last_date:String, streak:int, prior_route:bool):
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(20): await process_frame
 g.options.sound=false; g.options.motion=false
 seed(4242); g.rng.seed=4242
 g.mode="daily"; g.start_level(); g.stop_audio()
 # set up the streak state AFTER start_level so start_level cannot reset it
 g.stats["daily_last_date"]=last_date
 g.stats["daily_streak"]=streak
 if prior_route: g.rng.seed = 12345  # a route that is not today's
 g.distance = 299.0
 for f in range(120):
  if g.hearts <= 1: g.hearts = 9
  g._process(1.0/60.0)
  if not g.running: break
 print("MID %s last_date=%s streak_in=%d prior_route=%s -> title=[%s] msg=[%s] streak_now=%d last_now=%s" % [tag, last_date, streak, str(prior_route), g.message.text.get_slice("\n",0), g.message.text.replace("\n"," | ").substr(0,240), int(g.stats.get("daily_streak",0)), str(g.stats.get("daily_last_date",""))])
 g.queue_free()
 for i in range(3): await process_frame
func run():
 var today = Time.get_date_dict_from_system()
 var today_s = "%04d-%02d-%02d" % [today.year, today.month, today.day]
 # yesterday
 var y = Time.get_datetime_dict_from_unix_time(Time.get_unix_time_from_system() - 86400)
 var yest_s = "%04d-%02d-%02d" % [y.year, y.month, y.day]
 await run_case("normal-clear-today-route", yest_s, 2, false)
 await run_case("midnight-prior-route", yest_s, 2, true)
 await run_case("first-ever", "", 0, false)
 quit(0)
