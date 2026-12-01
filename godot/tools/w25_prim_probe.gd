extends SceneTree
# W25 probe: color-code candidate Bunny surfaces to identify ear-base spikes.
func _init(): call_deferred("run")
func _find_mi(n:Node)->MeshInstance3D:
 if n is MeshInstance3D and n.name=="Bunny": return n
 for c in n.get_children():
  var r=_find_mi(c)
  if r:return r
 return null
func run():
 var args=OS.get_cmdline_user_args()
 var w=Node3D.new();root.add_child(w)
 var bunny=MochiVisual.create();bunny.scale=Vector3.ONE*0.55
 w.add_child(bunny)
 var carrot=bunny.find_child("Carrot",true,false)
 if carrot:carrot.hide()
 var mi=_find_mi(bunny)
 var colors=[Color(0,0,0,0),Color("00ff00"),Color("0055ff"),Color("ffff00")]
 var surfaces=[16,17,1,7]
 for i in range(surfaces.size()):
  var m=StandardMaterial3D.new();m.albedo_color=colors[i];m.emission_enabled=true;m.emission=colors[i]
  if colors[i].a<0.5:
   m.transparency=BaseMaterial3D.TRANSPARENCY_ALPHA;m.albedo_color=Color(0,0,0,0);m.emission_enabled=false
  mi.set_surface_override_material(surfaces[i],m)
 var cam=Camera3D.new();w.add_child(cam)
 if args.size()>1 and args[1]=="side":
  cam.position=Vector3(1.3,1.35,1.1);cam.fov=32;cam.look_at(Vector3(0,1.25,0))
  bunny.rotation.y=deg_to_rad(40)
 else:
  cam.position=Vector3(0,1.55,1.6);cam.fov=30;cam.look_at(Vector3(0,1.35,0))
 var sun=DirectionalLight3D.new();sun.rotation_degrees=Vector3(-40,-25,0);sun.light_energy=1.4;w.add_child(sun)
 var env=WorldEnvironment.new();var e=Environment.new()
 e.background_mode=Environment.BG_COLOR;e.background_color=Color("10131f")
 e.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR;e.ambient_light_color=Color("3a4258");e.ambient_light_energy=1.0
 env.environment=e;w.add_child(env)
 for i in range(40):await process_frame
 get_root().get_texture().get_image().save_png(args[0])
 quit()
