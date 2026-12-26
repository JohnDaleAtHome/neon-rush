extends SceneTree
func _init(): call_deferred("run")
func setting(g, after: bool, words_before: String, words_after: String):
 assert(g.paused and words_before in g.message.text, g.message.text)
 var clock: float = g.elapsed
 var crossing_clock: float = g.unlock_time
 var boss_clock: float = g.boss_clock
 g.open_settings()
 var popup: PanelContainer = g.popup_stack.back()
 var movement: CheckButton
 for child in popup.get_child(0).get_child(0).get_children():
  if child is CheckButton and child.text == "Movement buttons": movement = child
 assert(movement != null and movement.button_pressed)
 movement.button_pressed = false
 print("Movement buttons off: ",g.message.text.replace("\n", " | "))
 assert((words_after if after else words_before) in g.message.text, g.message.text)
 movement.button_pressed = true
 assert(words_before in g.message.text)
 movement.button_pressed = false
 popup.queue_free()
 await process_frame
 await process_frame
 assert(g.paused and g.elapsed == clock and g.unlock_time == crossing_clock and g.boss_clock == boss_clock)
func take_shot(g, args, tag: String):
 g.panel.modulate.a = 1.0
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2128-story-pause-%s-%s-%s.png" % [args[0],args[1],tag]) == OK)
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.buttons = true
 g.mode = "story"
 g.level = 3
 g.pieces = g.PIECES.slice(0,3)
 g.start_level()
 g.begin_unlock()
 for i in range(120): g._process(1.0 / 60.0)
 g.input_action(-1)
 for i in range(5): g._process(1.0 / 60.0)
 assert(g.playable_sea_exit())
 g.toggle_pause()
 await setting(g, after, "Left wave ahead: JUMP or Space.", "Left wave ahead: swipe up or Space.")
 assert(("Swipe right/→ to center" if after else "RIGHT/→ to center") in g.message.text)
 await take_shot(g,args,"sea")
 g.toggle_pause()
 assert(not g.controls.visible and g.playable_sea_exit())
 g.level = 5
 g.options.buttons = true
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g._process(1.0 / 60.0)
 assert(g.guardian_aim_event == "warning")
 g.toggle_pause()
 await setting(g, after, "LEFT/RIGHT (← →) or JUMP/Space.", "Side swipe/← → or swipe up/Space.")
 await take_shot(g,args,"guardian")
 quit()
