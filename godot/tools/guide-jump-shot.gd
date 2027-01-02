extends SceneTree
# Renders the guide after a jump to a section, for a before/after pair.
# usage: xvfb-run -s "-screen 0 390x844x24" godot --path . --resolution 390x844 --script res://tools/guide-jump-shot.gd -- out.png
var g
func _init(): call_deferred("run")
func run():
	var args := OS.get_cmdline_user_args()
	g = load("res://scenes/main.tscn").instantiate()
	root.add_child(g)
	for i in range(6): await process_frame
	g.set_process(false)
	if g.get("touch_hints_override") != null: g.touch_hints_override = 0
	var list = load("res://scripts/visuals/how_to_play.gd").open(g)
	await process_frame; await process_frame
	var jump: OptionButton = null
	for child in list.get_children():
		if child is OptionButton: jump = child
	jump.item_selected.emit(5)
	for i in range(30): await process_frame
	root.get_viewport().get_texture().get_image().save_png(args[0])
	print("saved %s" % args[0])
	g.queue_free(); await process_frame
	quit(0)
