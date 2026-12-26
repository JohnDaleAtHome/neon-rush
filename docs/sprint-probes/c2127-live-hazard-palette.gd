extends SceneTree
func _init(): call_deferred("run")
func run():
 var args := OS.get_cmdline_user_args()
 var after := args[0] == "after"
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.cbsafe = false
 g.options.motion_system = false
 g.options.motion = true
 g.mode = "chase"
 g.start_level()
 g.rng.seed = 722127
 g.spawn_time = 999.0
 g.banner_time = 0.002
 var showcase := {}
 for i in range(40):
  var count: int = g.entities.size()
  g.spawn_wave()
  for entity in g.entities.slice(count):
   var kind: String = entity.get_meta("kind")
   if kind in ["low","beam","tall"] and not showcase.has(kind): showcase[kind] = entity
   else:
    g.entities.erase(entity)
    entity.queue_free()
  if showcase.size() == 3: break
 assert(showcase.size() == 3)
 for i in range(3):
  var obstacle: MeshInstance3D = showcase[["low","beam","tall"][i]]
  obstacle.position.x = g.LANES[i]
  obstacle.position.z = -6.0
  obstacle.set_meta("lane",i)
 g._process(0.02)
 g.toggle_pause()
 g.open_settings()
 var popup: PanelContainer = g.popup_stack.back()
 var palette: CheckButton
 for child in popup.get_child(0).get_child(0).get_children():
  if child is CheckButton and child.text == "Colorblind-friendly hazard colors": palette = child
 assert(palette != null and not palette.button_pressed)
 var distance: float = g.distance
 for enabled in [true,false,true]:
  palette.button_pressed = enabled
  for kind in showcase.keys():
   var obstacle: MeshInstance3D = showcase[kind]
   var cue: Label3D = obstacle.get_meta("action_cue")
   print(kind," enabled=",enabled," cue=",cue.modulate.to_html(false)," body=",obstacle.material_override.albedo_color.to_html(false))
   assert(cue.modulate == obstacle.material_override.albedo_color)
   assert((cue.modulate == g.hazard_color(kind)) == (not enabled or after))
 popup.queue_free()
 await process_frame
 await process_frame
 g.toggle_pause()
 assert(not g.paused and g.distance == distance)
 for i in range(4): await process_frame
 await RenderingServer.frame_post_draw
 assert(root.get_texture().get_image().save_png("/downloads/c2127-live-palette-%s-%s.png" % [args[0],args[1]]) == OK)
 quit()
