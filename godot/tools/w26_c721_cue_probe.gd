extends SceneTree
# W26 cycle 721: hazard action cues are act-now instructions - once the run
# ends, no JUMP / SLIDE / DODGE word should stay visible over the results
# menu. Runs a seeded run to its death and counts visible cues.
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "normal"
 g.pieces = []
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.start_level()
 g.stop_audio()
 var frames = 0
 while g.running and frames < 3000:
  g._process(1.0/60.0)
  frames += 1
 for t in range(30): g._process(1.0/60.0)
 var total = 0
 var visible = 0
 for hazard in g.entities:
  if is_instance_valid(hazard) and hazard.has_meta("action_cue"):
   total += 1
   if hazard.get_meta("action_cue").visible: visible += 1
 print("CUE-PROBE: running=", g.running, " cues=", total, " visible=", visible)
 quit(0 if not g.running and visible == 0 else 1)
