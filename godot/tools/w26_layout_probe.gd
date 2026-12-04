extends SceneTree
# Step 47 probe: adapt_layout reflow - compact breakpoint, hand options, narrow clamp, fire-only width.
var g
func _init(): call_deferred("run")
func resize(x, y):
 get_root().size = Vector2i(x, y)
func resize_wait(x, y):
 resize(x, y)
 for i in range(3): await process_frame
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode="easy"; g.options.sound=false
 g.start_level(); g.stop_audio(); g.rng.seed=223
 # 1: tall viewport -> not compact
 resize(900, 900)
 for i in range(2): await process_frame
 print("TALL: panel_y=",g.panel.position.y," msg_font=",g.message.get_theme_font_size("font_size")," (365, 16)")
 # 2: short viewport -> compact
 resize(900, 600)
 for i in range(2): await process_frame
 print("COMPACT: panel_y=",g.panel.position.y," msg_font=",g.message.get_theme_font_size("font_size")," progress_y=",g.progress_label.position.y," (155, 15, 155)")
 # 3: hand options
 await resize_wait(800, 800)
 print("SIZE800: x=",get_root().get_visible_rect().size.x)
 g.options.hand = "left"; g.adapt_layout()
 var left_l = g.controls.offset_left
 g.options.hand = "right"; g.adapt_layout()
 var right_r = g.controls.offset_right
 print("HANDS: left_offset_left=",left_l," right_offset_right=",right_r," (left near 8, right near 792)")
 # 4: narrow width clamp
 g.options.hand = "center"
 await resize_wait(320, 800)
 print("SIZE320: x=",get_root().get_visible_rect().size.x)
 g.adapt_layout()
 var w = g.controls.offset_right - g.controls.offset_left
 print("NARROW: controls_width=",w," (<=304 = size.x-16)")
 # 5: fire-only width in guardian combat with buttons off
 await resize_wait(800, 800)
 g.options.buttons = false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.stop_audio()
 g.adapt_layout()
 var fw = g.controls.offset_right - g.controls.offset_left
 print("FIREONLY: width=",fw," (<=96)")
 quit(0)
