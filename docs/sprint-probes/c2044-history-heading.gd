extends SceneTree
# C2044: the history controls sat above the only "RUN HISTORY" text.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var args: PackedStringArray = OS.get_cmdline_user_args()
 var tag: String = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.stars = false
 var rows: Array = []
 for i in range(6):
  rows.append({"mode":"normal","score":1200 - i * 10,"distance":300 - i,"treats":5,"seconds":40,"completed_at":Time.get_datetime_string_from_system()})
 g.history = rows
 g.open_stats()
 for i in range(6): await process_frame
 # Jump to the history view the way the popup's own button does.
 var jump: Button = null
 for n in g.find_children("*", "Button", true, false):
  if str(n.text) == "VIEW FULL RUN HISTORY": jump = n
 if jump != null: jump.emit_signal("pressed")
 for i in range(6): await process_frame
 var headings := 0
 for n in g.find_children("*", "Label", true, false):
  if str(n.text).strip_edges() == "RUN HISTORY": headings += 1
 print(tag, ": standalone RUN HISTORY heading: ", headings)
 for n in g.find_children("*", "Label", true, false):
  var t := str(n.text)
  if t.begins_with("RUN HISTORY") or t.begins_with("Showing"):
   print(tag, ": label first line: ", t.split("\n")[0])
 var scroll: ScrollContainer = null
 for n in g.find_children("*", "ScrollContainer", true, false):
  if n.is_visible_in_tree(): scroll = n; break
 if scroll != null: scroll.scroll_vertical = 1900
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2044-history2-%s.png" % tag) == OK)
 quit()
