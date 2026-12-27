extends SceneTree
# C2283 probe: the Chase HUD row that counts down to the TOO CLOSE band, its
# width against the chip column, and the same row once the band starts.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="chase"; g.start_level()
 for i in range(30): g._process(1.0/60.0)
 g.shadow_gap = 12.4
 g._process(1.0/60.0)
 var rows: PackedStringArray = g.hud.text.split("\n")
 print("FAR row=[%s] width=%.0f column=%.0f" % [rows[rows.size()-1], g.hud.get_minimum_size().x, g.hud.size.x])
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2283-far.png")
 g.shadow_gap = 6.0
 g._process(1.0/60.0)
 rows = g.hud.text.split("\n")
 print("BAND row=[%s]" % rows[rows.size()-1])
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png("/tmp/look/c2283-band.png")
 quit(0)
