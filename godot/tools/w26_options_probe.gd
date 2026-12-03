extends SceneTree
# Step 27 probe: options persistence across relaunch + corrupt-file safety.
# Usage: godot --path . -s w26_options_probe.gd -- <phase>
# phase A: set non-default options, save_options(), print user:// path, quit
# phase B/C/D: fresh instance, print loaded options (load happens in _ready)
func _init(): call_deferred("run")
func run():
 var phase = "B"
 var args = OS.get_cmdline_user_args()
 if args.size() > 0: phase = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 print("USERFILE=", ProjectSettings.globalize_path("user://options.json"))
 if phase == "A":
  g.options.banners = false
  g.options.motion = true
  g.options.hand = "left"
  g.options.color = "mint"
  g.options.swipe = 65
  g.options.last_mode = "easy"
  g.options.motion_system = false
  g.options.shape = "diamond"
  g.save_options()
  print("SAVED ok")
 else:
  print("LOADED banners=", g.options.banners, " motion=", g.options.motion,
   " hand=", g.options.hand, " color=", g.options.color, " swipe=", g.options.swipe,
   " last_mode=", g.options.last_mode, " motion_system=", g.options.motion_system,
   " shape=", g.options.shape, " sound=", g.options.sound, " mode=", g.mode)
 quit(0)
