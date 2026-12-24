extends SceneTree
var seen := {}
func collect(g):
 for p in g.audio_players:
  if p.has_meta("shadow_warning"): seen[p.get_instance_id()] = true
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = true
 g.options.motion = true
 g.options.light = false
 g.mode = "chase"
 g.start_level()
 g.spawn_time = 999.0
 g.shadow_gap = 6.4
 g._process(0.02); collect(g)
 print("OUTSIDE_CUES=", seen.size())
 g.shadow_gap = 5.9
 g._process(0.02); collect(g)
 print("ENTRY_CUES=", seen.size())
 for i in range(30):
  g._process(0.05); collect(g)
 print("INSIDE_CUES=", seen.size())
 g.shadow_gap = 7.0
 g._process(0.02); collect(g)
 g.shadow_gap = 5.8
 for i in range(100):
  g._process(0.05); collect(g)
  if seen.size() >= 2: break
 print("REENTRY_CUES=", seen.size())
 var before := seen.size()
 g.mode = "story"; g.level = 4; g.start_level(); g.spawn_time = 999.0
 g.shadow_gap = 5.5
 g._process(0.02); collect(g)
 print("COMET_CUES=", seen.size() > before)
 g.options.sound = false
 var before2 := seen.size()
 g.mode = "chase"; g.start_level(); g.spawn_time = 999.0
 g.shadow_gap = 5.0
 g._process(0.02); collect(g)
 print("MUTED_CUES=", seen.size() - before2)
 quit()
