extends SceneTree
func _init():call_deferred("run")
func accept():
 var e=InputEventAction.new();e.action="ui_accept";e.pressed=true;Input.parse_input_event(e);await process_frame
 e=InputEventAction.new();e.action="ui_accept";e.pressed=false;Input.parse_input_event(e);await process_frame;await process_frame
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 for paused in [false,true]:
  if paused:g.start_level();g.toggle_pause()
  var before=g.overlay_root.get_child_count();var state=[g.level,g.pieces.duplicate(),g.options.duplicate(true),g.stats.duplicate(true),g.elapsed,g.running,g.paused]
  for name in ["settings","stats"]:
   var opener=g.options_button if name=="settings" else g.stats_button
   opener.grab_focus()
   for repeat in range(3):
    if name=="settings":g.open_settings()
    else:g.open_stats()
    await process_frame
    var popup=g.popup_stack.back();var list=popup.get_child(0).get_child(0);var close=list.get_child(1)
    assert(close.has_focus() and opener.focus_mode==Control.FOCUS_NONE)
    var close_ring: StyleBoxFlat = close.get_theme_stylebox("focus")
    assert(close_ring.border_width_left == 2 and not close_ring.draw_center)
    if name == "settings":
     var toggle = list.find_child("SettingsVolume", true, false)
     var toggle_ring: StyleBoxFlat = toggle.get_theme_stylebox("focus")
     assert(toggle_ring.border_width_top == 2 and toggle_ring.border_color == close_ring.border_color)
     var jump = list.get_child(2)
     var jump_ring: StyleBoxFlat = jump.get_theme_stylebox("focus")
     assert(jump_ring.border_width_bottom == 2 and not jump_ring.draw_center)
    assert(g.popup_stack.size()==1 and g.overlay_root.get_child_count()==before+2)
    assert(g.overlay_root.get_child(-2).mouse_filter==Control.MOUSE_FILTER_STOP)
    var callbacks=g.get_viewport().get_signal_connection_list("size_changed").size()
    for size in [Vector2i(844,390),Vector2i(320,568),Vector2i(1280,720),Vector2i(390,844)]:
     root.size=size;await process_frame;await process_frame
     var rect=popup.get_global_rect();var bounds=g.get_viewport().get_visible_rect()
     assert(rect.position.x>=0 and rect.position.y>=0 and rect.end.x<=bounds.end.x+1 and rect.end.y<=bounds.end.y+1)
     assert(popup.get_child(0).size.y<=rect.size.y)
     var scroll := popup.get_child(0) as ScrollContainer
     var bar := scroll.get_v_scroll_bar()
     if bar.visible:
      assert(close.get_global_rect().end.x + 4 <= bar.get_global_rect().position.x, "the scrollbar must not cover the controls")
     assert(not scroll.get_h_scroll_bar().visible)
     assert(g.get_viewport().get_signal_connection_list("size_changed").size()==callbacks)
    for key in [KEY_P,KEY_M,KEY_LEFT,KEY_SPACE]:
     var e=InputEventKey.new();e.keycode=key;e.pressed=true;g._unhandled_key_input(e)
    assert([g.level,g.pieces,g.options,g.stats,g.elapsed,g.running,g.paused]==state)
    await accept()
    assert(g.get_viewport().get_signal_connection_list("size_changed").size()==callbacks-1)
    assert(g.popup_stack.is_empty() and g.overlay_root.get_child_count()==before)
    assert(opener.has_focus() and opener.focus_mode==Control.FOCUS_ALL)
  g.options_button.grab_focus();g.open_settings();await process_frame
  var settings=g.popup_stack.back();var button: Button
  for child in settings.get_child(0).get_child(0).get_children():
   if child is Button and child.text=="ART CREDITS": button=child;break
  assert(button!=null);button.grab_focus();button.pressed.emit();await process_frame
  assert(g.popup_stack.size()==2 and button.focus_mode==Control.FOCUS_NONE)
  var escape=InputEventKey.new();escape.keycode=KEY_ESCAPE;escape.pressed=true
  g._unhandled_key_input(escape);await process_frame;await process_frame
  assert(g.popup_stack.size()==1 and button.has_focus())
  g._unhandled_key_input(escape);await process_frame;await process_frame
  assert(g.popup_stack.is_empty() and g.options_button.has_focus())
  assert(g.overlay_root.get_child_count()==before)
  assert([g.level,g.pieces,g.options,g.stats,g.elapsed,g.running,g.paused]==state)
 g.queue_free();await process_frame
 print("PASS Settings/Stats focus ownership, one Enter close, background shortcut/pointer isolation, nested Escape and state/focus restoration")
 quit()
