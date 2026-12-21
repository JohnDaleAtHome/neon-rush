extends SceneTree
func _init(): call_deferred("run")
func toggle(n):
 if n is CheckButton and n.text == "Yellow run stats text": return n
 for c in n.get_children():
  var hit = toggle(c)
  if hit != null: return hit
 return null
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(5): await process_frame
 g.set_process(false)
 g.mode = "story"; g.level = 0; g.options.light = true; g.options.sound = false; g.options.contrast = false; g.start_level()
 g.spawn_time = 999.0
 for i in range(510): g._process(1.0/60.0)
 g.update_hud()
 for i in range(5): await process_frame
 var before: String = g.hud.text
 var palette: bool = g.options.cbsafe
 var hues: Array[String] = []
 for on in [false,true,false]:
  g.open_settings()
  var pop = g.popup_stack.back()
  var sw = toggle(pop)
  assert(sw != null)
  sw.set_pressed_no_signal(on)
  sw.toggled.emit(on)
  pop.queue_free()
  for i in range(5): await process_frame
  assert(g.hud.visible and g.hud.text == before and g.options.cbsafe == palette)
  hues.append(g.hud.get_theme_color("font_color").to_html(false))
  if OS.get_cmdline_user_args().size() > 0:
   assert(root.get_texture().get_image().save_png("/downloads/c1465-arena-%s-%s.png" % [OS.get_cmdline_user_args()[0],"on" if on else "off"]) == OK)
 print("HUD CONTRAST white/yellow/white=",hues," palette preserved=",palette)
 quit(0 if hues == ["ffffff","ffffb0","ffffff"] else 1)
