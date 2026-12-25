extends SceneTree
# C2042: the low-volume setting reached one-shot cues but not the looping speed
# and ramp cues, which set their own volume_db every frame.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var args: PackedStringArray = OS.get_cmdline_user_args()
 var tag: String = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound = true
 g.options.volume = "full"
 if g.has_method("apply_cue_volume"): g.apply_cue_volume()
 g.sound("coin", 1.0, -18.0)
 for i in range(3): await process_frame
 var full := -999.0
 var bus_full := "n/a"
 if g.audio_players.size() > 0:
  var p = g.audio_players[g.audio_players.size() - 1]
  full = float(p.volume_db)
  bus_full = "%s@%.1f" % [str(p.bus), AudioServer.get_bus_volume_db(AudioServer.get_bus_index(str(p.bus)))]
 print(tag, ": cue player %.1f dB on bus %s" % [full, bus_full])
 g.options.volume = "low"
 if g.has_method("apply_cue_volume"): g.apply_cue_volume()
 g.sound("coin", 1.0, -18.0)
 for i in range(3): await process_frame
 var low := -999.0
 var bus_low := "n/a"
 if g.audio_players.size() > 0:
  var p = g.audio_players[g.audio_players.size() - 1]
  low = float(p.volume_db)
  bus_low = "%s@%.1f" % [str(p.bus), AudioServer.get_bus_volume_db(AudioServer.get_bus_index(str(p.bus)))]
 print(tag, ": cue player %.1f dB on bus %s" % [low, bus_low])
 # A sustained cue keeps its own per-frame level; only the bus carries the offset.
 if g.has_method("apply_cue_volume"):
  var note = g.audio_players[g.audio_players.size() - 1]
  note.volume_db = -17.0
  print(tag, ": sustained cue at -17.0 dB on bus %s -> %.1f dB effective" % [str(note.bus), AudioServer.get_bus_volume_db(AudioServer.get_bus_index(str(note.bus))) + float(note.volume_db)])
 quit()
