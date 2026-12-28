extends SceneTree
func _init(): call_deferred("run")
func find_btn(g, label:String) -> Button:
 var stack=[g]
 while stack.size()>0:
  var n=stack.pop_back()
  for c in n.get_children(): stack.append(c)
  if n is Button and n.is_visible_in_tree() and n.text==label: return n
 return null
func run():
 # seed a journey at 3 pieces, then boot the menu and press NEW STORY JOURNEY
 var f=FileAccess.open("user://journey.json", FileAccess.WRITE)
 if f: f.store_string(JSON.stringify({"level":3,"pieces":["Moon Dew Vial","Silver Lantern","Cinnamon Blossom"]})); f.close()
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(40): await process_frame
 g.load_checkpoint()
 print("RESET before: level=%d pieces=%s" % [g.level, str(g.pieces)])
 var b=find_btn(g, "NEW STORY JOURNEY")
 print("RESET button found=%s text_on_card=[%s]" % [str(b!=null), g.message.text.replace("\n"," | ").substr(0,160)])
 if b:
  b.emit_signal("pressed")
  for i in range(10): await process_frame
  print("RESET immediately after press: level=%d pieces=%s" % [g.level, str(g.pieces)])
  for i in range(60): await process_frame
  print("RESET 1s after press: level=%d pieces=%s" % [g.level, str(g.pieces)])
 var f2=FileAccess.open("user://journey.json", FileAccess.READ)
 if f2: print("RESET file now: %s" % f2.get_as_text())
 quit(0)
