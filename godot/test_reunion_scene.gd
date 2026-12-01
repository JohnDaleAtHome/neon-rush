extends SceneTree
# W13: the palace finale stages the reunion diorama - Chang'e, Wu Gang and the
# moon-turtle as 3D scene characters ahead of the runner (plan week 13: NPCs
# appear as 3D scene characters, not only illustrations).
func _init():call_deferred("run")
func run():
 for dims in [Vector2i(390,844),Vector2i(1280,800)]:
  root.size=dims
  var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
  g.mode="story";g.level=5;g.pieces=g.PIECES.duplicate();g.start_level()
  g.begin_finale();await process_frame
  assert(g.story_props.size()==1)
  var scene=g.story_props[0]
  assert(scene.name=="ReunionScene" and scene is Node3D)
  # W25: moved closer and scaled up so the diorama reads at 390px gameplay width.
  assert(scene.position==Vector3(2.8,0.9,-21) and scene.scale.is_equal_approx(Vector3.ONE*2.0))
  assert(scene.has_node("ChangeFigure") and scene.has_node("WuGangFigure") and scene.has_node("ReunionTurtle"))
  var change=scene.get_node("ChangeFigure")
  assert(change.find_children("*","MeshInstance3D",true,false).size()>=15)
  g.finish_story();await process_frame
  assert(not is_instance_valid(scene) and g.story_props.is_empty())
  assert(g.reunion_card.visible)
  g.queue_free();await process_frame
 print("REUNION_SCENE_TEST_PASS: 3 NPC figures staged in finale, freed at finish, card intact")
 quit()
