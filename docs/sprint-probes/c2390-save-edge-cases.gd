extends SceneTree
func _init(): call_deferred("run")
func write(path:String, text:String):
 var f = FileAccess.open(path, FileAccess.WRITE)
 if f: f.store_string(text); f.close()
func clear_all():
 for p in ["user://journey.json","user://stats.json","user://options.json"]:
  if FileAccess.file_exists(p): DirAccess.remove_absolute(ProjectSettings.globalize_path(p))
func probe(tag:String):
 var g=load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(6): await process_frame
 g.level=0; g.pieces=[]
 g.load_checkpoint()
 print("CASE %s level=%d pieces=%s" % [tag, g.level, str(g.pieces)])
 g.queue_free()
 for i in range(3): await process_frame
func run():
 var P = ["Moon Dew Vial","Silver Lantern","Cinnamon Blossom","Tide Pearl","Eclipse Key"]
 DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("user://"))
 clear_all(); write("user://journey.json", JSON.stringify({"level":3,"pieces":P.slice(0,3)}))
 await probe("valid-3")
 clear_all(); write("user://journey.json", JSON.stringify({"level":5,"pieces":P}))
 await probe("valid-5")
 clear_all(); write("user://journey.json", JSON.stringify({"level":2,"pieces":[P[1],P[0]]}))
 await probe("wrong-order")
 clear_all(); write("user://journey.json", JSON.stringify({"level":2,"pieces":P.slice(0,2),"extra":"ignored","saved_at":123}))
 await probe("extra-keys")
 clear_all(); write("user://journey.json", JSON.stringify({"level":2.5,"pieces":P.slice(0,2)}))
 await probe("fractional-level")
 clear_all(); write("user://journey.json", JSON.stringify({"level":"3","pieces":P.slice(0,3)}))
 await probe("string-level")
 clear_all()
 print("SAVE audit b done")
 quit(0)
