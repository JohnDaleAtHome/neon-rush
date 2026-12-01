extends SceneTree
# W25: parameterized Mochi head capture.
# usage: -s tools/w25_head_capture.gd -- <out.png> <campos x,y,z> <lookat x,y,z> <fov> [roty]
func _init(): call_deferred("run")
func _find_ap(n:Node)->AnimationPlayer:
 if n is AnimationPlayer:return n
 for c in n.get_children():
  var r=_find_ap(c)
  if r:return r
 return null
func v3(s:String)->Vector3:
 var p=s.split(",")
 return Vector3(float(p[0]),float(p[1]),float(p[2]))
func run():
 var args=OS.get_cmdline_user_args()
 var w=Node3D.new();root.add_child(w)
 var bunny=MochiVisual.create();bunny.scale=Vector3.ONE*0.55
 if args.size()>5:bunny.rotation.y=deg_to_rad(float(args[5]))
 w.add_child(bunny)
 var carrot=bunny.find_child("Carrot",true,false)
 if carrot:carrot.hide()
 var cam=Camera3D.new();w.add_child(cam)
 cam.position=v3(args[1]);cam.fov=float(args[3]);cam.look_at(v3(args[2]))
 var sun=DirectionalLight3D.new();sun.rotation_degrees=Vector3(-40,-25,0);sun.light_energy=1.4;w.add_child(sun)
 var env=WorldEnvironment.new();var e=Environment.new()
 e.background_mode=Environment.BG_COLOR;e.background_color=Color("10131f")
 e.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR;e.ambient_light_color=Color("3a4258");e.ambient_light_energy=1.0
 env.environment=e;w.add_child(env)
 var ap=_find_ap(bunny)
 for i in range(40):await process_frame
 if ap:ap.play("CharacterArmature|Idle");ap.advance(0.6)
 for i in range(10):await process_frame
 get_root().get_texture().get_image().save_png(args[0])
 quit()
