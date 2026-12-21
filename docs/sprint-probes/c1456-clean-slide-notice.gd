extends SceneTree
func _init(): call_deferred("run")
func run():
 var args = OS.get_cmdline_user_args()
 var style = args[0]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(5): await process_frame
 g.set_process(false)
 g.mode="story";g.level=2;g.pieces=g.PIECES.slice(0,2)
 g.options.light=style=="light";g.options.motion_system=false;g.options.motion=style=="reduced";g.options.sound=false
 g.start_level();g.spawn_time=999.0
 for i in range(48): g._process(1.0/60.0)
 g.banner_time=0.0;g.story_line_time=0.0
 var beam = g.box(Vector3(1.4,0.4,1.2),Vector3(0,1.65,-1.5),Color.WHITE)
 beam.set_meta("kind","beam");beam.set_meta("lane",1);g.entities.append(beam)
 g.input_action(2)
 for i in range(35):
  g._process(1.0/60.0)
  if g.jump_scored.has(beam.get_instance_id()): break
 var status: String = g.status_label.text
 var limbo: bool = g.score_pops.any(func(pop): return pop.node.text == "LIMBO!")
 assert(g.jump_scored.has(beam.get_instance_id()) and g.running and g.hearts==3 and g.jump_bonus==0 and g.risk_bonus==0)
 assert(limbo == (style == "full"))
 assert(status == ("" if style == "full" else "CLEAN SLIDE"))
 print("SLIDE ",style," status=",status," limbo=",limbo," hearts=",g.hearts," score=",g.score," jump_bonus=",g.jump_bonus," risk_bonus=",g.risk_bonus)
 for i in range(16): g._process(1.0/60.0)
 if style == "full":
  assert(g.score_pops.any(func(pop): return pop.node.text == "LIMBO!"))
 for i in range(3): await process_frame
 quit(0 if root.get_viewport().get_texture().get_image().save_png(args[1]) == OK else 1)
