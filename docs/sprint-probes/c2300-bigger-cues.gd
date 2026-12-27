extends SceneTree
# C2300 probe: the on-screen height of a real hazard cue with the new opt-in
# size step off and on, at the distances a player actually reads it.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.set_process(false)
 g.mode="story"; g.level=1
 var h=g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,-12),Color.WHITE)
 g.decorate_hazard(h,"low"); g.add_cue(h,"low"); g.entities.append(h)
 var c=h.get_meta("action_cue")
 for big in [false, true]:
  g.options["bigcues"] = big
  var row := "BIGCUES %s" % str(big)
  for z in [34.0, 15.0, 6.0]:
   h.position.z = -z
   g.refresh_hazard_cues()
   var base=g.camera.unproject_position(c.global_position)
   var top=g.camera.unproject_position(c.global_position+Vector3.UP*c.font_size*c.pixel_size)
   row += "  Z%.0f=%.1fpx(scale %.2f)" % [z, base.distance_to(top) * c.scale.x, c.scale.x]
  print(row)
 quit(0)
