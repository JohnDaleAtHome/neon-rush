extends SceneTree
# C2043: the totals count every attempt, but the run history keeps 20 runs and
# never said so.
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
 for count in [20, 3]:
  var rows: Array = []
  for i in range(count):
   rows.append({"mode":"normal","score":1200 - i * 10,"distance":300 - i,"treats":5,"seconds":40,"completed_at":Time.get_datetime_string_from_system()})
  g.history = rows
  g.open_stats()
  for i in range(8): await process_frame
  var heading := ""
  for n in g.find_children("*", "Label", true, false):
   var t := str(n.text)
   if t.begins_with("RUN HISTORY"):
    var lines := t.split("\n")
    heading = " | ".join(lines.slice(0, 3))
  print(tag, ": rows=", count, " heading: ", heading)
  var scroll: ScrollContainer = null
  for n in g.find_children("*", "ScrollContainer", true, false):
   if n.is_visible_in_tree(): scroll = n; break
  if scroll != null: scroll.scroll_vertical = 2600
  for i in range(4): await process_frame
  await RenderingServer.frame_post_draw
  assert(root.get_texture().get_image().save_png("/downloads/c2043-cap2-%s-%d.png" % [tag, count]) == OK)
  g.popup_stack.back().queue_free()
  for i in range(4): await process_frame
 quit()
