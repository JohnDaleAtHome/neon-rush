extends SceneTree
# C2216 whirlpool art probe: <png> <camdist> <camheight>
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var root3=Node3D.new(); root.add_child(root3)
 var cam=Camera3D.new(); root3.add_child(cam)
 var d=float(args[1]); var h=float(args[2])
 cam.position=Vector3(0.6,h,d); cam.look_at(Vector3(0,0.15,0))
 var sun=DirectionalLight3D.new(); sun.rotation_degrees=Vector3(-55,25,0); sun.light_energy=1.1; root3.add_child(sun)
 var env=WorldEnvironment.new(); var e=Environment.new(); e.ambient_light_source=Environment.AMBIENT_SOURCE_COLOR; e.ambient_light_color=Color("3d4d5a"); e.ambient_light_energy=0.7; env.environment=e; root3.add_child(env)
 var ground=MeshInstance3D.new(); var pm=PlaneMesh.new(); pm.size=Vector2(24,24); ground.mesh=pm
 var gm=StandardMaterial3D.new(); gm.albedo_color=Color("5d6c78"); ground.material_override=gm
 root3.add_child(ground)
 var hazard=MeshInstance3D.new()
 var bm=BoxMesh.new(); bm.size=Vector3(1.4,0.8,1.2); hazard.mesh=bm
 hazard.position=Vector3(0,0.4,0)
 root3.add_child(hazard)
 var wp=load("res://scripts/visuals/sea_whirlpool.gd")
 wp.build(hazard)
 for i in range(4): await process_frame
 root.get_viewport().get_texture().get_image().save_png(args[0])
 var ring=hazard.get_node("Ring0")
 print("ART ring0_script=%s water_albedo=%s foam_albedo=%s" % [str(ring.get_script()!=null), str(ring.get_node("Water0").material_override.albedo_color), str(ring.get_node("Foam0").material_override.albedo_color)])
 quit(0)
