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
 # C2379: two visible action words must never print on top of each other.
 # The queue rule above only covers 5.2 m in one lane, and the far-word mute
 # only covers words past 25 m, so a near word and a word queued behind it in
 # the same lane used to overprint once they were far enough apart to escape
 # the queue rule and close enough to escape the mute. The farther word now
 # gives way to the nearer one wherever they land on the same pixels.
 for hz in g.entities:
  if is_instance_valid(hz): hz.queue_free()
 g.entities.clear()
 await process_frame
 var near_obstacle = g.box(Vector3(1.4,0.4,1.2), Vector3(g.LANES[1], 0.4, -24.0), g.hazard_color("beam"))
 near_obstacle.set_meta("kind", "beam")
 near_obstacle.set_meta("lane", 1)
 g.add_cue(near_obstacle, "beam")
 g.entities.append(near_obstacle)
 var near_word := near_obstacle.get_meta("action_cue") as Label3D
 var far_obstacle = g.box(Vector3(1.4,0.8,1.2), Vector3(g.LANES[1], 0.4, -26.0), g.hazard_color("tall"))
 far_obstacle.set_meta("kind", "tall")
 far_obstacle.set_meta("lane", 1)
 g.add_cue(far_obstacle, "tall")
 g.entities.append(far_obstacle)
 var far_word := far_obstacle.get_meta("action_cue") as Label3D
 # 26 m behind: the two words land on each other, so only the near one shows.
 near_word.show(); far_word.show()
 g.refresh_hazard_cues()
 assert(near_word.visible, "The nearer word keeps the space")
 assert(not far_word.visible, "A word queued 26 m back may not print on the near word")
 # Far enough back to clear the near word: the word returns.
 far_obstacle.position.z = -38.0
 near_word.show(); far_word.show()
 g.refresh_hazard_cues()
 assert(near_word.visible and far_word.visible, "A word clear of the near word keeps its place")
 # Out of the queue rule's reach but still on the near word's pixels: hidden.
 far_obstacle.position.z = -30.0
 near_word.show(); far_word.show()
 g.refresh_hazard_cues()
 assert(near_word.visible and not far_word.visible, "The screen rule covers what the queue rule misses")
 far_obstacle.queue_free()
 near_obstacle.queue_free()
 await process_frame
 print("PASS actionable upright JUMP/SLIDE/DODGE cues, including rotated low hazards, sea waves and screen-space de-overlap")
 quit()
