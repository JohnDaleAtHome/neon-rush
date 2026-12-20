extends SceneTree
# Cycle 835: reduced-motion and light mode show the +25 chain reward while
# keeping the magnet timer, with priority still given to other timely cues.
var g
var fails := 0
func _init(): call_deferred("run")
func check(label, condition):
 print(("PASS " if condition else "FAIL ") + label)
 if not condition: fails += 1
func collect_chain(count := 3):
 for i in range(count):
  var orb = g.box(Vector3(0.5, 0.5, 0.5), Vector3(g.player.position.x, 0.9, -0.5), Color("ffe9a8"))
  orb.set_meta("kind", "orb")
  g.entities.append(orb)
  g._process(1.0/60.0)
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = true
 g.options.light = false
 g.mode = "normal"
 g.start_level()
 g.stop_audio()
 g.pickup_feedback_time = 0.0
 collect_chain()
 check("reduced reward and live timer", g.status_label.text.begins_with("MAGNET ") and g.status_label.text.ends_with(" | +25 CHAIN"))
 check("reward still exactly 25", g.chain_bonus == 25)
 g.pickup_feedback = "NEW BEST!"
 g.pickup_feedback_time = 0.5
 g.update_hud()
 check("a timely cue retains priority", g.status_label.text == "NEW BEST!")
 g.pickup_feedback_time = 0.0
 g.chain_reward_time = 0.0
 g.update_hud()
 check("expired bonus leaves timer", g.status_label.text.begins_with("MAGNET ") and not g.status_label.text.contains("CHAIN"))
 g.options.motion = false
 g.options.light = true
 g.shield = true
 collect_chain()
 check("light reward preserves shield and magnet", g.status_label.text.begins_with("SHIELD + MAGNET ") and g.status_label.text.ends_with(" | +25 CHAIN"))
 g.options.light = false
 g.update_hud()
 check("full motion keeps existing status", g.status_label.text.begins_with("SHIELD + MAGNET ") and not g.status_label.text.contains("CHAIN"))
 g.chain_reward_time = 0.0
 collect_chain(2)
 check("repeat chain announces the next treat bonus", g.shield and g.chain == 2 and g.status_label.text.begins_with("SHIELD + MAGNET ") and g.status_label.text.ends_with(" · 1 TREAT TO +25"))
 var saved_magnet: float = g.magnet_time
 var saved_bonus: int = g.chain_bonus
 collect_chain(1)
 check("repeat chain adds 25 without resetting the timer", g.chain_bonus == saved_bonus + 25 and g.magnet_time < saved_magnet and not g.status_label.text.contains("1 TREAT TO +25"))
 var args = OS.get_cmdline_user_args()
 if not args.is_empty():
  g.options.motion = true
  g.update_hud()
  await RenderingServer.frame_post_draw
  var img = root.get_viewport().get_texture().get_image()
  check("after render saved", img != null and img.save_png(args[0]) == OK)
  g.chain_reward_time = 0.0
  g.update_hud()
  await RenderingServer.frame_post_draw
  img = root.get_viewport().get_texture().get_image()
  check("baseline render saved", img != null and img.save_png(args[1]) == OK)
 quit(fails)
