extends SceneTree
# Step 29 probe: storage write-failure path (read-only user dir).
func _init(): call_deferred("run")
func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.save_options()
 g.save_stats()
 g.save_checkpoint()
 var labels = get_nodes_in_group("storage_warning_labels")
 print("WARN set=", g.storage_warning != "", " labels=", labels.size(),
  " label_text_match=", labels.size() > 0 and labels[0].text == g.storage_warning)
 print("RUNNING still=", g.running, " paused=", g.paused)
 # drive gameplay briefly to confirm no crash while saves keep failing
 g.set_process(false)
 g.stop_audio()
 for i in range(60*3): g._process(1.0/60.0)
 print("AFTER3S running=", g.running, " err_free_reached_end=true")
 var d = DirAccess.open(ProjectSettings.globalize_path("user://"))
 var left=[]
 if d: for f in d.get_files():
  if f.ends_with(".pending"): left.append(f)
 print("PENDING_LEFTOVERS=", left)
 quit(0)
