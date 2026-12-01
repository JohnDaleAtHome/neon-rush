extends SceneTree
# W25: Wu Gang figure capture. usage: -s tools/w25_wugang_capture.gd -- <out.png> [roty]
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var w=Node3D.new();root.add_child(w)
 var fig=load("res://scripts/visuals/wu_gang_figure.gd").build(w)
 fig.rotation_degrees.y=float(args[1]) if args.size()>1 else 12.0
 var cam=Camera3D.new();w.add_child(cam)
 cam.position=Vector3(0,1.15,2.6);cam.fov=30;cam.look_at(Vector3(0,0.95,0))
 var sun=DirectionalLight3D.new();sun.rotation_degrees=Vector3(-40,-25,0);sun.light_energy=1.5;w.add_child(sun)
 var env=WorldEnvironment.new();var e=Environment.new()
 e.background_mode=Environment.BG_COLOR;e.background_color=Color("10131f")
 e.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR;e.ambient_light_color=Color("3a4258");e.ambient_light_energy=1.0
 env.environment=e;w.add_child(env)
 for i in range(30):await process_frame
 get_root().get_texture().get_image().save_png(args[0])
 quit()
