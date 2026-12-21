extends SceneTree
func _init(): call_deferred("run")
func find_toggle(n):
 if n is CheckButton and n.text == "Run-start hints": return n
 for c in n.get_children():
  var r = find_toggle(c)
  if r != null: return r
 return null
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 1; g.pieces = g.PIECES.slice(0, 1)
 g.options.light = true; g.options.sound = false; g.options.banners = true
 g.start_level(); g.spawn_time = 999.0
 var on_at_start: float = g.banner_time
 for i in range(30): g._process(1.0/60.0)
 assert(g.message.text.contains("Crater"))
 g.open_settings()
 var toggle = find_toggle(g.popup_stack.back())
 assert(toggle != null and toggle.button_pressed)
 toggle.button_pressed = false
 assert(not g.options.banners and g.banner_time > 6.0)
 var current_after_toggle: float = g.banner_time
 g.popup_stack.back().queue_free()
 for i in range(3): await process_frame
 g.start_level(); g.spawn_time = 999.0
 var off_at_start: float = g.banner_time
 for i in range(30): g._process(1.0/60.0)
 g.pickup_feedback_time = 0.0
 g.update_hud()
 assert(g.message.text.is_empty())
 assert(g.status_label.text == g.STORY_INTRO_LINES[1] and not g.status_label.text.is_empty())
 var intro: String = g.status_label.text
 g.elapsed = 12.4; g._process(1.0/60.0)
 assert(g.status_label.text != "HALFWAY TO THE SILVER LANTERN")
 g.elapsed = 12.6; g._process(1.0/60.0)
 assert(g.status_label.text == "HALFWAY TO THE SILVER LANTERN")
 assert(is_equal_approx(on_at_start, 7.0) and is_equal_approx(off_at_start, 0.1))
 print("HINTS on=", on_at_start, " current_after_toggle=", current_after_toggle, " off_next=", off_at_start, " intro=", intro, " midpoint=", g.status_label.text)
 quit()
