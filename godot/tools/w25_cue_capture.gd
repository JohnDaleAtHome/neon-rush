extends SceneTree
# W25: DODGE cue vs banner overlap capture at 390x844. Run:
# xvfb-run Godot --rendering-driver opengl3 --resolution 390x844 -s tools/w25_cue_capture.gd -- <out.png>
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"; g.level = 1; g.pieces = g.PIECES.slice(0,1)
 g.options.sound = false
 g.start_level(); g.stop_audio()
 var dt = 1.0 / 60.0
 var snapped=false
 for i in range(1200):
  g._process(dt)
  for e in g.entities:
   if is_instance_valid(e) and e.get_meta("kind","x")=="tall" and e.position.z < -13.0 and g.elapsed < 7.0:
    await process_frame
    root.get_viewport().get_texture().get_image().save_png(args[0])
    var cue=e.get_meta("action_cue")
    var base=g.camera.unproject_position(cue.global_position)
    print("W25-CUE-OK step=",i," z=",e.position.z," cue_screen=",base," msg_rect=",g.message.get_global_rect()," msg_visible=",g.message.visible," text=",g.message.text.left(30))
    snapped=true
    break
  if snapped: break
 if not snapped: print("W25-CUE-NO-SHOT")
 quit(0)
