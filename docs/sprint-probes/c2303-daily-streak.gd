extends SceneTree
# C2303 probe: what a Daily clear card says about the streak it just extended.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.stats["daily_streak"] = 2
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.mode="daily"; g.start_level()
 for i in range(60*25):
  g._process(1.0/60.0)
  if not g.running: break
  for e in g.entities.duplicate():
   if is_instance_valid(e) and e.get_meta("kind","") in ["low","tall","beam","bridge","bolt","shot"]:
    g.entities.erase(e); e.queue_free()
  g.distance = 299.0
 g.distance = 305.0
 g._process(1.0/60.0)
 for k in range(4): await process_frame
 print("CLEAR title=%s streak=%d" % [str(g.message.text).split("\n")[0], int(g.stats.get("daily_streak", 0))])
 print("CLEAR_TEXT %s" % str(g.message.text).replace("\n", " | "))
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2303-daily-clear.png")
 quit(0)
