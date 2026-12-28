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
 var f=FileAccess.open("user://journey.json", FileAccess.WRITE)
 if f: f.store_string(JSON.stringify({"level":3,"pieces":["Moon Dew Vial","Silver Lantern","Cinnamon Blossom"]})); f.close()
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(40): await process_frame
 g.load_checkpoint()
 for i in range(5): await process_frame
 print("F before level=%d running=%s action=[%s] fresh=[%s] msg=[%s]" % [g.level, str(g.running), g.action.text, g.fresh_button.text, g.message.text.replace("\n"," | ").substr(0,80)])
 var b=find_btn(g, "NEW STORY JOURNEY")
 print("F found=%s same_as_fresh=%s" % [str(b!=null), str(b==g.fresh_button)])
 b.emit_signal("pressed")
 for i in range(10): await process_frame
 print("F after1 level=%d running=%s fresh=[%s] msg=[%s]" % [g.level, str(g.running), g.fresh_button.text, g.message.text.replace("\n"," | ").substr(0,120)])
 b.emit_signal("pressed")
 for i in range(10): await process_frame
 print("F after2 level=%d running=%s fresh=[%s] msg=[%s]" % [g.level, str(g.running), g.fresh_button.text, g.message.text.replace("\n"," | ").substr(0,120)])
 var f2=FileAccess.open("user://journey.json", FileAccess.READ)
 if f2: print("F file: %s" % f2.get_as_text())
 quit(0)
