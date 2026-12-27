extends SceneTree
# C2252 probe: the reunion card with no stars caught, at 320x568. Prints the
# starlight line and saves the frame so the line can be checked for overlap.
func _init(): call_deferred("run")
func run():
 var args=OS.get_cmdline_user_args()
 var out: String = args[0] if args.size() > 0 else "/tmp/look/c2252"
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(10): await process_frame
 g.options.sound=false
 g.mode="story"; g.level=5; g.pieces=g.PIECES.duplicate()
 g.start_level(); g.finale_stars=0
 g.finish_story()
 await process_frame
 g.adapt_layout()
 for i in range(6): await process_frame
 var card = g.reunion_card
 print("REUNION visible=%s text=%s y=%.0f words_end=%.0f buttons_y=%.0f" % [str(card.starlight.visible), card.starlight.text, card.starlight.position.y, card.words.position.y + card.words.size.y, card.primary.get_global_rect().position.y])
 root.get_viewport().get_texture().get_image().save_png("%s.png" % out)
 quit(0)
