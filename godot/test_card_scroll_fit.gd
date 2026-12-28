extends SceneTree
# C1873: on a short landscape screen a dense result or pause card used to push
# its last controls off the bottom. The action column is now anchored so every
# button stays on screen and the summary scrolls inside a fixed window above
# it; a screen with room keeps the plain, unscrolled card.
func _init(): call_deferred("run")
func long_chase(g):
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120
 g.distance = 512.0
 g.collected = 14
 g.elapsed = 241.0
 g.shadow_gap = 7.2
 g.closest_shadow_gap = 6.1
 g.shadow_reliefs = 5
 g.near_miss_total = 12
 g.best_near_miss_streak = 4
 g.hearts = 2
# C2215: with the secondary actions paired up, an ordinary result card fits a
# landscape screen whole, so the scroll cases below use a card deliberately
# taller than any real one. The landscape viewport is a fixed 1082x500 content
# box whatever the window size, so that padding is the reliable way to force
# the window to engage.
func long_card(g):
 g.message.text = g.message.text + "\n" + g.message.text
 g.adapt_layout()
func buttons_inside(g) -> bool:
 var screen: float = root.get_visible_rect().size.y
 for button in g.panel.get_children():
  if button is Control and button.visible and button.get_global_rect().end.y > screen:
   print("OFF SCREEN: ", button.get_global_rect(), " screen h ", screen)
   return false
 return true
func card_touch(point: Vector2, index: int, pressed: bool, canceled := false) -> void:
 var event := InputEventScreenTouch.new()
 event.position = root.get_final_transform() * point
 event.index = index
 event.pressed = pressed
 event.canceled = canceled
 Input.parse_input_event(event)
 Input.flush_buffered_events()
func card_drag(point: Vector2, index: int, delta: Vector2) -> void:
 var event := InputEventScreenDrag.new()
 var transform := root.get_final_transform()
 event.position = transform * point
 event.index = index
 event.relative = transform.basis_xform(delta)
 event.screen_relative = event.relative
 Input.parse_input_event(event)
 Input.flush_buffered_events()
func pad_button(button: JoyButton) -> void:
 for pressed in [true, false]:
  var event := InputEventJoypadButton.new()
  event.button_index = button
  event.pressure = 1.0 if pressed else 0.0
  event.pressed = pressed
  Input.parse_input_event(event)
  Input.flush_buffered_events()
  await process_frame
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 # C2215: on a landscape screen the four secondary actions pair up, so an
 # ordinary result shows every line - the Gold goal and the points split
 # included - instead of hiding them behind the scroll cue.
 root.size = Vector2i(844, 390)
 for i in range(3): await process_frame
 long_chase(g)
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 assert(buttons_inside(g), "every result action stays on a short screen")
 assert(g.secondary_grid.columns == 2, "the secondary actions pair up on a landscape card")
 assert(not (g.summary_scrolls() and g.summary_scroll.visible), "an ordinary result fits a landscape card whole")
 assert(g.message.text.contains("pts distance"), "the last result line is on the card") # C2399at: the breakdown names its source
 assert(g.summary_rect.end.y <= g.action.get_global_rect().position.y + 0.5, "the whole summary sits above the action column")
 # A card taller than the window still scrolls instead of pushing a control off.
 # 1082x500 is the landscape content size the game lays out in, and a window of
 # the same size keeps pushed pointer events in the same coordinates.
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
 long_chase(g)
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 long_card(g)
 for i in range(4): await process_frame
 assert(buttons_inside(g), "a long result keeps every action on a short screen")
 assert(g.summary_scrolls() and g.summary_scroll.visible, "a card taller than the window scrolls")
 # C1874: a card opens with its primary action focused and a visible ring, so
 # a keyboard or controller player can move through the buttons.
 assert(g.action.has_focus(), "the result card focuses its primary action")
 assert(g.action.get_theme_stylebox("focus").border_width_left >= 2, "the focused control draws a visible ring")
 # C1875: while there is more text below, a cue says so, and it clears at the end.
 assert(g.summary_cue != null and g.summary_cue.visible, "the scrolled summary shows its scroll cue")
 # C1882: the cue is a control a controller player can reach and press.
 assert(g.summary_cue is Button and g.summary_cue.focus_mode == Control.FOCUS_ALL, "the cue is a focusable control")
 g.summary_cue.pressed.emit()
 for i in range(3): await process_frame
 assert(g.summary_scroll.scroll_vertical > 0, "pressing the cue pages the summary")
 g.summary_scroll.scroll_vertical = 0
 for i in range(3): await process_frame
 # C1885: landing on the scrolling summary shows where focus is.
 g.summary_scroll.grab_focus()
 for i in range(3): await process_frame
 var ring = g.summary_scroll.get_theme_stylebox("panel")
 assert(ring is StyleBoxFlat and ring.border_width_left >= 2, "the focused summary draws a ring")
 assert(g.summary_cue.get_global_rect().position.y >= g.summary_rect.end.y, "the cue sits clear of the summary text")
 g.summary_scroll.scroll_vertical = 9999
 for i in range(4): await process_frame
 assert(not g.summary_cue.visible, "the cue goes away at the end of the summary")
 # C1877: the next card opens at the top of its own summary, not where the last
 # card was left.
 g.summary_top_pending = true
 g.show_summary_scroll(g.summary_rect.position.x, g.summary_rect.position.y, g.summary_rect.size.x, g.summary_rect.size.y)
 for i in range(4): await process_frame
 assert(g.summary_scroll.scroll_vertical == 0, "a fresh card starts its summary at the top")
 assert(g.summary_cue.visible, "the fresh card shows its scroll cue again")
 # C1878: the cue takes the pointer, so it passes the wheel on to the summary.
 var wheel := InputEventMouseButton.new()
 wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
 wheel.pressed = true
 wheel.position = g.summary_cue.get_global_rect().get_center()
 root.push_input(wheel)
 for i in range(3): await process_frame
 assert(g.summary_scroll.scroll_vertical > 0, "the wheel over the cue scrolls the summary")
 # C1887: a wheel turn over a card button reaches the summary too.
 g.summary_scroll.scroll_vertical = 0
 for i in range(3): await process_frame
 var btn_wheel := InputEventMouseButton.new()
 btn_wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
 btn_wheel.pressed = true
 btn_wheel.position = g.action.get_global_rect().get_center()
 root.push_input(btn_wheel)
 for i in range(3): await process_frame
 assert(g.summary_scroll.scroll_vertical == int(g.summary_line_height()), "the wheel over a card button scrolls exactly once")
 # At the same short landscape size, moving the pointer into the gap between
 # two card actions should keep the mouse wheel working and not switch modes.
 g.summary_scroll.scroll_vertical = 0
 await process_frame
 var action_box: Rect2 = g.action.get_global_rect()
 var picker_box: Rect2 = g.mode_select.get_global_rect()
 assert(picker_box.position.y > action_box.end.y)
 var selection: int = g.mode_select.selected
 btn_wheel.position = Vector2(action_box.get_center().x, (action_box.end.y + picker_box.position.y) * 0.5)
 root.push_input(btn_wheel)
 for i in range(3): await process_frame
 assert(g.summary_scroll.scroll_vertical == int(g.summary_line_height()), "wheel in a card-action gap scrolls once")
 assert(g.mode_select.selected == selection and not g.mode_select.get_popup().visible)
 var bar: VScrollBar = g.summary_scroll.get_v_scroll_bar()
 assert(g.message.get_global_rect().end.x + 5.0 <= bar.get_global_rect().position.x, "summary text stays clear of the scrollbar")
 assert(bar.max_value - bar.page > 1.0, "the summary has somewhere to scroll: %s / %s" % [bar.max_value, bar.page])
 g.summary_scroll.scroll_vertical = 100000
 await process_frame
 assert(is_equal_approx(g.summary_scroll.scroll_vertical, bar.max_value - bar.page), "the summary reaches its last line")
 # Touch events must move the summary independently of the mouse backend.
 g.summary_scroll.scroll_vertical = 0
 await process_frame
 var center: Vector2 = g.summary_scroll.get_global_rect().get_center()
 card_touch(center, 0, true)
 card_drag(center - Vector2(0, 4), 0, Vector2(0, -4))
 assert(g.summary_scroll.scroll_vertical == 0, "a short tap wobble is not a drag")
 card_touch(center, 1, true)
 card_drag(center - Vector2(0, 45), 1, Vector2(0, -45))
 card_touch(center, 1, false)
 assert(g.summary_scroll.scroll_vertical == 0, "a second finger does not own the summary")
 card_drag(center - Vector2(0, 35), 0, Vector2(0, -31))
 assert(g.summary_scroll.scroll_vertical == 35, "one 35-unit touch drag scrolls once")
 card_touch(center - Vector2(0, 35), 0, false, true)
 card_drag(center - Vector2(0, 60), 0, Vector2(0, -25))
 assert(g.summary_scroll.scroll_vertical == 35, "a canceled finger cannot keep scrolling")
 assert(not g.running and g.action.text == "RETRY CHASE", "dragging does not restart the run")
 g.summary_scroll.scroll_vertical = 0
 g.action.grab_focus()
 await process_frame
 await pad_button(JOY_BUTTON_RIGHT_SHOULDER)
 assert(g.summary_scroll.scroll_vertical > 0 and g.action.has_focus(), "a shoulder button pages the card without leaving Retry")
 for i in range(8): await pad_button(JOY_BUTTON_RIGHT_SHOULDER)
 assert(is_equal_approx(g.summary_scroll.scroll_vertical, bar.max_value - bar.page), "repeated shoulder presses reach the last page")
 assert(g.action.has_focus() and not g.running, "paging does not activate Retry")
 await pad_button(JOY_BUTTON_LEFT_SHOULDER)
 assert(g.summary_scroll.scroll_vertical < bar.max_value - bar.page and g.action.has_focus(), "the other shoulder button pages back toward the top")
 await pad_button(JOY_BUTTON_DPAD_UP)
 assert(g.summary_cue.has_focus(), "D-pad Up can reach the more-below action")
 await pad_button(JOY_BUTTON_A)
 assert(g.summary_scroll.scroll_vertical > 0, "the south button activates the scroll cue")
 await pad_button(JOY_BUTTON_DPAD_DOWN)
 assert(g.action.has_focus(), "D-pad Down returns to Retry")
 await pad_button(JOY_BUTTON_A)
 assert(g.running and not g.paused, "the south button activates Retry")
 assert(not g.summary_scroll.visible and not g.summary_scrolls(), "Retry closes the old summary scroll window")
 assert(g.message.get_parent() == g.overlay_root and g.message.position.y == 50.0, "Retry puts the Chase opener in the raised landscape header")
 # The same screen with a pause card taller than the window.
 long_chase(g)
 g.toggle_pause()
 for i in range(3): await process_frame
 assert(g.paused and buttons_inside(g), "every pause action stays on a short screen")
 var long_pause: String = g.message.text + "\n" + g.message.text
 g.message.text = long_pause
 g.adapt_layout()
 for i in range(4): await process_frame
 assert(g.summary_scrolls() and g.summary_scroll.visible, "a long pause summary scrolls")
 root.size = Vector2i(667, 375)
 for i in range(4): await process_frame
 assert(buttons_inside(g) and g.summary_scrolls(), "a resize keeps the dense pause card usable")
 assert(g.message.get_global_rect().end.x + 5.0 <= bar.get_global_rect().position.x, "the gap survives a resize with existing scroll content")
 g.summary_scroll.grab_focus()
 # A card that fits closes the window and hands focus back to Resume.
 g.message.text = "PAUSED - your run is frozen."
 g.adapt_layout()
 root.size = Vector2i(390, 844)
 for i in range(4): await process_frame
 assert(not g.summary_scrolls() and g.action.has_focus(), "if the summary fits, focus returns to Resume")
 root.size = Vector2i(667, 375)
 for i in range(4): await process_frame
 g.message.text = long_pause
 g.adapt_layout()
 for i in range(4): await process_frame
 assert(g.summary_scrolls() and g.summary_cue.visible)
 g.summary_cue.grab_focus()
 g.message.text = "PAUSED - your run is frozen."
 g.adapt_layout()
 root.size = Vector2i(390, 844)
 for i in range(4): await process_frame
 assert(not g.summary_cue.visible and g.action.has_focus(), "a disappearing cue hands focus to Resume too")
 root.size = Vector2i(667, 375)
 for i in range(4): await process_frame
 g.toggle_pause()
 assert(not g.summary_scroll.visible and not g.summary_scrolls(), "Resume closes the pause summary scroll window")
 assert(g.message.get_parent() == g.overlay_root and g.message.position.y <= 100.0 and g.message.position.y >= 50.0, "Resume restores the live banner to the HUD rather than the card position")
 # A screen with room keeps the plain card: no scroll window, message in place.
 root.size = Vector2i(390, 844)
 await process_frame
 long_chase(g)
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(3): await process_frame
 assert(buttons_inside(g), "portrait keeps every action on screen")
 assert(not g.summary_scrolls(), "a card that fits does not scroll")
 assert(g.message.position.y == 145.0, "the portrait message keeps its anchor: %s" % g.message.position.y)
 assert(g.secondary_grid.columns == 1, "portrait keeps the single column of secondary actions")
 assert(g.sound_button.size.x >= g.panel.size.x - 1.0, "a single column still fills the card width")
 # Counting a score up adds a bonus row to the card while the player reads it.
 # The card must grow in place: no jump back to the top, no moved buttons.
 root.size = Vector2i(1082, 500)
 for i in range(4): await process_frame
 g.options.motion_system = false
 g.options.motion = false
 long_chase(g)
 g.score = 8120
 g.chain_bonus = 25
 g.jump_bonus = 15
 g.risk_bonus = 15
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 assert(g.beat_countup_target == 8120)
 var lines_before := int(g.message.get_line_count())
 g._process(0.2)
 for i in range(4): await process_frame
 assert(g.message.get_line_count() >= lines_before, "the animated bonus does not shrink the card")
 assert(buttons_inside(g), "the growing card keeps every action on screen")
 g._process(2.0)
 assert(g.beat_countup_target < 0, "the score settles")
 assert(buttons_inside(g), "the settled score keeps every action on screen")
 # A fresh result still opens at the top of its own summary.
 long_chase(g)
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 long_card(g)
 for i in range(4): await process_frame
 assert(g.summary_scrolls() and g.summary_scroll.scroll_vertical == 0, "a new result still starts at the top")
 print("PASS card scroll fit: landscape cards pair their secondary actions, keep every action on screen and scroll a card taller than the window")
 quit()
