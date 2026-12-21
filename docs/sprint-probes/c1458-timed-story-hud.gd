extends SceneTree
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var chapter = int(args[0])
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = "story";g.level = chapter;g.pieces = g.PIECES.slice(0,chapter)
 g.options.light = true;g.options.sound = false
 g.start_level();g.spawn_time = 999.0
 for i in range(48): g._process(1.0/60.0)
 g.banner_time = 0.0;g.story_line_time = 0.0;g.pickup_feedback_time = 0.0
 var duration := float(24 + chapter)
 var labels: Array[String] = []
 for pair in [[5.01,"path"], [5.0,"last-five"], [0.01,"last-one"]]:
  g.elapsed = duration - pair[0]
  g.update_hud()
  var label: String = g.progress_label.text
  assert(label.begins_with("PATH TO " if pair[1]=="path" else ("SURVIVE 5s" if pair[1]=="last-five" else "SURVIVE 1s")))
  labels.append(label)
  if pair[1]!="last-one":
   for i in range(3): await process_frame
   assert(root.get_viewport().get_texture().get_image().save_png("/downloads/c1458-story-%s-%s.png" % [args[1],pair[1]]) == OK)
 print("TIMED chapter=",chapter," labels=",labels)
 quit()
