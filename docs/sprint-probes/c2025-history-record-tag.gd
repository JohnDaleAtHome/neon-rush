extends SceneTree
# C2025: history rows carried no mark for the run that set the mode's record.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false
 g.stats["normal"] = {"best": 4200, "distance": 640, "treats": 24, "runs": 12, "seconds": 950}
 g.stats["daily"] = {"best": 1284, "distance": 300, "treats": 11, "runs": 3, "seconds": 68}
 g.history = [
  {"mode":"normal","score":4200,"distance":640,"treats":24,"seconds":95,"completed_at":"2026-12-25T22:10:00","outcome":"Classic run"},
  {"mode":"normal","score":1110,"distance":210,"treats":7,"seconds":80,"completed_at":"2026-12-24T21:10:00","outcome":"Classic run"},
  {"mode":"daily","score":1284,"distance":300,"treats":11,"seconds":68,"completed_at":"2026-12-25T20:02:00","outcome":"Daily ritual cleared"},
 ]
 g.open_stats()
 for i in range(6): await process_frame
 for n in g.find_children("*", "Label", true, false):
  var t := str(n.text)
  if t.begins_with("RECENT RUNS") or t.begins_with("RUN HISTORY"):
   print(tag, ": ", t.replace("\n"," | "))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2025-record-tag-%s.png" % tag) == OK)
 quit()
