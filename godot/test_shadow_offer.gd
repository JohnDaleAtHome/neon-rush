extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g)
 await process_frame
 g.set_process(false);g.mode="story";g.level=4;g.pieces=g.PIECES.slice(0,4);g.start_level()
 var pieces=g.pieces.duplicate()
 g.spawn_time=999.0;g.elapsed=27.96;g.shadow_gap=3.2
 g._process(0.02)
 assert(g.running and g.shadow_creep.visible and "TOO CLOSE!" in g.hud.text)
 g._process(0.03)
 assert(g.pending_advance and not g.running and not g.shadow_creep.visible)
 var actor=g.story_props[0]
 var art=actor.get_node("ShadowKindnessOffer") as Sprite3D
 assert(art.texture.get_width()==656 and art.texture.get_height()==518)
 assert(not art.shaded and art.alpha_cut==SpriteBase3D.ALPHA_CUT_DISCARD)
 assert(g.story_props.size()==2 and not g.running and not g.player.visible)
 assert(g.action.text=="OFFER A MOCHI" and g.story_props[1].text=="A SHADOW, ALONE")
 for light in [false,true]:
  g.options.light=light;g.apply_options()
  for size in [Vector2(390,844),Vector2(844,390),Vector2(320,568),Vector2(1280,720),Vector2(390,844)]:
   g.layout_encounter(size)
   var pos=actor.position;var labelpos=g.story_props[1].position;var local=art.position
   g.layout_encounter(size)
   assert(actor.position.is_equal_approx(pos) and art.position.is_equal_approx(local))
   assert(g.story_props[1].position.is_equal_approx(labelpos))
   if size == Vector2(844,390):
    assert(g.camera.unproject_position(labelpos).is_equal_approx(Vector2(size.x / 2.0, size.y * 0.65)), "the caption sits below the landscape vignette")
   if size in [Vector2(320,568), Vector2(390,844)]:
    # C2224: portrait phones used to centre the caption on the vignette, which
    # landed on the card's "Next: Guanghan Palace" line at 320x568. It now sits
    # below the pair, like the landscape caption.
    assert(g.camera.unproject_position(labelpos).is_equal_approx(Vector2(size.x / 2.0, size.y * 0.62)), "the caption sits below the portrait vignette")
   assert(is_equal_approx(art.scale.x,1.45 if size==Vector2(844,390) else 1.0))
   assert(g.pieces==pieces and g.pending_advance and not g.running)
 g.on_action()
 assert(g.unlock and g.player.visible and g.story_props.is_empty())
 assert(g.level==4 and g.pieces==pieces)
 var frozen_gap: float=g.shadow_gap
 g._process(0.1)
 assert(g.shadow_gap==frozen_gap and not g.shadow_creep.visible and not "Shadow 3" in g.hud.text)
 assert(g.hud.modulate==Color.WHITE and "ECLIPSE KEY" in g.message.text)

 await process_frame
 assert(not is_instance_valid(actor))
 for which in [2,3]:
  g.level=which;g.show_story_encounter(which)
  assert(g.story_props[0].get_node_or_null("ShadowKindnessOffer")==null)
  g.clear_encounter()
  await process_frame
 g.return_menu()
 assert(g.story_props.is_empty())
 g.stop_audio();await create_timer(.1).timeout;g.queue_free();await process_frame
 print("PASS original Shadow offer texture, both qualities/four layouts, resize reversibility, unchanged one-action progression, other encounters and cleanup")
 quit()
