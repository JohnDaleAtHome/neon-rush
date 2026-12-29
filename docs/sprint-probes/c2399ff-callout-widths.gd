extends SceneTree
# C2399ff: the 88%-of-screen rule (C2379) covers what a callout may occupy. New
# notices have been added since; measure the widest ones the game can write at
# the narrowest phone width.
func _init(): call_deferred("run")
var g
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.mode = "normal"; g.start_level(); g.stop_audio()
 for i in range(6): await process_frame
 var label: Label = g.status_label
 var font := label.get_theme_font("font")
 var size := label.get_theme_font_size("font_size")
 var limit := root.get_visible_rect().size.x * 0.88
 print("canvas width=", root.get_visible_rect().size.x, " limit(88%)=", snappedf(limit, 0.1), " font=", font, " size=", size)
 var samples := [
  "TREATS REPEL SHADOW · SHIELD WON'T",
  "SHADOW PUSHED · 2 TREATS CLEARS IT",
  "SHIELD HELD · NO EXTRA CHARGE",
  "GOLD EARNED · SHADOW 6.4m BACK",
  "TALL BLOCK BLOCKED · SHIELD USED",
  "MAGNET FADED · 3 TREATS LEFT (1.9s)",
  "SIX MOCHI FOUND · CROSSING OPEN",
  "DEW GLOWS OFF THE PATH - STEER TO GATHER",
  "GOLD: 120M + 4 TREATS TO GO",
  "MAGNET ENDING · 0.9s · CHAIN EXPIRED",
  "SHIELD READY · BLOCKS 1 HIT",
  "SWIPE UP/SPACE AT THE SHADOW BAR",
  "HALFWAY TO THE TIANHE BRIDGE",
  "TREAT REPELLED SHADOW · 6.4m",
  "SO CLOSE! CHAIN LOST",
  "DOUBLE CATCH! +20",
  "BREATHING ROOM",
  "THE GUARDIAN WAKES",
  "1 MORE TREAT TO CLEAR TOO CLOSE",
  "3 STARS AT ONCE! +30",
 ]
 var worst := 0.0
 var worst_text := ""
 for t in samples:
  var w := font.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
  var over := w > limit
  print("   %6.1f  %s%s" % [w, "OVER  " if over else "      ", t])
  if w > worst: worst = w; worst_text = t
 print("widest: ", snappedf(worst, 0.1), " (", worst_text, ") vs limit ", snappedf(limit, 0.1))
 print("done")
 quit()
