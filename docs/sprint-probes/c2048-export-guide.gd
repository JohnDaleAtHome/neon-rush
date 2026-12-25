extends SceneTree

func _init(): call_deferred("run")

func run():
 var game = load("res://scenes/main.tscn").instantiate()
 root.add_child(game)
 await process_frame
 game.set_process(false)
 var guide = load("res://scripts/visuals/how_to_play.gd")
 guide.open(game)
 for i in range(5): await process_frame
 var scroll := game.popup_stack.back().get_child(0) as ScrollContainer
 var target: Label = null
 for node in scroll.find_children("*", "Label", true, false):
  if "EXPORT JSON" in node.text and "RUN HISTORY" in node.text:
   target = node
   break
 assert(target != null)
 for line in target.text.split("\n"):
  if line.begins_with("EXPORT JSON"): print(line)
 scroll.scroll_vertical = int(target.position.y) - 55
 for i in range(5): await process_frame
 await RenderingServer.frame_post_draw
 var tag := OS.get_cmdline_user_args()[0]
 assert(root.get_texture().get_image().save_png("/downloads/c2048-export-%s.png" % tag) == OK)
 quit()
