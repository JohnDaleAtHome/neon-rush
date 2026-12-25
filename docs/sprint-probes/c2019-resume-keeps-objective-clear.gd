extends SceneTree
# C2019: the pause layout parks the objective line at its base y (200 at
# 390x844). Resuming restored the opening banner text but never reflowed the
# live readouts, so the objective line drew through the banner's last hint line
# (20px of overlap). Resume now lifts the line under the banner.
# Usage: -- before | after
func _init(): call_deferred("run")
func run():
 var tag: String = OS.get_cmdline_user_args()[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.set_process(false)
 g.options.sound=false; g.options.light=false; g.options.motion=false; g.options.stars=false
 g.mode="normal"
 g.start_level()
 g.spawn_time=9999.0
 for i in range(30): g._process(1.0/60.0)
 g.score=1234.0; g.distance=268.0; g.collected=9
 g.update_hud()
 await process_frame
 var banner_bottom: float = g.message.position.y + g.banner_text_height()
 print(tag, ": before pause objective top ", "%.1f" % g.progress_label.position.y, " banner text bottom ", "%.1f" % banner_bottom)
 g.toggle_pause()
 for i in range(3): await process_frame
 g.toggle_pause()
 for i in range(6): await process_frame
 print(tag, ": after resume objective top ", "%.1f" % g.progress_label.position.y, " banner text bottom ", "%.1f" % banner_bottom, " overlap ", "%.1f" % (banner_bottom - g.progress_label.position.y))
 print(tag, ": marker before draw")
 for i in range(6): await process_frame
 var img: Image = root.get_texture().get_image() if root.get_texture() != null else null
 print(tag, ": marker after draw ", img != null and img.get_width() > 0)
 if img != null:
  assert(img.save_png("/downloads/c2019-resume-objective-%s.png" % tag) == OK)
 quit()
