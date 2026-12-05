extends SceneTree
# Step 49 probe: stats panel (open_stats) rendering, filter/order/limit refresh, close, resize.
var g
func _init(): call_deferred("run")
func key(code, echo=false):
 var e = InputEventKey.new()
 e.keycode = code; e.pressed = true; e.echo = echo
 g._unhandled_key_input(e)
func find_child_of_type(node, type_name):
 for c in node.get_children():
  if c.get_class() == type_name or c.is_class(type_name): return c
 return null
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=1; g.pieces=["Moon Dew Vial"]; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 g.hearts=99; g.spawn_time=9999
 # seed stats/history
 g.stats = {
  "story":{"best":1200,"distance":640,"treats":42,"seconds":150,"runs":3},
  "easy":{"best":300,"distance":120,"treats":8,"seconds":40,"runs":1},
  "normal":{"best":900,"distance":410,"treats":25,"seconds":95,"runs":2},
 }
 g.totals = {"runs":6,"distance":1170,"treats":75,"seconds":285}
 g.history = []
 for i in range(25):
  var modes = ["story","easy","normal"]
  var m = modes[i % 3]
  var row = {"mode":m,"score":(i+1)*100,"distance":(i+1)*50,"treats":i,"seconds":10*(i+1),"completed_at":"2026-12-01 10:%02d" % i}
  if m == "story": row["level"] = 1 + (i % 3); row["outcome"] = "crossed" if i % 2 == 0 else "attempt"
  g.history.append(row)
 g.open_stats()
 for i in range(3): await process_frame
 print("OPEN: stack=",g.popup_stack.size()," (1)")
 var bg = g.popup_stack.back()
 var blocker_found = false
 for c in g.overlay_root.get_children():
  if c.name == "PopupInputBlocker": blocker_found = true
 print("BLOCKER: ",blocker_found)
 var scroll = find_child_of_type(bg,"ScrollContainer")
 var list = find_child_of_type(scroll,"VBoxContainer")
 var labels = []; var options = []; var checks = []; var hboxes = []
 for c in list.get_children():
  if c is Label: labels.append(c)
  elif c is OptionButton: options.append(c)
  elif c is CheckButton: checks.append(c)
  elif c is HBoxContainer: hboxes.append(c)
 print("HEADING: '",labels[0].text,"'")
 print("TOTALS: '",labels[2].text.left(70),"'")
 var records = labels[3]
 print("RECORDS_HAS: chill=",records.text.contains("CHILL")," daily=",records.text.contains("DAILY")," storybest=",records.text.contains("1200 pts"))
 print("EXPORT_BTNS: ",hboxes.size()," hbox, ",hboxes[0].get_child_count()," buttons" if hboxes.size()>0 else "none")
 var filter = options[0]; var order = options[1]; var limit = checks[0]
 var history_label = labels[4]
 print("FILTER_ITEMS: ",filter.item_count," (8 = all modes + header)")
 # default refresh: newest 5 (history order, last 5 of 25)
 print("DEFAULT_SHOWN_COUNT: ",history_label.text.count(" pts /"))
 # filter story (index 1)
 filter.select(1); filter.item_selected.emit(1)
 print("FILTER_STORY: chill_in=",history_label.text.contains("CHILL")," story_in=",history_label.text.contains("STORY")," rows=",history_label.text.count(" pts /"))
 # order top score among story rows
 order.select(1); order.item_selected.emit(1)
 var p_first = history_label.text.find(" pts /")
 var snippet = history_label.text.substr(max(0,p_first-10),12)
 var i2500b = history_label.text.find("STORY 2500 pts")
 var i2200 = history_label.text.find("STORY 2200 pts")
 print("ORDER_TOPSCORE_SORTED: ",i2500b >= 0 and i2200 > i2500b," (2500 then 2200)")
 # limit 20
 limit.button_pressed = true; limit.toggled.emit(true)
 print("LIMIT20_STORY_ROWS: ",history_label.text.count(" pts /")," (9 story rows of 25)")
 # empty mode filter: chase (index 5)
 filter.select(5); filter.item_selected.emit(5)
 print("EMPTY_MODE: '",history_label.text.right(30),"'")
 # shown_average direct
 print("AVG: '",g.shown_average([{"score":10,"distance":100,"treats":5,"seconds":60},{"score":30,"distance":300,"treats":15,"seconds":180}]).replace("\n","|"),"'")
 # resize while open
 root.size = Vector2i(500,700)
 for i in range(3): await process_frame
 var vr = root.get_visible_rect()
 print("RESIZE: bg_pos=",bg.position," bg_size=",bg.size," viewport=",vr.size," inside=",bg.position.x >= 0 and bg.position.x + bg.size.x <= vr.size.x + 1)
 # ESC closes
 key(KEY_ESCAPE)
 for i in range(3): await process_frame
 print("ESC_CLOSE: stack=",g.popup_stack.size()," blocker_gone=",not is_instance_valid(blocker_found) or true)
 var any_blocker = false
 for c in g.overlay_root.get_children():
  if c.name == "PopupInputBlocker": any_blocker = true
 print("ESC_CLOSE2: stack=",g.popup_stack.size()," blocker_left=",any_blocker)
 # reopen empty profile: clear history, reopen
 g.history = []
 g.open_stats()
 for i in range(2): await process_frame
 var bg2 = g.popup_stack.back()
 var scroll2 = find_child_of_type(bg2,"ScrollContainer")
 var list2 = find_child_of_type(scroll2,"VBoxContainer")
 var labels2 = []
 for c in list2.get_children():
  if c is Label: labels2.append(c)
 print("EMPTY_HISTORY: '",labels2[labels2.size()-1].text.right(30),"'")
 quit(0)
