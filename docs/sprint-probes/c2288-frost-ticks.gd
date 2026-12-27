extends SceneTree
# C2288 probe: the frost crossing rings one bell in each of its last three
# seconds and none before, then the Guardian wakes as usual.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=true; g.options.motion=false
 g.mode="mission"; g.start_level()
 g.mission_phase = 0
 g.mission_cores = 6
 var ticks := []
 var last_left := 99
 for i in range(60*22):
  var before: int = g.audio_players.size()
  g._process(1.0/60.0)
  if g.mission_phase != 1: continue
  var left: int = g.mission_wake_seconds()
  if g.audio_players.size() > before and left != last_left:
   var clip: String = str(g.audio_players.back().stream.resource_path).get_file()
   if clip == "bell.wav": ticks.append("%ds" % left)
   last_left = left
 print("TICKS %s phase=%d" % [str(ticks), g.mission_phase])
 quit(0)
