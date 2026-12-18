extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 var help=load("res://scripts/visuals/how_to_play.gd")
 assert(help.SECTIONS.size()==8)
 assert(help.SECTIONS[-2][0] == "VISUAL COMFORT" and "Motion: reduced" in help.SECTIONS[-2][1] and "Fewer visual effects" in help.SECTIONS[-2][1])
 assert("In the browser, Motion: system preference follows your device’s reduced-motion setting." in help.SECTIONS[-2][1])
 assert("Yellow run stats text in Settings" in help.SECTIONS[-2][1])
 assert("If stats take up too much space, try Smaller run stats text." in help.SECTIONS[-2][1])
 assert("turn off Show moons and sky stars in Settings" in help.SECTIONS[-2][1])
 assert("Try Colorblind-friendly hazard colors in Settings. JUMP, SLIDE and DODGE labels stay the same in either palette." in help.SECTIONS[-2][1])
 assert("Turn off Run-start hints in Settings to dismiss the opening tip faster. Mid-run notices still show." in help.SECTIONS[-2][1])
 assert("Press just before landing to jump again as you touch down." in help.SECTIONS[0][1])
 assert("Sound on / off: M." in help.SECTIONS[0][1].split("\n"))
 assert("Lane change in Settings: choose short swipe for less finger travel, or long swipe if you change lanes by accident." in help.SECTIONS[1][1])
 assert("For taller buttons, turn on Larger touch buttons." in help.SECTIONS[1][1])
 assert("Turn it off in Settings to avoid stray jumps. Swipe up still works." in help.SECTIONS[1][1])
 assert(help.SECTIONS[2][0] == "STORY" and help.SECTIONS[3][0] == "STORY SAVES")
 assert("STORM SEA EXIT: after the Tide Pearl, jump waves and slide under arches to cross." in help.SECTIONS[2][1])
 var save_steps: PackedStringArray = help.SECTIONS[3][1].split("\n")
 assert(save_steps.size() == 5 and "In the same browser profile, choose Story, then RESUME JOURNEY." in save_steps[0])
 assert(save_steps[1].begins_with("RETRY:") and save_steps[4].begins_with("BACKUPS:"))
 assert(save_steps[2] == "EXIT TO MENU: your current attempt ends, but your last Story checkpoint is kept.")
 assert("tap again at ERASE SAVE & RESTART?" in save_steps[3] and "delete your checkpoint and start over in the Meadow" in save_steps[3])
 assert(help.SECTIONS[-1][0] == "GUARDIAN FIGHTS")
 var guardian_steps: PackedStringArray = help.SECTIONS[-1][1].split("\n")
 assert(guardian_steps.size() == 5)
 for i in range(5):
  assert(guardian_steps[i].begins_with(["SHIELD:", "STORY:", "AIMED BOLT:", "ECLIPSE RING:", "AFTER THE FIGHT:"][i]))
 assert(guardian_steps[0] == "SHIELD: line up with the Guardian while the shield is closed. Press F or tap FIRE when the shield opens. Land up to two hits per opening. In Mission, LINE UP names the lane. FIRE NOW means take the shot.")
 assert(guardian_steps[1] == "STORY: the Eclipse Key breaks one Guardian light before the fight.")
 assert(guardian_steps[2] == "AIMED BOLT: in Story, it targets your lane. Leave that lane when warned, or jump as the bolt reaches you.")
 assert("bonus points" in guardian_steps[4] and "Missing stars is safe." in guardian_steps[4])
 assert("The gold look turns on when first unlocked. Toggle it under Gold accents in Settings. It only changes how your runner looks." in help.SECTIONS[4][1])
 assert("MAGNET (also in Chase): catch three treats, less than 4 seconds apart. CHAIN shows how long you have to catch the next treat. When the magnet starts pulling in treats, MAGNET counts down to its end." in help.SECTIONS[4][1])
 assert("In Chill, Classic, Rush and Chase, a close dodge on the ground can earn a near-miss bonus." in help.SECTIONS[5][1])
 assert("Show lane dividers in Settings" in help.SECTIONS[5][1])
 assert("Look for JUMP, SLIDE or DODGE on approaching obstacles." in help.SECTIONS[5][1])
 assert("The x-count is a streak, not a score multiplier." in help.SECTIONS[5][1])
 var mode_tips: PackedStringArray = help.SECTIONS[4][1].split("\n")
 assert("An unshielded hit ends the run in all three." in mode_tips[0])
 assert(mode_tips[1].begins_with("MAGNET") and mode_tips[2].begins_with("SHIELD:"))
 assert("the Shadow number shows the gap in meters. When it says TOO CLOSE!, grab treats to push the shadow back." in mode_tips[3])
 assert("SHIELD: collect the mint bubble to block one hit. A second pickup does not stack." in help.SECTIONS[4][1])
 assert("In the Shadow Comet, treats push the shadow back and hits bring it closer. If it catches you, retry the checkpoint." in help.SECTIONS[5][1])
 assert("For a jump-clear bonus, stay above the block in its lane until it passes." in help.SECTIONS[5][1])
 assert("LIMBO! confirms a clean slide without adding points." in help.SECTIONS[5][1])
 assert("One hit ends the run unless you have a shield." in help.SECTIONS[4][1].split("\n")[-1])
 assert("RETRY MISSION starts over at the mochi phase." in mode_tips[-2])
 assert("Before your first clear, RETRY DAILY starts the same route again until midnight." in help.SECTIONS[4][1].split("\n")[-1])
 assert("While paused, tap TURN SOUND ON or TURN SOUND OFF to change audio." in help.SECTIONS[1][1])
 assert("Changed your mind about restarting or leaving? Tap KEEP RUN to resume. To end the attempt, confirm DISCARD & RESTART? or DISCARD & EXIT TO MENU?" in help.SECTIONS[1][1])
 var text=""
 for section in help.SECTIONS:text+=section[0]+section[1]
 for required in ["A / D","Space","Down arrow or S","F during Guardian","P or Escape","M.","Switching away pauses a live run","Swipe left / right","FIRE stays visible","set Touch buttons to Left or Right","Tap PAUSE, then RESUME to continue.","RUSH fast","250m and 10 treats","Clear it on consecutive days to build a streak.","After a clear, REPLAY DAILY runs the same route without adding to your streak.","not bridge pieces","current level again","not a restorable journey save","two hits per opening","it targets your lane","it covers every lane","DODGE: change lanes"]:assert(required in text)
 for paused in [false,true]:
  if paused:
   g.start_level();g.toggle_pause()
   assert(g.sound_button.is_visible_in_tree() and g.sound_button.text in ["TURN SOUND ON", "TURN SOUND OFF"])
  var state=[g.level,g.pieces.duplicate(),g.options.duplicate(true),g.stats.duplicate(true),g.elapsed,g.running,g.paused]
  var before=g.overlay_root.get_child_count()
  g.options_button.grab_focus();g.open_settings();await process_frame
  var settings=g.popup_stack.back();var button=settings.get_child(0).get_child(0).get_child(3)
  assert(button.text=="HOW TO PLAY");button.grab_focus();button.pressed.emit();await process_frame
  var popup=g.popup_stack.back();var list=popup.get_child(0).get_child(0)
  assert(list.get_child(0).text=="HOW TO PLAY" and list.get_child(1).text=="BACK TO SETTINGS" and list.get_child(1).has_focus())
  for i in range(help.SECTIONS.size()):
   assert(list.get_child(2 + 2 * i).get_theme_color("font_color") == help.HUD_THEME.GOLD)
   assert(list.get_child(3 + 2 * i).get_theme_color("font_color") != help.HUD_THEME.GOLD)
  assert(g.popup_stack.size()==2 and button.focus_mode==Control.FOCUS_NONE)
  var connections=g.get_viewport().size_changed.get_connections().size()
  for size in [Vector2i(390,844),Vector2i(320,568),Vector2i(844,390),Vector2i(1280,720),Vector2i(390,844)]:
   root.size=size;await process_frame;await process_frame
   var rect=popup.get_global_rect();var bounds=g.get_viewport().get_visible_rect()
   assert(rect.position.x>=0 and rect.position.y>=0 and rect.end.x<=bounds.end.x+.1 and rect.end.y<=bounds.end.y+.1)
  for key in [KEY_P,KEY_M,KEY_LEFT,KEY_SPACE]:
   var e=InputEventKey.new();e.keycode=key;e.pressed=true;g._unhandled_key_input(e)
  assert([g.level,g.pieces,g.options,g.stats,g.elapsed,g.running,g.paused]==state)
  assert(list.get_child(-1).text=="DONE - CLOSE HELP");list.get_child(-1).pressed.emit();await process_frame;await process_frame
  assert(g.popup_stack.size()==1 and button.has_focus())
  assert(g.get_viewport().size_changed.get_connections().size()==connections-1)
  for i in range(3):
   var again=help.open(g);await process_frame;again.get_child(1).pressed.emit();await process_frame;await process_frame
   assert(g.popup_stack.size()==1 and button.has_focus())
  help.open(g);await process_frame
  var escape=InputEventKey.new();escape.keycode=KEY_ESCAPE;escape.pressed=true
  g._unhandled_key_input(escape);await process_frame;await process_frame
  assert(g.popup_stack.size()==1 and button.has_focus())
  g._unhandled_key_input(escape);await process_frame;await process_frame
  assert(g.popup_stack.is_empty() and g.overlay_root.get_child_count()==before and g.options_button.has_focus())
  assert([g.level,g.pieces,g.options,g.stats,g.elapsed,g.running,g.paused]==state)
 g.toggle_pause()
 assert(g.running and not g.paused)
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
 assert(g.running and g.paused)
 g.notification(Node.NOTIFICATION_APPLICATION_FOCUS_IN)
 assert(g.running and g.paused)
 g.return_menu()
 g.mode = "story"
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 g.save_checkpoint()
 var chase_index: int = g.mode_names.find("chase")
 g.mode_select.select(chase_index)
 g.mode_select.item_selected.emit(chase_index)
 assert(g.action.text == "START CHASE")
 g.mode_select.select(0)
 g.mode_select.item_selected.emit(0)
 assert(g.action.text == "RESUME JOURNEY")
 g.action.pressed.emit()
 assert(g.running and g.level == 2 and g.pieces.size() == 2)
 g.return_menu()
 g.fresh_button.pressed.emit()
 assert(g.fresh_button.text == "ERASE SAVE & RESTART?" and g.level == 2 and g.pieces.size() == 2)
 g.load_checkpoint()
 assert(g.level == 2 and g.pieces.size() == 2)
 g.fresh_button.pressed.emit()
 assert(g.running and g.level == 0 and g.pieces.is_empty())
 g.load_checkpoint()
 assert(g.level == 0 and g.pieces.is_empty())
 g.queue_free();await process_frame
 print("PASS read-only control/save guidance, Settings path, nested menu/pause focus, resize, close/reopen and no state changes")
 quit()
