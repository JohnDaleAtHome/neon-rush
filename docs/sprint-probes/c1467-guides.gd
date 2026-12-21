extends SceneTree
func _init(): call_deferred("run")
func toggle(n):
 if n is CheckButton and n.text == "Show lane dividers": return n
 for c in n.get_children():
  var hit = toggle(c)
  if hit != null: return hit
 return null
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(5): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 0; g.options.light = false; g.options.sound = false; g.options.motion_system = false; g.options.motion = true; g.start_level()
 g.spawn_time = 999.0
 for i in range(510): g._process(1.0/60.0)
 var old_edges := []
 for edge in g.track_edges: old_edges.append([edge.visible,edge.transform])
 var counts: Array[int] = []
 for on in [true,false,true]:
  g.open_settings()
  var pop = g.popup_stack.back()
  var sw = toggle(pop)
  assert(sw != null)
  sw.set_pressed_no_signal(on)
  sw.toggled.emit(on)
  pop.queue_free()
  for i in range(5): await process_frame
  var shown := 0
  for stripe in g.lane_guides: shown += int(stripe.visible)
  counts.append(shown)
  var new_edges := []
  for edge in g.track_edges: new_edges.append([edge.visible,edge.transform])
  assert(new_edges == old_edges)
  g.input_action(1)
  assert(g.lane == 2)
  g.input_action(-1)
  assert(g.lane == 1)
  if OS.get_cmdline_user_args().size() > 0:
   assert(root.get_texture().get_image().save_png("/downloads/c1467-arena-%s-%s.png" % [OS.get_cmdline_user_args()[0],"on" if on else "off"]) == OK)
 print("DIVIDERS on/off/on=",counts," track edges unchanged and lanes move the same")
 quit(0 if counts == [2,0,2] else 1)
