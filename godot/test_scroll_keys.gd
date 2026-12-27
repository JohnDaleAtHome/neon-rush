extends SceneTree
# C1892-C1897: a ScrollContainer ignores PageUp, PageDown, Home and End, so a
# keyboard player could focus the summary or open How to Play and still not
# read past the first window. This locks in the keys, the line snapping, the
# focus handoff when the cue hides, and the popup paging.
func _init(): call_deferred("run")
func key(k: int) -> void:
 var down := InputEventKey.new()
 down.keycode = k
 down.physical_keycode = k
 down.pressed = true
 root.push_input(down)
 var up := InputEventKey.new()
 up.keycode = k
 up.physical_keycode = k
 up.pressed = false
 root.push_input(up)
func pad_button(button: JoyButton) -> void:
 for pressed in [true, false]:
  var event := InputEventJoypadButton.new()
  event.button_index = button
  event.pressed = pressed
  root.push_input(event)
func dense_card(g) -> void:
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
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion = true
 g.options.light = false
 root.size = Vector2i(1082, 500)
 for i in range(3): await process_frame
 dense_card(g)
 for i in range(8): await process_frame
 # C2215: the paired secondary actions give a landscape card more room, so the
 # summary is doubled to stay taller than the window this suite needs.
 g.message.text = g.message.text + "\n" + g.message.text
 g.adapt_layout()
 for i in range(8): await process_frame
 var scroll: ScrollContainer = g.summary_scroll
 assert(g.summary_scrolls() and scroll.visible)
 var bar := scroll.get_v_scroll_bar()
 var reach: float = bar.max_value - bar.page
 assert(reach > 0.0, "the card must overflow for this test")
 # Page keys with the summary focused.
 scroll.grab_focus()
 await process_frame
 key(KEY_PAGEDOWN)
 for i in range(3): await process_frame
 assert(scroll.scroll_vertical > 0, "PageDown must page the focused summary")
 key(KEY_END)
 for i in range(3): await process_frame
 assert(is_equal_approx(float(scroll.scroll_vertical), reach), "End must reach the bottom")
 assert(not g.summary_cue.visible, "the cue must clear at the bottom")
 key(KEY_HOME)
 for i in range(3): await process_frame
 assert(scroll.scroll_vertical == 0, "Home must return to the top")
 assert(g.summary_cue.visible, "the cue must come back at the top")
 # The same keys work with focus on one of the card's buttons.
 var target: Button = null
 for child in g.panel.get_children():
  if child is Button and child.visible:
   target = child
   break
 assert(target != null)
 target.grab_focus()
 await process_frame
 key(KEY_PAGEDOWN)
 for i in range(3): await process_frame
 assert(scroll.scroll_vertical > 0, "PageDown must page with focus on a button")
 assert(root.gui_get_focus_owner() == target, "paging must not move focus")
 # Wheel turns land on whole text lines.
 var line: float = g.summary_line_height()
 assert(line > 1.0)
 var whole: bool = is_equal_approx(fmod(float(scroll.scroll_vertical), line), 0.0)
 assert(whole, "a wheel or page must land on a line edge")
 # A touch or thumb drag can stop halfway between lines. Ensure both paging
 # directions align to a text line even when neither reaches a scroll edge.
 g.message.text += "\nAdditional summary detail.".repeat(5)
 g.adapt_layout()
 for i in range(4): await process_frame
 var span := int(maxf(1.0, floorf(scroll.size.y * 0.85 / line)) * line)
 var partial := int(line / 2.0)
 assert(bar.max_value - bar.page > span + partial)
 scroll.scroll_vertical = partial
 key(KEY_PAGEDOWN)
 for i in range(3): await process_frame
 assert(scroll.scroll_vertical == span, "PageDown aligns down without skipping an extra line")
 scroll.scroll_vertical = span + partial
 key(KEY_PAGEUP)
 for i in range(3): await process_frame
 assert(scroll.scroll_vertical == int(line), "PageUp aligns up without skipping an extra line")
 assert(root.gui_get_focus_owner() == target, "aligning on a line edge must not move button focus")
 # Hiding the cue while it holds focus hands focus to the summary, not nowhere.
 scroll.scroll_vertical = 0
 for i in range(3): await process_frame
 g.summary_cue.grab_focus()
 await process_frame
 assert(g.summary_cue.has_focus())
 key(KEY_END)
 for i in range(3): await process_frame
 assert(not g.summary_cue.visible)
 assert(root.gui_get_focus_owner() != null, "focus must not be lost when the cue hides")
 assert(root.gui_get_focus_owner() == scroll, "focus must land on the summary")
 # A popup pages the same way.
 var help = load("res://scripts/visuals/how_to_play.gd")
 help.open(g)
 for i in range(6): await process_frame
 var popup_scroll: ScrollContainer = null
 for child in g.popup_stack.back().get_children():
  if child is ScrollContainer:
   popup_scroll = child
 assert(popup_scroll != null)
 assert(popup_scroll.get_v_scroll_bar().max_value - popup_scroll.get_v_scroll_bar().page > 0.0)
 key(KEY_PAGEDOWN)
 for i in range(3): await process_frame
 assert(popup_scroll.scroll_vertical > 0, "PageDown must page an open popup")
 assert(popup_scroll.has_focus(), "keyboard paging lands on the text-only Help reading area")
 key(KEY_ENTER)
 await process_frame
 assert(g.popup_stack.size() == 1 and popup_scroll.has_focus(), "Enter must not close Help through an offscreen Back button")
 key(KEY_END)
 for i in range(3): await process_frame
 assert(is_equal_approx(float(popup_scroll.scroll_vertical), popup_scroll.get_v_scroll_bar().max_value - popup_scroll.get_v_scroll_bar().page), "End must reach the bottom of a popup")
 key(KEY_HOME)
 for i in range(3): await process_frame
 assert(popup_scroll.scroll_vertical == 0, "Home must return a popup to the top")
 pad_button(JOY_BUTTON_RIGHT_SHOULDER)
 for i in range(3): await process_frame
 assert(popup_scroll.scroll_vertical == int(popup_scroll.size.y * 0.85), "controller can page through Help without skipping sections")
 assert(popup_scroll.has_focus(), "a text-only page takes focus rather than leaving the back button active")
 pad_button(JOY_BUTTON_A)
 await process_frame
 assert(g.popup_stack.size() == 1 and popup_scroll.has_focus(), "Confirm does not activate the now hidden Back button")
 pad_button(JOY_BUTTON_LEFT_SHOULDER)
 await process_frame
 assert(popup_scroll.scroll_vertical == 0 and root.gui_get_focus_owner() is Button, "controller pages back to a visible control")
 for view in ["help", "credits"]:
  if view == "credits":
   g.popup_stack.back().queue_free()
   await process_frame
   load("res://scripts/visuals/art_credits.gd").open(g)
   for i in range(4): await process_frame
  var container := g.popup_stack.back().get_child(0) as ScrollContainer
  var list := container.get_child(0) as VBoxContainer
  var back_to_top := list.get_child(-2) as Button
  assert(back_to_top.text == "BACK TO TOP")
  back_to_top.grab_focus()
  for i in range(4): await process_frame
  assert(container.scroll_vertical > 0)
  key(KEY_ENTER)
  for i in range(4): await process_frame
  var expected := list.get_child(2 if view == "help" else 1) as Button
  assert(container.scroll_vertical == 0 and expected.has_focus())
  assert(container.get_global_rect().encloses(expected.get_global_rect()), "Back to Top must leave visible keyboard focus")
 for view in ["help", "settings"]:
  g.popup_stack.back().queue_free()
  await process_frame
  if view == "help": help.open(g)
  else: g.open_settings()
  for i in range(4): await process_frame
  var container := g.popup_stack.back().get_child(0) as ScrollContainer
  var jump := container.get_child(0).get_child(2) as OptionButton
  var first := 0
  for repeat in range(2):
   key(KEY_HOME)
   assert(container.scroll_vertical == 0)
   jump.get_popup().index_pressed.emit(3)
   for i in range(3): await process_frame
   assert(jump.selected == 0 and container.scroll_vertical > 0)
   if view == "help":
    var heading := container.get_child(0).get_child(7) as Label
    assert(heading.text == "STORY" and heading.has_focus())
    assert(container.get_global_rect().encloses(heading.get_global_rect()), "Help jump focus stays onscreen")
    var highlight := heading.get_theme_stylebox("focus") as StyleBoxFlat
    assert(highlight != null and highlight.border_width_bottom == 2, "the Help heading shows a focus marker")
   if repeat == 0: first = container.scroll_vertical
   else: assert(container.scroll_vertical == first, "the same jump must work again after Home")
 var settings := g.popup_stack.back().get_child(0) as ScrollContainer
 var settings_list := settings.get_child(0) as VBoxContainer
 var settings_jump := settings_list.get_child(2) as OptionButton
 key(KEY_HOME)
 await process_frame
 settings_list.get_child(1).grab_focus()
 key(KEY_PAGEDOWN)
 await process_frame
 var key_focus := root.gui_get_focus_owner() as BaseButton
 assert(settings.scroll_vertical > 0 and key_focus is CheckButton)
 assert(settings.get_global_rect().encloses(key_focus.get_global_rect()), "keyboard paging focuses a visible Settings control")
 var prior_key_toggle := key_focus.button_pressed
 key(KEY_ENTER)
 assert(g.popup_stack.size() == 1 and key_focus.button_pressed != prior_key_toggle, "Enter activates the visible toggle, not hidden Back")
 key(KEY_ENTER)
 assert(key_focus.button_pressed == prior_key_toggle)
 key(KEY_END)
 await process_frame
 assert(settings.get_global_rect().encloses(root.gui_get_focus_owner().get_global_rect()))
 key(KEY_HOME)
 settings_jump.grab_focus()
 await process_frame
 pad_button(JOY_BUTTON_RIGHT_SHOULDER)
 await process_frame
 var paged_focus := root.gui_get_focus_owner() as BaseButton
 assert(settings.scroll_vertical > 0 and paged_focus != settings_jump, "paging replaces hidden Settings focus")
 assert(settings.get_global_rect().encloses(paged_focus.get_global_rect()), "the controller highlight stays on the current Settings page")
 assert(paged_focus is CheckButton, "the new focus is a visible setting, not the hidden Close button")
 var old_state := paged_focus.button_pressed
 pad_button(JOY_BUTTON_A)
 assert(g.popup_stack.size() == 1 and paged_focus.button_pressed != old_state, "Confirm operates the visible setting")
 pad_button(JOY_BUTTON_A)
 assert(paged_focus.button_pressed == old_state)
 pad_button(JOY_BUTTON_LEFT_SHOULDER)
 await process_frame
 assert(settings.scroll_vertical == 0 and settings.get_global_rect().encloses(root.gui_get_focus_owner().get_global_rect()))
 for direction in [JOY_BUTTON_RIGHT_SHOULDER, JOY_BUTTON_LEFT_SHOULDER]:
  for step in range(20):
   var old_offset := settings.scroll_vertical
   pad_button(direction)
   await process_frame
   assert(settings.get_global_rect().encloses(root.gui_get_focus_owner().get_global_rect()), "every Settings page has an onscreen focus target")
   if settings.scroll_vertical == old_offset: break
 assert(settings.scroll_vertical == 0)
 settings_jump.show_popup()
 await process_frame
 assert(settings_jump.get_popup().visible)
 pad_button(JOY_BUTTON_RIGHT_SHOULDER)
 assert(settings.scroll_vertical == 0, "an open Settings picker owns its input")
 settings_jump.get_popup().hide()
 await process_frame
 for index in range(1, settings_jump.get_item_count()):
  key(KEY_HOME)
  settings_jump.grab_focus()
  await process_frame
  settings_jump.get_popup().index_pressed.emit(index)
  for i in range(3): await process_frame
  var focused := root.gui_get_focus_owner() as BaseButton
  assert(focused != null and focused != settings_jump)
  assert(settings.get_global_rect().encloses(focused.get_global_rect()), "a Settings jump must land on an onscreen control")
  assert((settings_list.get_child(focused.get_index() - 1) as Label).text == settings_jump.get_item_text(index))
 # A controller can back out from halfway through Help, without closing the
 # Settings popup it came from or resuming a game.
 var help_action: Button
 for child in settings_list.get_children():
  if child is Button and child.text == "HOW TO PLAY": help_action = child
 assert(help_action != null)
 help_action.grab_focus()
 help_action.pressed.emit()
 for i in range(4): await process_frame
 var help_panel := g.popup_stack.back() as PanelContainer
 var help_scroll := help_panel.get_child(0) as ScrollContainer
 var help_jump := help_scroll.get_child(0).get_child(2) as OptionButton
 help_jump.show_popup()
 await process_frame
 assert(help_jump.get_popup().visible)
 pad_button(JOY_BUTTON_B)
 await process_frame
 assert(g.popup_stack.size() == 2, "East does not close Help from under its open section picker")
 help_jump.get_popup().hide()
 await process_frame
 pad_button(JOY_BUTTON_RIGHT_SHOULDER)
 await process_frame
 assert(help_scroll.scroll_vertical > 0)
 pad_button(JOY_BUTTON_B)
 for i in range(4): await process_frame
 assert(g.popup_stack.size() == 1 and help_action.has_focus(), "East closes only Help and returns focus to Settings")
 settings_jump.grab_focus()
 settings_jump.show_popup()
 await process_frame
 assert(settings_jump.get_popup().visible)
 pad_button(JOY_BUTTON_B)
 await process_frame
 assert(g.popup_stack.size() == 1, "an open Settings dropdown blocks Back from closing the underlying menu")
 settings_jump.get_popup().hide()
 await process_frame
 pad_button(JOY_BUTTON_B)
 for i in range(3): await process_frame
 assert(g.popup_stack.is_empty(), "the next East goes back one more menu")
 # Stats has two dropdowns and can page into text-only history.
 g.stats_button.grab_focus()
 g.stats_button.pressed.emit()
 for i in range(4): await process_frame
 var stats_panel := g.popup_stack.back() as PanelContainer
 var stats_scroll := stats_panel.get_child(0) as ScrollContainer
 var stats_pickers: Array = stats_panel.get_meta("controller_page_pickers")
 assert(stats_pickers.size() == 2)
 var initial_stats_focus := root.gui_get_focus_owner()
 key(KEY_PAGEDOWN)
 await process_frame
 var keyboard_target := root.gui_get_focus_owner()
 assert(stats_scroll.scroll_vertical > 0, "PageDown scrolls the Stats overview")
 assert(keyboard_target != initial_stats_focus and stats_scroll.get_global_rect().encloses(keyboard_target.get_global_rect()), "PageDown moves focus off the hidden Close button")
 key(KEY_ENTER)
 await process_frame
 assert(g.popup_stack.back() == stats_panel, "Enter does not close Stats from a different page")
 key(KEY_HOME)
 await process_frame
 assert(stats_scroll.scroll_vertical == 0 and stats_scroll.get_global_rect().encloses(root.gui_get_focus_owner().get_global_rect()), "Home returns to the overview with visible focus")
 pad_button(JOY_BUTTON_RIGHT_SHOULDER)
 await process_frame
 assert(stats_scroll.scroll_vertical > 0, "the shoulder pages the Stats overview")
 pad_button(JOY_BUTTON_LEFT_SHOULDER)
 await process_frame
 assert(stats_scroll.scroll_vertical == 0)
 for picker in stats_pickers:
  picker.grab_focus()
  picker.show_popup()
  await process_frame
  assert(picker.get_popup().visible)
  pad_button(JOY_BUTTON_B)
  await process_frame
  assert(g.popup_stack.back() == stats_panel)
  picker.get_popup().hide()
  await process_frame
 pad_button(JOY_BUTTON_B)
 for i in range(3): await process_frame
 assert(g.popup_stack.is_empty() and g.stats_button.has_focus(), "Back closes Stats and returns focus")
 print("SCROLL KEYS OK")
 quit()
