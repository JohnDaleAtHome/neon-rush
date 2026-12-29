extends SceneTree
# C2399ev: the two tallest cards a player can meet, rendered at the landscape
# phone size (844x390). The portrait sizes and 1024x768 have been measured;
# landscape is the shortest viewport the game ships in, and the chase card
# carries the most lines, so this is where a row would fall off the bottom.
func _init(): call_deferred("run")
var g
func shot(name: String):
 await RenderingServer.frame_post_draw
 var img = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
func check(tag: String):
 var screen: Vector2 = root.get_visible_rect().size
 var msg_rect: Rect2 = g.message.get_global_rect()
 print("-- ", tag, " screen=", screen)
 print("   msg=", msg_rect, " lines=", g.message.get_line_count(), " inside=", msg_rect.end.y <= screen.y)
 print("   panel=", g.panel.get_global_rect(), " inside=", g.panel.get_global_rect().end.y <= screen.y)
 var worst := 0.0
 for b in g.panel.get_children():
  if b is Control and b.visible:
   var r: Rect2 = b.get_global_rect()
   worst = maxf(worst, r.end.y)
   print("   BTN ", String(b.name), " ", r, " inside=", r.end.y <= screen.y)
 print("   lowest button bottom=", worst, " screen height=", screen.y)
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.set_process(false)
 g.options.sound = false; g.options.motion = true; g.options.light = false
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 7.2; g.closest_shadow_gap = 6.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 2
 g.finish_run("A tall block caught you.", "RUN OVER", "Tall block. Switch lanes.")
 for i in range(4): await process_frame
 g.panel.modulate.a = 1.0
 check("chase results")
 await shot("z5-landscape-chase-results")
 g.return_menu()
 for i in range(10): await process_frame
 # Longest pause card: chase mid-run, shadow close, every row live.
 g.stats["chase"] = {"best": 4200, "distance": 640, "treats": 40, "seconds": 300, "runs": 9, "golds": 1}
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.score = 3120; g.distance = 512.0; g.collected = 14; g.elapsed = 241.0
 g.shadow_gap = 5.2; g.closest_shadow_gap = 4.1; g.shadow_reliefs = 5
 g.near_miss_total = 12; g.best_near_miss_streak = 4; g.hearts = 1
 g.near_miss_streak = 3; g.near_miss_last = 240.0
 g.toggle_pause()
 for i in range(4): await process_frame
 g.panel.modulate.a = 1.0
 check("chase pause")
 await shot("z6-landscape-chase-pause")
 print("done")
 quit()
