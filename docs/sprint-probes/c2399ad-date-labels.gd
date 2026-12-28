extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(10): await process_frame
 var t := Time.get_date_dict_from_system()
 var today := "%04d-%02d-%02dT10:00:00" % [t.year, t.month, t.day]
 print("today    -> %s" % g.history_run_stamp(today))
 var d1 := Time.get_datetime_dict_from_unix_time(Time.get_unix_time_from_datetime_dict({"year":t.year,"month":t.month,"day":t.day,"hour":10,"minute":0,"second":0}) - 86400)
 print("yesterday-> %s" % g.history_run_stamp("%04d-%02d-%02dT09:15:00" % [d1.year, d1.month, d1.day]))
 var d3 := Time.get_datetime_dict_from_unix_time(Time.get_unix_time_from_datetime_dict({"year":t.year,"month":t.month,"day":t.day,"hour":10,"minute":0,"second":0}) - 3*86400)
 print("3 days   -> %s" % g.history_run_stamp("%04d-%02d-%02dT09:15:00" % [d3.year, d3.month, d3.day]))
 var d12 := Time.get_datetime_dict_from_unix_time(Time.get_unix_time_from_datetime_dict({"year":t.year,"month":t.month,"day":t.day,"hour":10,"minute":0,"second":0}) - 12*86400)
 print("12 days  -> %s" % g.history_run_stamp("%04d-%02d-%02dT09:15:00" % [d12.year, d12.month, d12.day]))
 print("old year -> %s" % g.history_run_stamp("2025-12-16T09:15:00"))
 print("garbage  -> %s" % g.history_run_stamp("not-a-date"))
 quit(0)
