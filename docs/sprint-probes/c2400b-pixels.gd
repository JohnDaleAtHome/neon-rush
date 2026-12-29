extends SceneTree
# C2400b: the same frozen pixel check on a non-Meadow level (Guanghan Palace), taken with the run FROZEN so the only
# thing that can change between the two frames is the field itself. The run is
# not frame-deterministic when it is live (banner typing, spawn clock, animation
# phase all ride real time), so a live fresh-vs-fresh control differs by ~890k
# bytes and proves nothing. Frozen: reset the live field to its built positions
# (what a repeat run does), capture, then tear the field down and build it again
# (what every start did before this change), capture, compare.
func _init(): call_deferred("run")
var g
func grab(name: String) -> Image:
 await RenderingServer.frame_post_draw
 var img: Image = root.get_texture().get_image()
 img.save_png("/tmp/shots15/" + name + ".png")
 return img
func diff(a: Image, b: Image) -> int:
 if a.get_size() != b.get_size(): return -1
 var da := a.get_data()
 var db := b.get_data()
 var n := 0
 for i in range(mini(da.size(), db.size())):
  if da[i] != db[i]: n += 1
 return n
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = true  # still foliage: no TIME sway, so the frames are comparable
 root.size = Vector2i(390, 844)
 for i in range(6): await process_frame
 g.mode = "story"; g.level = 5; g.pieces = g.PIECES.duplicate()
 g.start_level(); g.stop_audio()
 for f in range(150):
  g._process(1.0/60.0)
  await process_frame
 # freeze: nothing advances while the two frames are taken
 paused = true
 await process_frame
 # the only pixels that moved between the two captures were the rabbit's own
 # animation frames (36 pixels inside x 133-246, y 336-510), so hide the runner
 # and compare the field on its own
 g.player.visible = false
 await process_frame
 g.meadow_visual.reset_props(g.batched_props, 5)
 g.restore_props_built()
 var a := await grab("z53-reused-frozen")
 var a2 := await grab("z53-reused-frozen-b")
 g.props_built_index = -1
 g.build_level_props(5)
 g.capture_props_built()
 var b := await grab("z53-rebuilt-frozen")
 paused = false
 print("noise floor (two frames, nothing changed): differing_bytes=", diff(a, a2))
 print("reused vs rebuilt (frozen): differing_bytes=", diff(a, b))
 print("done")
 quit()
