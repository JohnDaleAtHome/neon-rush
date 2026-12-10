extends SceneTree
# Hurt-flash capture: stage a hazard in the player's lane, run until the hit,
# screenshot 3 frames later while the flash is near peak. usage:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w26_hurtflash_shot.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var out = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "chase"
 g.level = 0
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.options.light = false
 g.options.motion = false
 g.apply_options()
 g.spawn_time = 9999
 g.lane = 1
 var hz = g.box(Vector3(0.8, 0.8, 0.8), Vector3(g.LANES[1], 0.4, -1.5), Color("e4a35b"))
 hz.set_meta("kind", "low")
 g.entities.append(hz)
 var dt = 1.0 / 60.0
 var hit_frame = -1
 for i in range(120):
  g._process(dt)
  if hit_frame < 0 and ("hurt_flash_t" in g) and g.hurt_flash_t > 0.0: hit_frame = i
  if hit_frame >= 0 and i >= hit_frame + 2: break
 await process_frame
 print("SHOT flash_t=", g.hurt_flash_t if "hurt_flash_t" in g else -1, " hearts=", g.hearts)
 var img = root.get_viewport().get_texture().get_image()
 img.save_png(out)
 print("SHOT-OK -> ", out)
 quit(0)
