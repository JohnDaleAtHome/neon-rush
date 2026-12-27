extends SceneTree
# C2310: does a serpent already on the track follow a reduced-motion change made mid-run?
# usage: -s docs/sprint-probes/c2310-serpent-live-toggle.gd
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound = false
 g.options.motion = false
 g.mode = "story"; g.level = 1; g.start_level()
 var serpent = null
 for i in range(60 * 12):
  g.hearts = 99
  g._process(1.0/60.0)
  serpent = _find_serpent(g)
  if serpent != null: break
 if serpent == null:
  print("NO SERPENT SPAWNED"); quit(0); return
 g.speed = 0.0
 print("spawned speed=%.2f" % _speed(serpent))
 print("MOTION OFF travel=%.3f" % await _travel(g, serpent, 45))
 g.options.motion = true
 g.apply_options()
 print("toggled ON speed=%.2f" % _speed(serpent))
 print("MOTION ON travel=%.3f" % await _travel(g, serpent, 45))
 g.options.motion = false
 g.apply_options()
 print("toggled OFF speed=%.2f" % _speed(serpent))
 print("MOTION OFF AGAIN travel=%.3f" % await _travel(g, serpent, 45))
 quit(0)
func _find_serpent(g):
 for e in g.entities:
  if is_instance_valid(e) and _anim_of(e) != null: return e
 return null
func _anim_of(e):
 var a = e.get_meta("serpent_anim", null)
 if a is AnimationPlayer: return a
 for c in e.find_children("*", "AnimationPlayer", true, false):
  return c
 return null
func _speed(h) -> float:
 var a = _anim_of(h)
 return a.speed_scale if a is AnimationPlayer else -1.0
func _travel(g, h, frames: int) -> float:
 var a = _anim_of(h)
 if not (a is AnimationPlayer): return -1.0
 # The idle clip is short and plays once, so rewind it for each window; the
 # measurement is whether the clip can advance under the current setting.
 a.seek(0.0, true)
 if not a.is_playing(): a.play()
 var start: float = a.current_animation_position
 for i in range(frames):
  g.hearts = 99
  g.speed = 0.0
  g._process(1.0/60.0)
  await process_frame
 if not is_instance_valid(a):
  print("  (anim freed during window)"); return -1.0
 print("  pos %.3f -> %.3f" % [start, a.current_animation_position])
 return absf(a.current_animation_position - start)
