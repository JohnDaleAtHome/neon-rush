extends SceneTree
# Render the full control column on a dense Rush result.
func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 seed(104729)
 g.mode="hard"
 g.options.sound=false
 g.options.motion_system=false
 g.options.motion=true
 g.options.light=false
 g.stats["hard"]={"best":1000,"distance":200,"treats":10,"seconds":23,"runs":1}
 g.start_level()
 g.stop_audio()
 g.spawn_time=999
 for i in range(45): g._process(1.0/60.0)
 g.distance=249.0
 g.elapsed=23.0
 g.collected=10
 g.score=1000.0
 g.chain_bonus=45
 g.jump_bonus=40
 g.risk_bonus=30
 g.guard=0.0
 g.last_hit_kind="low"
 g.hurt()
 assert(not g.running)
 for i in range(30): g._process(1.0/60.0)
 await process_frame
 print("RUSH ",g.message.text.replace("\n"," | ")," / streak=",g.stats.get("daily_streak",0)," / ",g.action.text)
 print("FIT ", root.get_viewport().get_visible_rect().size, " panel=",g.panel.get_combined_minimum_size()," button=",g.stats_button.get_global_rect(), " gap=",g.panel.get_theme_constant("separation"))
 quit(0 if root.get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0]) == OK else 1)
