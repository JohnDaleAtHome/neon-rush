extends SceneTree
func _init():call_deferred("run")
func _find_ap(n:Node)->AnimationPlayer:
 if n is AnimationPlayer:return n
 for c in n.get_children():
  var r=_find_ap(c)
  if r:return r
 return null
func run():
 var args=OS.get_cmdline_user_args()
 var w=Node3D.new();root.add_child(w)
 var bunny=MochiVisual.create();bunny.scale=Vector3.ONE*0.55;bunny.rotation.y=deg_to_rad(float(args[1]))
 w.add_child(bunny)
 var carrot=bunny.find_child("Carrot",true,false)
 if carrot:carrot.hide()
 var cam=Camera3D.new();w.add_child(cam)
 if args.size()>2 and args[2]=="eye":
  cam.position=Vector3(0.10,1.16,0.92);cam.fov=14;cam.look_at(Vector3(0.03,1.12,0.20))
 else:
  cam.position=Vector3(0,0.95,3.1);cam.fov=30;cam.look_at(Vector3(0,0.72,0))
 var sun=DirectionalLight3D.new();sun.rotation_degrees=Vector3(-38,28,0);sun.light_energy=1.4;w.add_child(sun)
 var env=WorldEnvironment.new();var e=Environment.new()
 e.background_mode=Environment.BG_COLOR;e.background_color=Color("10131f")
 e.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR;e.ambient_light_color=Color("3a4258");e.ambient_light_energy=1.0
 env.environment=e;w.add_child(env)
 var ap=_find_ap(bunny)
 for i in range(50):await process_frame
 if ap:ap.play("CharacterArmature|Idle");ap.advance(0.6)
 for i in range(12):await process_frame
 get_root().get_texture().get_image().save_png(args[0])
 quit()
