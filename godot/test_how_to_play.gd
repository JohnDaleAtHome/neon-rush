extends SceneTree
func _init():call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g);await process_frame;g.set_process(false)
 var help=load("res://scripts/visuals/how_to_play.gd")
 assert(help.SECTIONS.size()==10)
 var modes := ""
 for section in help.SECTIONS:
  if section[0] == "MODES AND GOALS": modes = section[1]
 assert(modes != "" and "Hits cost a heart as well, so three hits end the run before the Shadow reaches you." in modes, "the guide says what Chase hearts do")
 var track := ""
 for section in help.SECTIONS:
  if section[0] == "READ THE TRACK": track = section[1]
 assert(track != "" and "The thin bar under the run stats fills with the current goal: dew on the Meadow" in track and "switches to the Shadow gap once your Gold goal is met" in track, "the guide explains the progress bar every mode shares")
 assert(help.SECTIONS[-3][0] == "RECORDS & HISTORY" and "· BEST marks the run" in help.SECTIONS[-3][1] and "· LONGEST" in help.SECTIONS[-3][1])
 assert("VIEW FULL RUN HISTORY under RECENT RUNS" in help.SECTIONS[-3][1])
 assert("· MOST TREATS means most treats" in help.SECTIONS[-3][1] and "With Longest survival selected, · LONGEST TIME" in help.SECTIONS[-3][1])
 assert("EXPORT JSON saves records, totals and recent runs. EXPORT CSV saves only recent runs for a spreadsheet." in help.SECTIONS[-3][1])
 assert("previous run of the same mode" in help.SECTIONS[-3][1])
 assert("the pause card repeats that pace" in help.SECTIONS[4][1] and "gold runs" in help.SECTIONS[4][1])
 # C2247: the chip's rows are named in the guide, including the cells added
 # in C2238, C2239 and C2242.
 assert("THE RUN STATS CHIP names the mode and your points on top" in help.SECTIONS[5][1])
 assert("the Guardian's opening hits in a fight" in help.SECTIONS[5][1] and "your points on the Meadow" in help.SECTIONS[5][1])
 assert(help.SECTIONS[-2][0] == "VISUAL COMFORT" and "Motion: reduced" in help.SECTIONS[-2][1] and "Fewer visual effects" in help.SECTIONS[-2][1])
 assert("In the browser, Motion: system preference follows your device’s reduced-motion setting." in help.SECTIONS[-2][1])
 assert("the low-heart warning stays red without pulsing" in help.SECTIONS[-2][1])
 assert("Yellow run stats text in Settings" in help.SECTIONS[-2][1])
 # C2301: the visual comfort section documents the opt-in lighter Shadow creep.
 assert("If the Shadow's darkening hides the track, turn on Softer Shadow dimming: the warning still shows, at about half strength." in help.SECTIONS[-2][1])
 assert("If stats take up too much space, try Smaller run stats text. It keeps the same counters. Chase, Shadow Comet and Guardian fights already use the smaller size." in help.SECTIONS[-2][1])
 assert("For a simpler sky, turn off Show moons and sky stars. To keep moons but hide sky stars, leave it on and choose Fewer visual effects. Neither setting hides collectible stars in the Guardian bonus round." in help.SECTIONS[-2][1])
 assert("Try Colorblind-friendly hazard colors in Settings. JUMP, SLIDE and DODGE labels stay the same in either palette." in help.SECTIONS[-2][1])
 # C2300: the visual comfort section documents the opt-in cue size step.
 assert("If the JUMP, SLIDE and DODGE words are hard to read at speed, turn on Bigger action words in Settings: it makes those words larger without changing anything else." in help.SECTIONS[-2][1])
 assert("Turn off Run-start hints in Settings to clear the opening tip sooner on your next run. Story lines and mid-run notices still show." in help.SECTIONS[-2][1])
 assert("Press just before landing to jump again as you touch down." in help.SECTIONS[0][1])
 assert(help.SECTIONS[0][0] == "KEYBOARD & CONTROLLER")
 assert("D-pad left/right moves, up jumps, down slides where available" in help.SECTIONS[0][1] and "west face button" in help.SECTIONS[0][1] and "Start/Options pauses" in help.SECTIONS[0][1])
 assert("Center it before moving again." in help.SECTIONS[0][1])
 assert("On a supported controller: Use the D-pad to move between menu controls and the south face button to select." in help.SECTIONS[0][1])
 assert("In this guide, in Settings and on long pause or results cards, use the left and right shoulder buttons to page up and down." in help.SECTIONS[0][1])
 assert("In this guide and in Settings, use the east face button to go back one menu." in help.SECTIONS[0][1])
 assert("Escape closes one popup at a time. At a restart or exit prompt, Escape or the east face button goes back to Pause without resuming. On the normal Pause card, press P or Escape to resume." in help.SECTIONS[0][1])
 assert("Switching away pauses a live run. It stays paused when you return." in help.SECTIONS[0][1])
 assert("Sound on / off: press M when no popup is open, or use Sound in Settings. Low sound volume in Settings keeps music and run cues quieter without muting them." in help.SECTIONS[0][1].split("\n"))
 # C2305: the keyboard section names the music-only switch.
 assert("Music off in Settings keeps every run cue and silences only the music." in help.SECTIONS[0][1])
 assert("Lane change in Settings: choose short swipe for less finger travel, or long swipe if you change lanes by accident. One long drag can move you two lanes. For one lane, lift your finger after the move." in help.SECTIONS[1][1])
 assert("Turn on Taller touch buttons if you want more room to tap." in help.SECTIONS[1][1])
 assert("Turn it off in Settings to avoid stray jumps. Swipe up still works." in help.SECTIONS[1][1])
 assert("Swipe up just before landing to jump again as you touch down." in help.SECTIONS[1][1])
 assert("See “more below” on a pause or results card? Drag the summary up or tap the cue to read more. The buttons stay in place." in help.SECTIONS[1][1])
 # C1927: the CHASE section documents the live countdown the HUD gained in
 # C1923, so the reference and the HUD row say the same thing.
 assert("From 14m the HUD row also counts down, like TOO CLOSE in 2.7s, so you can see the band coming before it starts. At TOO CLOSE! the HUD row names the treats that clear the band instead." in help.SECTIONS[4][1])
 assert("TOO CLOSE in is the time until the warning, not the catch." in help.SECTIONS[4][1])
 # C2293: the Shadow Comet reference documents the in-band treat push C2291
 # added, so the Help text and the status strip say the same thing.
 assert("A treat taken while still inside TOO CLOSE says SHADOW PUSHED · 1 TREAT CLEARS IT, or 2 TREATS, naming how many more clear the band." in help.SECTIONS[5][1])
 assert(help.SECTIONS[2][0] == "STORY" and help.SECTIONS[3][0] == "STORY SAVES")
 assert("From Silver Dunes through Shadow Comet, survive until the timer ends. PATH TO shows your progress. SURVIVE counts down the last five seconds." in help.SECTIONS[2][1])
 assert("Gather six dew drops in the Meadow on Earth, then choose TAKE MOON DEW VIAL." in help.SECTIONS[2][1])
 assert("STORM SEA EXIT: stay in the clear center lane to the far end. The Tide Pearl saves there. Jump waves on the left, or slide under arches on the right. To get back to center, move right from the wave lane or left from the arch lane." in help.SECTIONS[2][1])
 assert("Crossings marked AUTO need no input." in help.SECTIONS[2][1])
 assert("After each timer, choose the action to start the crossing: LIFT SILVER LANTERN, HELP THE FIREFLY, SPEAK KINDLY TO THE TURTLE or OFFER A MOCHI." in help.SECTIONS[2][1])
 var save_steps: PackedStringArray = help.SECTIONS[3][1].split("\n")
 assert(save_steps.size() == 5 and "The mode picker shows your saved chapter. Select RESUME JOURNEY to start that chapter." in save_steps[0])
 assert(save_steps[1].begins_with("RETRY:") and save_steps[4].begins_with("BACKUPS:"))
 assert("Bridge pieces from earlier levels are kept." in save_steps[1])
 assert(save_steps[2] == "EXIT TO MENU: your attempt ends, but your last checkpoint stays saved. Finish the crossing to save the new piece.")
 assert(save_steps[3].begins_with(g.fresh_button.text + ": tap ERASE STORY SAVE & RESTART?") and "delete your checkpoint and start over in the Meadow" in save_steps[3] and save_steps[3].ends_with("Press Esc or the controller’s east face button to cancel. Switching modes also cancels."))
 assert("In THIS BROWSER STATS, EXPORT JSON and EXPORT CSV save stats, not a restorable journey save." in save_steps[4])
 assert("If you see SAVE WARNING, use OPEN THIS BROWSER STATS before leaving to export your records." in save_steps[4])
 assert(help.SECTIONS[-1][0] == "GUARDIAN FIGHTS")
 assert("ECLIPSE RING: it covers every lane. While it charges the status line counts it down as ECLIPSE RING CHARGING and the message reads NO SAFE LANE - stay grounded. When the notice changes to ECLIPSE RING - ALL LANES, wait for the shadow bar to reach you, then tap JUMP, press Space or swipe up." in help.SECTIONS[-1][1])
 var guardian_steps: PackedStringArray = help.SECTIONS[-1][1].split("\n", false)
 assert(guardian_steps.size() == 9)
 for i in range(guardian_steps.size()):
  assert(guardian_steps[i].begins_with(["SHIELD:", "FINAL HIT:", "MISSED SHOT:", "STORY:", "AIMED BOLT:", "ECLIPSE RING:", "AFTER THE FIGHT:", "STORY ENDING:", "MISSION:"][i]))
 assert(guardian_steps[0] == "SHIELD: in Story and Mission, LINE UP names the Guardian’s lane. LINED UP means you chose the right lane. FINISH LINING UP means you are still moving into position. Wait for FIRE NOW, then press F or tap FIRE. The shot must reach the Guardian before the shield closes. After two hits in one opening, WAIT FOR OPENING means hold fire until the shield opens again.")
 assert(guardian_steps[8] == "MISSION: Let Starlight finish to see your results. If you choose END STARLIGHT & EXIT? or END STARLIGHT & RESTART?, your clear and earned bonus points still count.")
 assert(guardian_steps[1] == "FINAL HIT: One more hit wins the fight. If the cue says MOVE, change lanes first; fire at FIRE NOW.")
 assert(guardian_steps[2] == "MISSED SHOT: Missed - lined up now means the last shot was off-lane. Try again at FIRE NOW.")
 assert(guardian_steps[3] == "STORY: the Eclipse Key breaks one Guardian light before the fight.")
 assert(guardian_steps[4] == "AIMED BOLT: in Story, BOLT AIM marks the lane to avoid. BOLT IN means the bolt is already moving down that lane. If you see STAY CLEAR, stay out of that lane until the bolt passes. If you stay in its path, jump as the bolt reaches you.")
 assert("THE SKY CLEARS starts the bonus round." in guardian_steps[6])
 assert("Look for seconds left next to THE SKY CLEARS. The countdown label changes to STARLIGHT for the final three seconds." in guardian_steps[6])
 assert("Tap LEFT or RIGHT, use the arrow keys, or swipe sideways to move under falling stars for +10 bonus points each." in guardian_steps[6] and "Missing stars is safe." in guardian_steps[6])
 assert("the ring under a star in your lane is brighter and wider" in guardian_steps[6])
 assert("The GOLD tracker shows the distance, treats or both still needed." in help.SECTIONS[4][1])
 assert("The gold look turns on when first unlocked. Toggle it under Gold accents in Settings. It only changes how your runner looks." in help.SECTIONS[4][1])
 assert("MAGNET (Chill, Classic, Rush, Chase): catch three treats, less than 4 seconds apart. The HUD shows how many are left and the time to catch the next one. CHAIN EXPIRED means start a new chain of three. A chain that ends at two of three says SO CLOSE! CHAIN LOST. MAGNET counts down while it pulls in treats." in help.SECTIONS[4][1])
 assert("SHIELD READY · CHAIN LOST means the shield stays, but the treat chain starts over." in help.SECTIONS[4][1])
 assert("MAGNET ENDING means it is still pulling; MAGNET FADED means the pull has stopped." in help.SECTIONS[4][1])
 assert("If it also shows TREATS LEFT or TREAT LEFT, catch the rest before that timer runs out to start a new magnet." in help.SECTIONS[4][1])
 assert("DODGE: When a tall obstacle nears, switch lanes. Tap LEFT or RIGHT, use the left or right arrow, or swipe sideways. Jumping won’t clear it." in help.SECTIONS[5][1])
 assert("In Chill, Classic, Rush and Chase, passing close to a tall block while grounded can earn +15 NEAR MISS." in help.SECTIONS[5][1])
 assert("Losing a heart in Chase resets the streak, and that hit's notice ends with the multiplier it cost, like · x3 LOST." in help.SECTIONS[5][1])
 assert("Show lane dividers in Settings" in help.SECTIONS[5][1])
 assert("Look for JUMP, SLIDE or DODGE on approaching obstacles." in help.SECTIONS[5][1])
 assert("Get another less than 4 seconds later and the streak rises (x2, x3, and so on). Each block is still worth 15 points." in help.SECTIONS[5][1])
 assert("Gold checkered tape marks your best distance in Chill, Classic, Rush and Daily. It only appears after you’ve saved a distance in that mode. It is safe to cross. Crossing it shows BEST DISTANCE! In Daily, a mint checkered tape marks the 300m clear goal, and the gold tape marks your saved best when it sits short of that goal." in help.SECTIONS[5][1])
 assert("HEARTS (Story, Chase, Mission): If you lose a heart and keep running, the notice names the hazard and hearts left." in help.SECTIONS[5][1])
 assert(help.SECTIONS[5][1].split("\n")[-1] == "STAR BRIDGE (Chase and Shadow Comet): the bridge ahead is labelled BRIDGE. When it cracks the label reads WAIT, and the crack warns you to get ready. With sound on, you hear it too. Stay grounded while the bridge is cracked. When it falls the label reads JUMP: tap JUMP, press Space or swipe up. The gap spans all three lanes. GAP HIT: -1 HEART means you lost a heart.")
 var mode_tips: PackedStringArray = help.SECTIONS[4][1].split("\n")
 assert("An unshielded hit ends the run in all three." in mode_tips[0])
 assert(mode_tips[1].begins_with("MAGNET") and mode_tips[2].begins_with("SHIELD (Chill, Classic, Rush):"))
 assert("1 TREAT TO +25 means the next catch scores 25 bonus points but won’t refill the magnet timer." in mode_tips[1])
 assert("It shrinks 1.1m a second. Hits pull the Shadow 4.5m closer; a treat pushes it back 1.4m." in mode_tips[3])
 assert("TREAT REPELLED SHADOW · 6.4m means a treat pushed the Shadow back: the number is the new gap, clear of the TOO CLOSE! warning." in mode_tips[3])
 assert("At 2.5m the Shadow catches you, even with hearts left." in mode_tips[3])
 # C2400j: the guide names the chip's shield countdown, so a player who reads
 # the guide knows where to look for it.
 assert("While a shield is held the run chip adds SHIELD 12s, counting down how long it lasts, and the status line reads SHIELD READY · BLOCKS 1 HIT." in help.SECTIONS[4][1])
 assert("SHIELD (Chill, Classic, Rush): grab a mint bubble. SHIELD UP · BLOCKS 1 HIT confirms your shield is ready. SHIELD HELD · NO EXTRA CHARGE means spare bubbles don’t stack. SHIELD USED? Grab another bubble. SHIELD + MAGNET means both are active. When the magnet fades, you still have the shield." in help.SECTIONS[4][1])
 assert("A clear also sets your fastest clear time, kept in THIS BROWSER STATS" in help.SECTIONS[4][1] and "a clear that beats it says so on its results card" in help.SECTIONS[4][1])
 assert("The pause and results cards keep your best streak, and THIS BROWSER STATS keeps each mode's best. The first time a run passes that best, the notice adds BEST YET." in help.SECTIONS[5][1])
 assert("SHADOW COMET: At TOO CLOSE!, grab treats to push Shadow back. The shadow creeps in 1.1m a second. Hits draw it 4.5m closer. If caught, choose RETRY CHECKPOINT to restart Shadow Comet." in help.SECTIONS[5][1])
 assert("JUMP: When a low block nears, tap JUMP, press Space, Up or W, or swipe up. Stay above it in the same lane until you see +20 JUMP CLEAR. Switching lanes avoids the block but skips the bonus. Jumping waves on the Storm Sea exit gives no jump bonus." in help.SECTIONS[5][1])
 assert("SLIDE: As an arch nears, tap SLIDE, press Down or S, or swipe down. If you slid too early, slide again before the arch reaches you to stay low. A clean slide adds no points. Motion: reduced or Fewer visual effects can show a steady CLEAN SLIDE notice in the status strip instead of the moving LIMBO! pop-up." in help.SECTIONS[5][1])
 var daily_help: String = help.SECTIONS[6][1]
 assert(help.SECTIONS[6][0] == "DAILY RITUAL" and "One hit ends the run." in daily_help.get_slice("\n", 0))
 assert("REPLAY DAILY" not in help.SECTIONS[4][1])
 assert("A same-day replay keeps your clear and streak, even if you crash." in daily_help)
 assert("You can set or beat your Daily best even if you crash before 300m." in daily_help)
 assert("Reach 300m to clear it. Your first clear starts day 1 of your streak." in daily_help)
 assert("On a first-clear attempt, HALFWAY TO YOUR FIRST CLEAR appears at 150m." in daily_help)
 assert("Finish the old route after midnight and the clear counts for the new day. Your next run uses the new route." in daily_help)
 assert("Missed a day? Your next clear starts a new streak at day 1." in daily_help)
 assert("MISSION: gather six mochi (jump low blocks) to open Frost Crossing - the sixth shifts the sky to the crossing and starts an 18s countdown. Slide under arches and jump low blocks until it ends and the Guardian wakes." in mode_tips[-1])
 assert("The third pickup shows 3 MORE MOCHI TO OPEN THE CROSSING." in mode_tips[-1])
 assert("Halfway through Frost Crossing, look for HALFWAY TO THE GUARDIAN." in mode_tips[-1])
 assert("REPLAY MISSION follows a clear; RETRY MISSION follows a defeat. Both start at the mochi phase." in mode_tips[-1])
 assert("Before today’s clear, RETRY DAILY repeats the route. If an uncleared run ends after the route changes, START TODAY'S DAILY opens the new route." in daily_help)
 assert("While paused, tap TURN SOUND ON or TURN SOUND OFF to change audio." in help.SECTIONS[1][1])
 assert("Tap RESTART RUN or DISCARD RUN & GO TO MENU to open a confirmation. Confirm with DISCARD & RESTART? or DISCARD & EXIT TO MENU? Tap KEEP RUN to resume instead." in help.SECTIONS[1][1])
 assert(guardian_steps[7] == "STORY ENDING: Stay until Starlight ends to see the Reunion. Leaving or restarting skips the Reunion in this attempt. If you opened a restart or exit prompt, choose KEEP RUN.")
 var text=""
 for section in help.SECTIONS:text+=section[0]+section[1]
 for required in ["A / D","Space","Down arrow or S","F during Guardian","P or Escape","press M when no popup is open","press R on a results card","Switching away pauses a live run","Swipe left / right","FIRE stays visible","set Button position to left or right","Tap PAUSE, then RESUME to continue.","RUSH fast","250m and 10 treats","Clear it on consecutive days to build a streak.","REPLAY DAILY runs today’s route again after a clear.","not bridge pieces","current level again","not a restorable journey save","FINISH LINING UP means you are still moving into position.","After two hits in one opening, WAIT FOR OPENING","BOLT AIM marks the lane to avoid","it covers every lane","When a tall obstacle nears, switch lanes"]:assert(required in text)
 for paused in [false,true]:
  if paused:
   g.start_level();g.toggle_pause()
   assert(g.sound_button.is_visible_in_tree() and g.sound_button.text in ["TURN SOUND ON", "TURN SOUND OFF"])
  var state=[g.level,g.pieces.duplicate(),g.options.duplicate(true),g.stats.duplicate(true),g.elapsed,g.running,g.paused]
  var before=g.overlay_root.get_child_count()
  g.options_button.grab_focus();g.open_settings();await process_frame
  var settings=g.popup_stack.back();var button: Button
  for child in settings.get_child(0).get_child(0).get_children():
   if child is Button and child.text=="HOW TO PLAY": button=child;break
  assert(button!=null);button.grab_focus();button.pressed.emit();await process_frame
  var popup=g.popup_stack.back();var list=popup.get_child(0).get_child(0)
  assert(list.get_child(0).text=="HOW TO PLAY" and list.get_child(1).text=="BACK TO SETTINGS" and list.get_child(1).has_focus())
  # C1940: the jump list sits at index 2, so the sections start one child later.
  assert(list.get_child(2) is OptionButton and list.get_child(2).get_item_count() == help.SECTIONS.size() + 1)
  for i in range(help.SECTIONS.size()):
   assert(list.get_child(3 + 2 * i).get_theme_color("font_color") == help.HUD_THEME.GOLD)
   assert(list.get_child(4 + 2 * i).get_theme_color("font_color") != help.HUD_THEME.GOLD)
  var jump := list.get_child(2) as OptionButton
  assert(jump.get_item_text(7) == "DAILY RITUAL")
  jump.item_selected.emit(7)
  await process_frame
  assert(list.get_child(15).has_focus() and jump.selected == 0)
  assert(g.popup_stack.size()==2 and button.focus_mode==Control.FOCUS_NONE)
  var connections=g.get_viewport().size_changed.get_connections().size()
  for size in [Vector2i(390,844),Vector2i(320,568),Vector2i(844,390),Vector2i(1280,720),Vector2i(390,844)]:
   root.size=size;await process_frame;await process_frame
   var rect=popup.get_global_rect();var bounds=g.get_viewport().get_visible_rect()
   assert(rect.position.x>=0 and rect.position.y>=0 and rect.end.x<=bounds.end.x+.1 and rect.end.y<=bounds.end.y+.1)
  for key in [KEY_P,KEY_M,KEY_LEFT,KEY_SPACE]:
   var e=InputEventKey.new();e.keycode=key;e.pressed=true;g._unhandled_key_input(e)
  assert([g.level,g.pieces,g.options,g.stats,g.elapsed,g.running,g.paused]==state)
  assert(list.get_child(-1).text=="BACK TO SETTINGS");list.get_child(-1).pressed.emit();await process_frame;await process_frame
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
 assert(g.LEVEL_NAMES[2] in g.mode_select.get_item_text(0))
 g.return_menu()
 assert("Resume Level 3 of 6: Cinnamon Grove.\n2 of 5 bridge pieces saved." in g.message.text)
 # C2084: the resume card also names what the chapter asks for.
 assert("Survive 26s, then help the firefly." in g.message.text, g.message.text)
 for case in [[1, 25, "lift the lantern"], [2, 26, "help the firefly"], [3, 27, "meet the turtle"], [4, 28, "offer a mochi"]]:
  assert(g.chapter_goal_text(case[0]) == "Survive %ds, then %s." % [case[1], case[2]])
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.return_menu()
 assert("Resume Level 6 of 6: Guanghan Palace.\n5 of 5 bridge pieces saved." in g.message.text)
 assert("Calm the Guardian to reunite the moons." in g.message.text, g.message.text)
 g.level = 2
 g.pieces = g.PIECES.slice(0, 2)
 g.return_menu()
 var menu_default: String = g.message.text
 var mission_index: int = g.mode_names.find("mission")
 g.mode_select.select(mission_index)
 g.mode_select.item_selected.emit(mission_index)
 assert(g.action.text == "START MISSION" and g.opening_card.visible)
 g.options.buttons = false
 g.return_menu()
 assert("Gather 6 mochi to open Frost Crossing.\nLow block: swipe up. Arch: swipe down.\nSurvive 18s to face the Guardian." in g.message.text)
 g.open_settings()
 var mission_settings = g.overlay_root.get_child(-1).get_child(0).get_child(0)
 var movement: CheckButton
 for child in mission_settings.get_children():
  if child is CheckButton and child.text == "Movement buttons": movement = child
 assert(movement != null)
 var movement_hint: Label = mission_settings.get_child(movement.get_index() + 1)
 assert("swipes and keys still work" in movement_hint.text and "tap FIRE or press F" in movement_hint.text)
 var swipe_picker: OptionButton
 for child in mission_settings.get_children():
  if child is OptionButton and child.get_item_text(0) == "Lane change: short swipe": swipe_picker = child
 assert(swipe_picker != null)
 var swipe_hint: Label = mission_settings.get_child(swipe_picker.get_index() + 1)
 assert("Short: less finger travel. Long: fewer accidental lane changes." in swipe_hint.text)
 assert("Lift your finger after one lane. Jump and slide swipes stay the same." in swipe_hint.text)
 movement.button_pressed = true
 assert("Gather 6 mochi to open Frost Crossing.\nLow block: JUMP. Arch: SLIDE.\nSurvive 18s to face the Guardian." in g.message.text)
 movement.button_pressed = false
 assert("Low block: swipe up. Arch: swipe down." in g.message.text)
 mission_settings.get_child(1).pressed.emit()
 await process_frame
 g.return_menu()
 assert("Survive 18s to face the Guardian." in g.message.text)
 g.mode_select.select(0)
 g.mode_select.item_selected.emit(0)
 assert(g.message.text == menu_default and g.action.text == "RESUME JOURNEY")
 for endless in [["easy", "CHILL", "gentle"], ["normal", "CLASSIC", "standard"], ["hard", "RUSH", "fast"]]:
  var idx: int = g.mode_names.find(endless[0])
  g.mode_select.select(idx)
  g.mode_select.item_selected.emit(idx)
  assert(g.action.text == "START " + endless[1])
  assert("Gold: 250m + 10 treats in one run.\n%s pace. One unshielded hit ends it.\nGrab a mint bubble to block one hit.\nClose dodges earn +15." % endless[2].capitalize() in g.message.text)
 var chase_index: int = g.mode_names.find("chase")
 g.mode_select.select(chase_index)
 g.mode_select.item_selected.emit(chase_index)
 assert(g.action.text == "START CHASE" and "Treats repel Shadow. It gains 1.1m a second.\nEach lost heart draws it in 4.5m.\nA catch ends the run.\nGold goal: 250m and 10 treats." in g.message.text)
 assert(g.fresh_button.text == "NEW STORY JOURNEY")
 g.mode_select.select(0)
 g.mode_select.item_selected.emit(0)
 assert(g.action.text == "RESUME JOURNEY" and g.message.text == menu_default)
 g.action.pressed.emit()
 assert(g.running and g.level == 2 and g.pieces.size() == 2)
 g.return_menu()
 g.mode_select.select(chase_index)
 g.mode_select.item_selected.emit(chase_index)
 g.fresh_button.pressed.emit()
 assert(g.mode == "chase" and g.action.text == "START CHASE")
 assert(g.fresh_button.text == "ERASE STORY SAVE & RESTART?" and g.level == 2 and g.pieces.size() == 2)
 assert("Erase Story save at Cinnamon Grove?\nLose 2 pieces. Restart in Neon Meadow.\nCancel: Esc, B / Circle, or switch modes." in g.message.text)
 g.load_checkpoint()
 assert(g.level == 2 and g.pieces.size() == 2)
 var east := InputEventJoypadButton.new()
 east.button_index = JOY_BUTTON_B
 east.pressed = true
 root.push_input(east)
 assert(not g.running and g.fresh_button.text == "NEW STORY JOURNEY" and g.action.has_focus())
 assert("Erase Story save" not in g.message.text and g.mode == "chase")
 g.fresh_button.pressed.emit()
 g.open_settings()
 root.push_input(east)
 await process_frame
 assert(g.popup_stack.is_empty() and g.fresh_button.text == "ERASE STORY SAVE & RESTART?")
 var escape := InputEventKey.new()
 escape.keycode = KEY_ESCAPE
 escape.pressed = true
 root.push_input(escape)
 assert(not g.running and g.fresh_button.text == "NEW STORY JOURNEY" and g.action.has_focus())
 g.load_checkpoint()
 assert(g.level == 2 and g.pieces.size() == 2)
 g.fresh_button.pressed.emit()
 var daily_index: int = g.mode_names.find("daily")
 g.mode_select.select(daily_index)
 g.mode_select.item_selected.emit(daily_index)
 assert(g.fresh_button.text == "NEW STORY JOURNEY", "switching modes must disarm the Story reset")
 assert("Erase Story save" not in g.message.text and "Reach 300m" in g.message.text)
 g.fresh_button.pressed.emit()
 assert(not g.running and g.mode == "daily" and g.fresh_button.text == "ERASE STORY SAVE & RESTART?")
 g.load_checkpoint()
 assert(g.level == 2 and g.pieces.size() == 2, "the reset needs a fresh confirmation after the switch")
 g.fresh_button.pressed.emit()
 assert(g.running and g.mode == "story" and g.level == 0 and g.pieces.is_empty())
 g.load_checkpoint()
 assert(g.level == 0 and g.pieces.is_empty())
 g.queue_free();await process_frame
 print("PASS read-only control/save guidance, Settings path, nested menu/pause focus, resize, close/reopen and no state changes")
 quit()
