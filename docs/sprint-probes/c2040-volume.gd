extends SceneTree
# C2040: sound was only on or off, so music and every run cue played at one level.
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
 g.options.light = false
 g.options.motion = false
 g.options.stars = false
 g.options.volume = "full"
 g.open_settings()
 for i in range(6): await process_frame
 var vol_btn: CheckButton = null
 for n in g.find_children("*", "BaseButton", true, false):
  if str(n.name) == "SettingsVolume": vol_btn = n
 print(tag, ": volume row: ", "missing" if vol_btn == null else str(vol_btn.text))
 g.sound("coin", 1.0, -18.0)
 for i in range(3): await process_frame
 var cue_start := -999.0
 if g.audio_players.size() > 0: cue_start = float(g.audio_players[g.audio_players.size() - 1].volume_db)
 print(tag, ": cue at start: %.1f dB" % cue_start)
 if vol_btn != null:
  vol_btn.button_pressed = true
  for i in range(4): await process_frame
  print(tag, ": setting: ", str(vol_btn.text), " on=", str(vol_btn.button_pressed), " mode=", str(g.options.volume))
  g.sound("coin", 1.0, -18.0)
  for i in range(3): await process_frame
  var cue_after := -999.0
  if g.audio_players.size() > 0: cue_after = float(g.audio_players[g.audio_players.size() - 1].volume_db)
  print(tag, ": cue after press: %.1f dB" % cue_after)
  if is_instance_valid(g.music_player): print(tag, ": music now: %.1f dB" % float(g.music_player.volume_db))
 var note := ""
 for n in g.find_children("*", "Label", true, false):
  if str(n.text).begins_with("Sound starts off"): note = str(n.text).replace("\n", " | ")
 print(tag, ": note: ", note)
 var scroll: ScrollContainer = null
 for n in g.find_children("*", "ScrollContainer", true, false):
  if n.is_visible_in_tree(): scroll = n; break
 if scroll != null: scroll.scroll_vertical = 0
 for i in range(3): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2040-volume-%s.png" % tag) == OK)
 quit()
