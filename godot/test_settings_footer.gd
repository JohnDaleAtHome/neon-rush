extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.gold_unlocked = false
 for state in ["menu", "paused", "result"]:
  if state == "paused":
   g.mode = "normal"
   g.start_level()
   g.distance = 239.8
   g.collected = 9
   g.toggle_pause()
   assert(g.running and g.paused and g.action.text == "RESUME RUN")
  elif state == "result":
   g.toggle_pause()
   g.guard = 0.0
   g.hurt()
   assert(not g.running and not g.paused and g.action.text == "RETRY CLASSIC")
  var expected := "BACK TO PAUSE MENU" if state == "paused" else "CLOSE SETTINGS"
  var snapshot = [g.running, g.paused, g.action.text, g.elapsed]
  for use_footer in [false, true]:
   var before = g.overlay_root.get_child_count()
   g.options_button.grab_focus()
   g.open_settings()
   var popup = g.overlay_root.get_child(-1)
   var list = popup.get_child(0).get_child(0)
   var top: Button = list.get_child(1)
   var footer: Button = list.get_child(-2)
   assert(top.text == expected and footer.text == expected)
   var sound: Button = list.get_node("SettingsSound")
   assert(sound.text == "TURN SOUND ON" and sound.icon == g.sound_button.icon)
   sound.pressed.emit()
   assert(g.options.sound and sound.text == "TURN SOUND OFF" and sound.text == g.sound_button.text)
   assert(sound.icon == g.sound_button.icon and not g.music_player.playing)
   # Let the confirmation finish so the dummy mixer releases its stream
   # before the next toggle or scene teardown, even on a slow runner.
   assert(g.audio_players.size() == 1)
   var confirmation: AudioStreamPlayer = g.audio_players.front()
   await create_timer(confirmation.stream.get_length() / confirmation.pitch_scale + 0.15).timeout
   sound.pressed.emit()
   assert(not g.options.sound and sound.text == "TURN SOUND ON" and sound.icon == g.sound_button.icon)
   # C2082: the sound button names the Low sound volume setting, in both places.
   var volume: CheckButton = list.get_node("SettingsVolume")
   volume.button_pressed = true
   assert(g.sound_button.text == "TURN SOUND ON · LOW VOLUME" and sound.text == g.sound_button.text, g.sound_button.text)
   volume.button_pressed = false
   assert(g.sound_button.text == "TURN SOUND ON" and sound.text == g.sound_button.text)
   assert(g.audio_players.is_empty())
   var back_to_top: Button = list.get_child(-3)
   var gold: CheckButton = list.get_child(-5)
   var hint: Label = list.get_child(-4)
   assert(back_to_top.text == "BACK TO TOP")
   var scroll := list.get_parent() as ScrollContainer
   scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)
   await process_frame
   assert(scroll.scroll_vertical > 0)
   back_to_top.grab_focus()
   back_to_top.pressed.emit()
   await process_frame
   assert(scroll.scroll_vertical == 0 and list.get_child(2).has_focus())
   assert(gold.disabled and gold.text == "Gold accents (locked)")
   assert("250m and collect 10 treats" in hint.text and "while you're still running" in hint.text and "turn it off here after unlocking it" in hint.text)
   assert(("This run: 11m and 1 treat to go." if state == "paused" else "Modes: CHILL, CLASSIC, RUSH or CHASE.") in hint.text)
   var exit := footer if use_footer else top
   exit.pressed.emit()
   await process_frame
   await process_frame
   assert(g.overlay_root.get_child_count() == before)
   assert(g.options_button.has_focus())
   assert([g.running, g.paused, g.action.text, g.elapsed] == snapshot)
 print("PASS settings exits name destination and preserve menu, pause and result states")
 quit()
