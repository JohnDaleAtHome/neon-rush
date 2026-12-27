extends SceneTree
# C2235 probe: what the settings jump dropdown calls itself against what its
# items actually are - group headings, not individual settings.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.open_settings()
 for i in range(10): await process_frame
 for ob in g.find_children("*","OptionButton",true,false):
  if not ob.is_visible_in_tree(): continue
  var items: Array = []
  for i in range(ob.item_count): items.append(ob.get_item_text(i))
  if str(items[0]).begins_with("JUMP"):
   print("JUMP label=%s items=%d list=%s" % [items[0], items.size(), ", ".join(items)])
   break
 quit(0)
