extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false);g.stop_audio();g.options.sound=false
 assert(g.opening_card.visible and g.opening_card.texture!=null)
 assert(g.opening_card.mouse_filter==Control.MOUSE_FILTER_IGNORE)
 assert(g.opening_card.get_index()<g.message.get_index())
 var texture_id=g.opening_card.texture.get_instance_id()
 for mode in g.mode_names:
  g.mode=mode;g.start_level()
  assert(not g.opening_card.visible and g.running)
  g.toggle_pause();assert(g.paused and not g.opening_card.visible)
  g.toggle_pause();assert(not g.opening_card.visible)
  g.return_menu();assert(g.opening_card.visible)
  var old_text=g.message.text;g.open_settings();assert(g.popup_stack.size()==1 and g.opening_card.visible)
  g.popup_stack[-1].queue_free();await process_frame
  assert(g.message.text==old_text and g.opening_card.texture.get_instance_id()==texture_id)
 g.mode="story";g.level=0;g.pieces=[];g.start_level();g.pending_advance=true;g.show_story_encounter(0)
 assert(not g.opening_card.visible)
 g.pending_advance=false;g.show_beat("The silver bell rings","Retry","RETRY CHECKPOINT")
 assert(not g.opening_card.visible)
 g.show_beat("RUN COMPLETE","Done","RETRY RUN");assert(not g.opening_card.visible)
 g.return_menu()
 assert(g.action.text == "BEGIN JOURNEY" and "Start in Neon Meadow.\nCollect 6 dew drops, then take the vial.\nThe vial is your first bridge piece." in g.message.text)
 # C2079: a finished journey's menu card acknowledges the reunion instead of
 # reading like a first run.
 g.stats["story"] = {"best": 4321, "runs": 9, "reunions": 1}
 g.return_menu()
 assert("You reunited the moons · best 4,321 pts." in g.message.text and "Begin a new journey in Neon Meadow." in g.message.text, g.message.text)
 # C2087: the reunion card names what a new journey's first chapter asks.
 assert("Level 1 of 6: Collect 6 dew drops, then take the vial." in g.message.text, g.message.text)
 assert(not "The vial is your first bridge piece." in g.message.text and g.action.text == "BEGIN JOURNEY")
 g.stats["story"].erase("reunions")
 g.return_menu()
 assert("Start in Neon Meadow.\nCollect 6 dew drops, then take the vial.\nThe vial is your first bridge piece." in g.message.text)
 for dims in [Vector2i(390,844),Vector2i(844,500),Vector2i(1280,800)]:
  root.size=dims;await process_frame;g.adapt_layout()
  assert(g.opening_card.visible)
  var art=g.opening_card.get_global_rect();var message=g.message.get_global_rect();var panel=g.panel.get_global_rect()
  print("BOUNDS ",dims," art=",art," message=",message," panel=",panel)
  assert(not art.intersects(message) and not art.intersects(panel))
  var ribbon: Label = g.opening_card.get_node("FestivalRibbon")
  assert(ribbon.is_visible_in_tree())
  assert(("lanterns lit for" in ribbon.text) == (art.size.x >= 500.0))
  for c in g.panel.get_children():
   if c.visible:assert(c.get_global_rect().end.y<=root.get_visible_rect().end.y+1)
 var daily_index: int = g.mode_names.find("daily")
 g.stats["daily"] = {"best": 123456789}
 g.stats["daily_last_date"] = g.daily_date()
 g.stats["daily_streak"] = 410
 g.refresh_mode_bests()
 g.mode_select.select(daily_index)
 g.mode_select.item_selected.emit(daily_index)
 for dims in [Vector2i(390,844),Vector2i(844,500),Vector2i(1280,800)]:
  root.size = dims
  await process_frame
  g.adapt_layout()
  await process_frame
  assert("DAILY clear · best 123,456,789 pts · 410d streak" in g.mode_select.get_item_text(daily_index))
  assert(g.mode_select.clip_text and not g.mode_select.fit_to_longest_item)
  for c in g.panel.get_children():
   if c.visible: assert(c.get_global_rect().end.x <= root.get_visible_rect().end.x - 8.0)
 for entry in [["easy", "CHILL", 1, "1 gold run"], ["normal", "CLASSIC", 120, "120 gold runs"], ["hard", "RUSH", 2, "2 gold runs"], ["chase", "CHASE", 3, "3 gold runs"]]:
  g.stats[entry[0]] = {"best": 1234500, "golds": entry[2]}
  g.refresh_mode_bests()
  assert(g.mode_select.get_item_text(g.mode_names.find(entry[0])) == "%s · best 1,234,500 pts · %s" % [entry[1], entry[3]])
 # A returning Story player whose journey is finished does not get the first-launch pitch.
 var first_pitch: String = load("res://scripts/visuals/hud_theme.gd").INTRO_WORDS
 g.mode = "story"
 g.level = 0
 g.stats["story"] = {"best": 10, "reunions": 0}
 assert(g.opening_words() == first_pitch)
 g.stats["story"] = {"best": 10, "reunions": 1}
 assert(g.opening_words() == "The Moon Bridge is whole again.\nBegin another journey whenever you like.")
 g.level = 2
 assert(g.opening_words() == first_pitch)
 g.level = 0
 g.mode = "normal"
 assert(g.opening_words() == first_pitch)
 print("PASS menu-only opening image, six modes, pause/retry/encounter isolation, popup and layout")
 g.stop_audio();g.queue_free();await process_frame;quit()
