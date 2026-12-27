extends SceneTree
# C2287 probe: the Starlight round rings one bell in each of its last three
# seconds, and none before that.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=true; g.options.motion=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.slice(0,6)
 g.start_level(); g.stop_audio(); g.spawn_time=9999.0
 g.begin_finale()
 var ticks := []
 var last_left := 99
 for i in range(60*12):
  var before: int = g.audio_players.size()
  g._process(1.0/60.0)
  var left: int = g.starlight_seconds_left()
  if g.audio_players.size() > before and left != last_left:
   var clip: String = str(g.audio_players.back().stream.resource_path).get_file()
   if clip == "bell.wav": ticks.append("%ds" % left)
   last_left = left
  if not g.finale: break
 print("TICKS %s finale=%s" % [str(ticks), str(g.finale)])
 quit(0)
