extends SceneTree
# Finish the Story star storm with real catches before rendering the reunion.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.large = true
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.boss_hp = 0
 g.begin_finale()
 var wanted := 3
 for i in range(360):
  for item in g.entities:
   if item.get_meta("kind") != "star": continue
   if g.finale_stars < wanted: item.position = Vector3(g.player.position.x, 1.0, -0.5)
   else: item.position.x = g.player.position.x + 10.0
  g._process(1.0 / 60.0)
  if not g.running: break
 assert(not g.running and g.finale_stars == wanted and g.reunion_card.visible)
 for i in range(4): await process_frame
 print("REUNION ", g.reunion_card.words.text.replace("\n", " | "))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
