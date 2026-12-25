extends SceneTree
# C2045: the totals block said "since the game update", a date nobody can check.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var args: PackedStringArray = OS.get_cmdline_user_args()
 var tag: String = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = false
 g.options.light = false
 # A fresh browser: one finished run, then read the totals block.
 g.mode = "normal"
 g.start_level()
 g.set_process(false)
 g.score = 120
 g.distance = 60.0
 g.collected = 3
 g.finish_run("test")
 g.open_stats()
 for i in range(6): await process_frame
 print(tag, ": fresh: ", str(totals_line(g)).replace("\n", " | "))
 g.popup_stack.back().queue_free()
 for i in range(3): await process_frame
 # A save that predates the record must keep the old wording.
 g.totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
 g.totals_scope = "Tracked from this engine update"
 g.add_run_totals()
 g.totals.erase("since")
 g.open_stats()
 for i in range(6): await process_frame
 print(tag, ": old save: ", str(totals_line(g)).replace("\n", " | "))
 quit()

func totals_line(g) -> String:
 for n in g.find_children("*", "Label", true, false):
  var t := str(n.text)
  if t.begins_with("Totals tracked") or t.begins_with("Includes totals"):
   return t.split("\n")[0]
 return "(no totals line)"
