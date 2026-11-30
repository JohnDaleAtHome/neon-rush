extends SceneTree
# W13: the flat WuGangWitness Sprite3D was replaced by the authored 3D
# WuGangFigure (plan week 13: NPCs appear as 3D scene characters, not only
# illustrations). The grove_witness.gd illustration module was retired with
# the sprite; this suite now pins the 3D figure in the Grove kindness beat.
func _init():call_deferred("run")
func run():
 for dims in [Vector2i(390,844),Vector2i(1280,800),Vector2i(844,390),Vector2i(320,568)]:
  root.size=dims
  for light in [false,true]:
   var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false);g.options.light=light
   for which in [2,3,4]:
    g.level=which;g.show_story_encounter(which)
    var actor=g.story_props[0];assert(actor.has_node("WuGangFigure")== (which==2))
    if which==2:
     assert(not actor.has_node("WuGangWitness"))
     var f=actor.get_node("WuGangFigure");assert(f is Node3D)
     assert(f.position==Vector3(0.95,0,0) and is_equal_approx(f.rotation_degrees.y,-18.0))
     var meshes=f.find_children("*","MeshInstance3D",true,false);assert(meshes.size()>=18)
     var bounds=AABB();var first=true
     for mesh in meshes:
      var local=mesh.transform*mesh.get_aabb()
      bounds=local if first else bounds.merge(local);first=false
     assert(bounds.size.y>1.5 and bounds.size.y<1.9)
     assert(bounds.size.x<1.3 and bounds.size.z<0.9)
    g.layout_encounter(dims);var before=actor.position;g.layout_encounter(dims);assert(actor.position.is_equal_approx(before))
    g.clear_encounter();await process_frame;assert(not is_instance_valid(actor) and g.story_props.is_empty())
   g.queue_free();await process_frame
 print("GROVE_WITNESS_TEST_PASS: 3D WuGangFigure only in Grove beat, 4 sizes/both quality/resize/cleanup, sprite retired")
 quit()
