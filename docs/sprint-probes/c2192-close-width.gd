extends SceneTree
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.options.sound = false
 g.options.motion_system = false
 g.mode = "chase"
 g.start_level()
 g.set_process(false)
 var font: Font = g.hud.get_theme_default_font()
 for gap in [20.0, 12.4, 9.0, 6.4, 5.4, 2.6]:
  g.shadow_gap = gap
  g.hearts = 3
  g.distance = 212.0
  g.score = 980
  g._process(0.02)
  var rows: PackedStringArray = g.hud.text.split("\n")
  var line := str(rows[rows.size() - 1])
  var w: float = font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
  print("GAP %.1f  W %.1f  END %.1f  PAUSE_X %.1f  %s" % [gap, w, 16.0 + w, g.pause_button.position.x, line])
 quit()
