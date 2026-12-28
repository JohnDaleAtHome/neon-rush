extends SceneTree
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 for level in [0,3]:
  g.mode = "story"
  g.level = level
  for kind in ["low","tall","beam"]:
   var hazard = g.box(Vector3(1.4,0.8,1.2),Vector3(0,0.4,-6),Color.WHITE)
   g.decorate_hazard(hazard,kind)
   g.add_cue(hazard,kind)
   var cue = hazard.get_child(hazard.get_child_count()-1)
   assert(cue is Label3D)
   assert(cue.text == {"low":"JUMP","tall":"DODGE","beam":"SLIDE"}[kind])
   assert(cue.modulate == {"low":Color("e4a35b"),"tall":Color("b84569"),"beam":Color("9eccec")}[kind])
   assert(absf(cue.global_rotation.z) < 0.001)
   assert(absf(cue.global_position.z - (-5.34)) < 0.001)
   assert(absf(cue.global_position.x) < 0.001)
   # Tall cues sit above the hazard body so the action word stays clear
   # of tall authored art (review 2026-11-30: serpent occluded the word).
   # C2369: an arch's word sat at the bar's own height in the bar's own colour,
   # so it painted onto the crossbar it named. It rides above the bar now, the
   # same rule as the low block and the tall block.
   assert(cue.global_position.y > hazard.global_position.y)
 g.mode = "normal"
 g.start_level()
 g.banner_time = 0.0
 g.message.text = ""
 g.status_label.text = ""
 g.progress_label.text = ""
 var hazard = g.box(Vector3(1.4,0.8,1.2), Vector3(g.LANES[2],0.4,-1.4), g.hazard_color("low"))
 hazard.set_meta("kind", "low")
 g.add_cue(hazard, "low")
 g.entities.append(hazard)
 var cue := hazard.get_meta("action_cue") as Label3D
 g.refresh_hazard_cues()
 assert(cue.visible and hazard.visible)
 var before := g.camera.unproject_position(cue.global_position) as Vector2
 var elapsed: float = g.elapsed
 g.toggle_pause()
 assert(not cue.visible and hazard.visible)
 g.refresh_hazard_cues()
 assert(not cue.visible)
 g.toggle_pause()
 assert(cue.visible and cue.text == "JUMP" and g.camera.unproject_position(cue.global_position) == before and g.elapsed == elapsed)
 for kind in ["low", "beam"]:
  var obstacle = g.box(Vector3(1.4,0.4,1.2), Vector3(g.LANES[2], 0.4 if kind == "low" else 1.65, 1.09), g.hazard_color(kind))
  obstacle.set_meta("kind", kind)
  g.add_cue(obstacle, kind)
  g.entities.append(obstacle)
  var word := obstacle.get_meta("action_cue") as Label3D
  g.refresh_hazard_cues()
  assert(word.visible)
  obstacle.position.z = 1.1
  g.refresh_hazard_cues()
  assert(not word.visible and obstacle.visible)
 print("PASS actionable upright JUMP/SLIDE/DODGE cues, including rotated low hazards and sea waves")
 quit()
