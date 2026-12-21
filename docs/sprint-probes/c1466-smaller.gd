extends SceneTree
func _init(): call_deferred("run")
func toggle(n):
 if n is CheckButton and n.text == "Smaller run stats text": return n
 for c in n.get_children():
  var hit = toggle(c)
  if hit != null: return hit
 return null
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(5): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.light = true
 var ok := true
 for row in [["story",0,0,false,17],["chase",0,0,false,14],["story",4,0,false,14],["story",5,0,false,14],["mission",0,2,false,14],["story",5,0,true,17]]:
  g.mode = row[0]; g.level = row[1]; g.pieces = g.PIECES.slice(0,g.level); g.start_level(); g.mission_phase = row[2]; g.finale = row[3]; g.update_hud()
  var reference: String = g.hud.text
  var sizes: Array[int] = []
  for on in [false,true,false]:
   g.open_settings()
   var pop = g.popup_stack.back()
   var sw = toggle(pop)
   assert(sw != null)
   sw.set_pressed_no_signal(on)
   sw.toggled.emit(on)
   pop.queue_free()
   await process_frame
   g.update_hud()
   sizes.append(g.hud.get_theme_font_size("font_size"))
   if g.hud.text != reference: ok = false
  print("STATS SIZE ", row, " off/on/off=", sizes)
  if sizes != [row[4],14,row[4]]: ok = false
 quit(0 if ok else 1)
