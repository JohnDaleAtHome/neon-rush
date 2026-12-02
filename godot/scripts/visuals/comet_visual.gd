extends Node3D
## Jagged comet shoulders and distant fractures, decorative only.
var game
var landscape:=Node3D.new()
var active:=false
var light_landscape:=Node3D.new()
func bind(main_node)->void:
 game=main_node;add_child(landscape)
 var mat=ShaderMaterial.new();mat.shader=load("res://scripts/visuals/comet_stone.gdshader")
 # Separated fractured plates, with real gaps between each silhouette.
 for side in [-1.0,1.0]:
  for i in range(7):
   var z=28.0-i*39.0+(7.0*sin(i*2.1) if side<0 else -14.0);var width=17.0+float((i*3)%5)*6.0
   var mesh=MeshInstance3D.new();mesh.mesh=_plate(side,z,width,i);mesh.material_override=mat;landscape.add_child(mesh)
   if i==0:mesh.scale=Vector3(1.0,0.55,0.62);mesh.position.y=-1.2 # shrink and sink the foreground slabs so the route edge stays visible; never scale x toward the lane
 # Tilted irregular shards form a broken skyline, never above the playable lane.
 for spec in [[-26.0,-53.0,4.5,3.0], [35.0,-83.0,6.0,5.0],[-64.0,-139.0,9.0,7.0],[102.0,-193.0,13.0,9.0]]:
  var shard=load("res://assets/visuals/nature_cc0/Rock_Medium_"+str(1+landscape.get_child_count()%3)+".gltf").instantiate();landscape.add_child(shard);shard.scale=Vector3(spec[2],spec[3],spec[2]*0.6);shard.position=Vector3(spec[0],-spec[3]*0.6,spec[1]);shard.rotation=Vector3(0.13,spec[0]*0.17,signf(spec[0])*0.25);_rock_material(shard)
 # Detached chunks beyond the plates, well outside the hazard sight line.
 for i in range(8):
  var side=-1.0 if i%2==0 else 1.0
  var chip=load("res://assets/visuals/nature_cc0/Rock_Medium_"+str(1+i%3)+".gltf").instantiate();landscape.add_child(chip)
  chip.scale=Vector3(0.65+float(i%3)*0.4,0.8+float(i%2)*0.6,0.8+float(i%3)*0.2)
  chip.position=Vector3(side*(11.0+float(i%4)*4.0),-1.5+float(i%3)*1.2,-20.0-i*13.0);chip.rotation=Vector3(i*0.6,i*1.7,i*0.3);_rock_material(chip)
 var st=SurfaceTool.new();st.begin(Mesh.PRIMITIVE_TRIANGLES)
 for spec in [[-14.0,-48.0,4.0,5.0], [20.0,-82.0,5.2,7.0],[-24.0,-123.0,7.0,10.0],[31.0,-162.0,9.0,13.0],[-42.0,-199.0,11.0,17.0],[55.0,-239.0,13.0,20.0]]:
  var pos=Vector3(spec[0],-1.1,spec[1])
  _fracture(st,pos,spec[2],spec[3])
  _fracture(st,pos+Vector3(signf(spec[0])*spec[2]*0.8,0,spec[2]*0.9),spec[2]*0.7,spec[3]*0.62)
  _fracture(st,pos+Vector3(-signf(spec[0])*spec[2]*0.55,0,-spec[2]*1.1),spec[2]*0.55,spec[3]*0.8)
 var cliffs=MeshInstance3D.new();cliffs.name="CometFractures";cliffs.mesh=st.commit();var cliff_mat=ShaderMaterial.new();cliff_mat.shader=mat.shader;cliff_mat.set_shader_parameter("cliff_surface",true);cliffs.material_override=cliff_mat;landscape.add_child(cliffs)
 _moon_ruins()
 _stardust_crystals()
 landscape.visible=false
 light_landscape.name="CometLight";add_child(light_landscape)
 for i in range(14):light_landscape.add_child(landscape.get_child(i).duplicate())
 light_landscape.visible=false
func apply(index:int)->void:
 active=index==4 and not game.options.get("light",false);landscape.visible=active
 light_landscape.visible=index==4 and game.options.get("light",false)
 if index!=4:return
 game.env_world.environment.fog_light_color=Color("211529")
 game.env_world.environment.fog_depth_end=180.0
 for side in game.side_planes:side.visible=false
 for edge in game.track_edges:edge.visible=false
 var mat=ShaderMaterial.new();mat.shader=load("res://scripts/visuals/comet_stone.gdshader");mat.set_shader_parameter("path_surface",true);game.ground.material_override=mat
 for prop in game.scene_props:prop.visible=false
 game.layout_moons(game.get_viewport().get_visible_rect().size)
func _shade(albedo:Color,glow:Color,energy:float)->StandardMaterial3D:
 var m=StandardMaterial3D.new();m.albedo_color=albedo;m.roughness=0.9
 if energy>0.0:m.emission_enabled=true;m.emission=glow;m.emission_energy_multiplier=energy
 return m
func _box(size:Vector3,at:Vector3,mat:Material)->MeshInstance3D:
 var b=MeshInstance3D.new();var m=BoxMesh.new();m.size=size;b.mesh=m;b.position=at;b.material_override=mat;b.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF;landscape.add_child(b);return b
func _moon_ruins():
 # W11 coherence: the chase crosses the shattered star-bridge home. Broken bridge
 # pylons and snapped lintels in comet stone stand on the plates, and warm lantern
 # embers drift along the route, tying the shadow comet to the Chinese-fantasy world.
 # Lifted violet stone with a faint glow so the ruins read against the dark world.
 var stone=_shade(Color("4a4266"),Color("6b5a9e"),0.45)
 var ember=_shade(Color("ffe4b8"),Color("ffd27a"),3.2)
 for side in [-1.0,1.0]:
  for i in range(4):
   var z=-30.0-i*52.0-(10.0 if side<0 else 0.0)
   var x=side*(12.0+float((i*2+1)%3)*3.5)
   var ruin=Node3D.new();ruin.name="MoonRuin";ruin.set_meta("moon_ruin",true);ruin.position=Vector3(x,-1.0,z);ruin.rotation.y=side*(0.2+0.13*i);landscape.add_child(ruin)
   var h=3.5+float((i+1)%3)*1.2
   for px in [-1.6,1.6]:
    var col=MeshInstance3D.new();var cm=BoxMesh.new();cm.size=Vector3(0.8,h,0.8);col.mesh=cm;col.position=Vector3(px,h/2.0,0);col.material_override=stone;col.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF;ruin.add_child(col)
   var lintel=MeshInstance3D.new();var lm=BoxMesh.new();lm.size=Vector3(4.4,0.7,0.9);lintel.mesh=lm;lintel.position=Vector3(0.6 if i%2 else -0.4,h+0.3,0);lintel.rotation.z=(0.10 if i%2 else -0.07);lintel.material_override=stone;lintel.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF;ruin.add_child(lintel)
   var cap=MeshInstance3D.new();var km=BoxMesh.new();km.size=Vector3(5.0,0.35,1.2);cap.mesh=km;cap.position=Vector3(0.9 if i%2 else -0.7,h+0.75,0.1);cap.rotation.z=(0.16 if i%2 else -0.12);cap.material_override=stone;cap.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF;ruin.add_child(cap)
  for i in range(6):
   var ember_mesh=MeshInstance3D.new();ember_mesh.name="LanternEmber";ember_mesh.set_meta("lantern_ember",true);var es=SphereMesh.new();es.radial_segments=8;es.rings=6;es.radius=0.24+0.06*float(i%2);es.height=es.radius*2.0;ember_mesh.mesh=es
   ember_mesh.position=Vector3(side*(6.8+float((i*5)%6)*1.6),1.0+float(i%3)*1.0,-16.0-i*26.0);ember_mesh.material_override=ember;ember_mesh.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF;landscape.add_child(ember_mesh)
func _stardust_crystals():
 # W26: star-dust crystal clusters cling to the bridge edges below deck level,
 # so the opening roadside stops reading bare. Violet comet-stone glow, muted:
 # never amber (JUMP/dew), cyan (SLIDE) or red (DODGE). Deterministic jitter,
 # no rng, no collisions; every vertex keeps |x|>=3.65 outside the lanes.
 var st=SurfaceTool.new();st.begin(Mesh.PRIMITIVE_TRIANGLES)
 for i in range(48):
  var side=1.0 if i%2==0 else -1.0
  var row=i/2
  var z=16.0-row*7.0+sin(i*1.61)*2.2
  var x=side*(4.4+0.9*absf(sin(i*0.83))+0.4*sin(i*2.13))
  var tint=0.8+0.2*sin(i*2.71)
  var col=Color(0.42*tint,0.36*tint,0.62*tint)
  for b in range(3):
   var a=i*0.9+b*2.094
   var bx=x+cos(a)*0.16;var bz=z+sin(a)*0.16
   var h=0.5+0.4*absf(sin(i*1.31+b))
   var w=0.09+0.03*absf(sin(i*1.97+b))
   var apex=Vector3(bx+0.10*cos(a*1.7),-1.0+h,bz+0.10*sin(a*1.7))
   var b0=Vector3(bx-w,-1.0,bz-w);var b1=Vector3(bx+w,-1.0,bz-w)
   var b2=Vector3(bx+w,-1.0,bz+w);var b3=Vector3(bx-w,-1.0,bz+w)
   for tri in [[b0,b1,apex],[b1,b2,apex],[b2,b3,apex],[b3,b0,apex]]:
    st.set_color(col)
    for v in tri:st.add_vertex(v)
 var mesh=MeshInstance3D.new();mesh.name="CometCrystals";mesh.mesh=st.commit()
 var mat=StandardMaterial3D.new();mat.vertex_color_use_as_albedo=true
 mat.emission_enabled=true;mat.emission=Color("6b5a9e");mat.emission_energy_multiplier=0.55
 mat.cull_mode=BaseMaterial3D.CULL_DISABLED
 mesh.material_override=mat;mesh.cast_shadow=GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
 landscape.add_child(mesh)
func _rock_material(node:Node)->void:
 if node is MeshInstance3D:
  var mat=ShaderMaterial.new();mat.shader=load("res://scripts/visuals/comet_stone.gdshader");node.material_override=mat
 for child in node.get_children():_rock_material(child)

func _plate(side:float,z:float,width:float,index:int)->ArrayMesh:
 var st=SurfaceTool.new();st.begin(Mesh.PRIMITIVE_TRIANGLES)
 var inner=4.1+float((index*3)%5)*0.7;var y=-0.85+float(index%4)*0.18
 var length=26.0+float(index%3)*3.5
 var top=[]
 for k in range(9):
  var t=float(k)/9.0*TAU
  var radial=1.0+0.18*sin(float(k*7+index*3))
  var x=maxf(inner,inner+width*0.5+cos(t)*width*0.5*radial)
  var zz=z-length*0.5+sin(t)*length*0.5*radial
  var yy=y+0.6+1.2*sin(float(k*3+index))*smoothstep(inner,inner+width,x)
  top.append(Vector3(side*x,yy,zz))
 var center=Vector3.ZERO
 for v in top:center+=v/9.0
 center.y+=1.0+float(index%3)*0.7
 for i in range(9):
  var next=(i+1)%9
  var a=top[i];var b=top[next]
  for v in ([center,b,a] if side>0 else [center,a,b]):st.add_vertex(v)
  var down_a=Vector3(lerpf(a.x,center.x,0.75),-9.0,lerpf(a.z,center.z,0.75));var down_b=Vector3(lerpf(b.x,center.x,0.75),-9.0,lerpf(b.z,center.z,0.75))
  for v in ([a,b,down_b,a,down_b,down_a] if side>0 else [b,a,down_a,b,down_a,down_b]):st.add_vertex(v)
 st.generate_normals();return st.commit()

# End of Comet visual study.

func layout_moons(size:Vector2)->void:
 if game.visual_world_index!=4 or size.x<=size.y or size.y>=650:return
 # The old 265px minimum falls below the horizon on short landscape screens.
 # Keep small satellites at the outer sky edges, away from the objective band.
 for i in range(game.moons.size()):
  var depth=60.0+i*15.0
  var point=Vector2(size.x*[0.13,0.82,0.93][i],size.y*0.30)
  game.moons[i].scale=Vector3.ONE*[0.48,0.30,0.20][i]
  game.moons[i].position=game.camera.project_position(point,depth)
# End of Comet visual study.

func _fracture(st:SurfaceTool,at:Vector3,width:float,height:float)->void:
 var low=[];var high=[]
 for i in range(6):
  var angle=float(i)/6.0*TAU
  low.append(at+Vector3(cos(angle)*width,-2.0,sin(angle)*width*0.65))
  high.append(at+Vector3(cos(angle)*width*0.34+signf(at.x)*height*0.22,height*(0.65+0.35*sin(i*2.3+at.z)),sin(angle)*width*0.32))
 var tip=at+Vector3(signf(at.x)*height*0.22,height*0.98,0)
 for i in range(6):
  var j=(i+1)%6
  var a:Vector3=low[i];var b:Vector3=low[j];var c:Vector3=high[j];var d:Vector3=high[i]
  var normal=(c-a).cross(b-a).normalized()
  for v in [a,c,b,a,d,c]:st.set_normal(normal);st.add_vertex(v)
  normal=(high[i]-tip).cross(high[j]-tip).normalized()
  for v in [tip,high[i],high[j]]:st.set_normal(normal);st.add_vertex(v)
