extends SceneTree
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false
 g.stats["normal"] = {"best": 4200, "distance": 640, "treats": 24, "runs": 12, "seconds": 950}
 g.history = [
  {"mode":"normal","score":4200,"distance":640,"treats":24,"seconds":95,"completed_at":"2026-12-25T22:10:00","outcome":"Classic run"},
  {"mode":"daily","score":1284,"distance":300,"treats":11,"seconds":68,"completed_at":"2026-12-25T20:02:00","outcome":"Daily ritual cleared"},
  {"mode":"story","score":980,"distance":410,"treats":18,"seconds":120,"completed_at":"2026-12-24T19:40:00","outcome":"Level 2 cleared","level":3},
 ]
 g.open_stats()
 for i in range(6): await process_frame
 var texts := []
 for n in g.find_children("*", "Label", true, false):
  if n.is_visible_in_tree(): texts.append(n.text.replace("\n"," | "))
 for n in g.find_children("*", "Button", true, false):
  if n.is_visible_in_tree(): texts.append("BTN " + n.text)
 print("stats popup: ", texts.slice(0, 12))
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2021-stats-popup-%s.png" % tag) == OK)
 quit()
