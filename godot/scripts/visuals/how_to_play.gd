extends RefCounted
# Read-only reference. Keep these mappings aligned with main.gd input handlers.
const HUD_THEME = preload("res://scripts/visuals/hud_theme.gd")
const SECTIONS = [
 ["KEYBOARD & CONTROLLER", "Move: Left / Right arrows or A / D.\nJump: Space, Up arrow or W. Press just before landing to jump again as you touch down.\nSlide: Down arrow or S in Story, Chase and Mission.\nFire moonlight: F during Guardian fights.\nPause / resume: P or Escape.\nController in a run: D-pad left/right moves, up jumps, down slides where available.\nYou can also tilt the left stick sideways to move one lane. Center it before moving again. The west face button (X on Xbox, Square on PlayStation) fires at the Guardian. Start/Options pauses and resumes. The RESUME button works too.\nOn a supported controller: Use the D-pad to move between menu controls and the south face button to select. In this guide, in Settings and on long pause or results cards, use the left and right shoulder buttons to page up and down. In this guide and in Settings, use the east face button to go back one menu.\nRead a long card or popup: PageUp and PageDown page it, Home and End jump to the top or bottom.\nEscape closes one popup at a time. At a restart or exit prompt, Escape or the east face button goes back to Pause without resuming. On the normal Pause card, press P or Escape to resume.\nSound on / off: press M when no popup is open, or use Sound in Settings. Low sound volume in Settings keeps music and run cues quieter without muting them.\nMusic off in Settings keeps every run cue and silences only the music.\nRetry: press R on a results card, or click the card's own button.\nSwitching away pauses a live run. It stays paused when you return."],
 ["TOUCH", "Swipe left / right to change lanes, up to jump, down to slide. Slide works in Story, Chase and Mission. Swipe up just before landing to jump again as you touch down.\nSee “more below” on a pause or results card? Drag the summary up or tap the cue to read more. The buttons stay in place.\nWith Tap to jump on, tap the open play area to jump. Turn it off in Settings to avoid stray jumps. Swipe up still works.\nTurn off Movement buttons in Settings to hide them without disabling swipes. FIRE stays visible during Guardian fights. The SLIDE pad appears only where arches can arrive: Cinnamon Grove, Storm Sea, Shadow Comet, Chase and the Mission frost crossing.\nFor easier reach, set Button position to left or right. Turn on Taller touch buttons if you want more room to tap.\nLane change in Settings: choose short swipe for less finger travel, or long swipe if you change lanes by accident. One long drag can move you two lanes. For one lane, lift your finger after the move.\nTap PAUSE, then RESUME to continue. While paused, tap TURN SOUND ON or TURN SOUND OFF to change audio.\nTap RESTART RUN or DISCARD RUN & GO TO MENU to open a confirmation. Confirm with DISCARD & RESTART? or DISCARD & EXIT TO MENU? Tap KEEP RUN to resume instead."],
 ["STORY", "Gather six dew drops in the Meadow on Earth, then choose TAKE MOON DEW VIAL. Silver Dunes is on the Silver Moon, Cinnamon Grove on the Cinnamon Moon, and Storm Sea on the Storm Moon. From Silver Dunes through Shadow Comet, survive until the timer ends. PATH TO shows your progress. SURVIVE counts down the last five seconds. Midway notices mark each route. Treats add score; they are not bridge pieces.\nCollect all five bridge pieces in order. After each timer, choose the action to start the crossing: LIFT SILVER LANTERN, HELP THE FIREFLY, SPEAK KINDLY TO THE TURTLE or OFFER A MOCHI. Crossings marked AUTO need no input.\nSTORM SEA EXIT: stay in the clear center lane to the far end. The Tide Pearl saves there. Jump waves on the left, or slide under arches on the right. To get back to center, move right from the wave lane or left from the arch lane."],
 ["STORY SAVES", "CHECKPOINTS: finish a level to save your progress. In the same browser profile, choose Story. The mode picker shows your saved chapter. Select RESUME JOURNEY to start that chapter.\nRETRY: start the current level again, not where you fell. Bridge pieces from earlier levels are kept.\nEXIT TO MENU: your attempt ends, but your last checkpoint stays saved. Finish the crossing to save the new piece.\nNEW STORY JOURNEY: tap ERASE STORY SAVE & RESTART? to delete your checkpoint and start over in the Meadow. Press Esc or the controller’s east face button to cancel. Switching modes also cancels.\nBACKUPS: clearing browser data can remove saves. In THIS BROWSER STATS, EXPORT JSON and EXPORT CSV save stats, not a restorable journey save. If you see SAVE WARNING, use OPEN THIS BROWSER STATS before leaving to export your records."],
 ["MODES AND GOALS", "CHILL, CLASSIC and RUSH are endless score runs: CHILL gentle, CLASSIC standard, RUSH fast. An unshielded hit ends the run in all three. The mode picker names each mode's record, or its pace before you have one, and the pause card repeats that pace while a run is paused. Meeting the gold goal in one of these modes adds to that mode's gold runs, shown on the results card, the picker and in THIS BROWSER STATS.\nMAGNET (Chill, Classic, Rush, Chase): catch three treats, less than 4 seconds apart. The HUD shows how many are left and the time to catch the next one. CHAIN EXPIRED means start a new chain of three. A chain that ends at two of three says SO CLOSE! CHAIN LOST. MAGNET counts down while it pulls in treats. MAGNET ENDING means it is still pulling; MAGNET FADED means the pull has stopped. If it also shows TREATS LEFT or TREAT LEFT, catch the rest before that timer runs out to start a new magnet. 1 TREAT TO +25 means the next catch scores 25 bonus points but won’t refill the magnet timer.\nSHIELD (Chill, Classic, Rush): grab a mint bubble. SHIELD UP · BLOCKS 1 HIT confirms your shield is ready. SHIELD HELD · NO EXTRA CHARGE means spare bubbles don’t stack. SHIELD USED? Grab another bubble. SHIELD + MAGNET means both are active. When the magnet fades, you still have the shield. SHIELD READY · CHAIN LOST means the shield stays, but the treat chain starts over. While a shield is held the run chip adds SHIELD 12s, counting down how long it lasts, and the status line reads SHIELD READY · BLOCKS 1 HIT.\nCHASE: the Shadow number is the gap in meters. It shrinks 1.1m a second. Hits pull the Shadow 4.5m closer; a treat pushes it back 1.4m. TREAT REPELLED SHADOW · 6.4m means a treat pushed the Shadow back: the number is the new gap, clear of the TOO CLOSE! warning. TOO CLOSE! starts at 6m, a short tone marks the moment it enters the band, and the screen starts to darken from 14m. From 14m the HUD row also counts down, like TOO CLOSE in 2.7s, so you can see the band coming before it starts. At TOO CLOSE! the HUD row names the treats that clear the band instead. Pause can show your closest gap. TOO CLOSE in is the time until the warning, not the catch. Once warned, Pause shows the treats you need to get clear. At 2.5m the Shadow catches you, even with hearts left. A mint shield blocks a hit, not the catch: inside the band the status line says TREATS REPEL SHADOW · SHIELD WON'T, so grab treats instead of counting on the shield. Hits cost a heart as well, so three hits end the run before the Shadow reaches you.\nGOLD ACCENTS: reach 250m and 10 treats in one CHILL, CLASSIC, RUSH or CHASE run. The GOLD tracker shows the distance, treats or both still needed. The gold look turns on when first unlocked. Toggle it under Gold accents in Settings. It only changes how your runner looks.\nMISSION: gather six mochi (jump low blocks) to open Frost Crossing - the sixth shifts the sky to the crossing and starts an 18s countdown. Slide under arches and jump low blocks until it ends and the Guardian wakes. The third pickup shows 3 MORE MOCHI TO OPEN THE CROSSING. Halfway through Frost Crossing, look for HALFWAY TO THE GUARDIAN. REPLAY MISSION follows a clear; RETRY MISSION follows a defeat. Both start at the mochi phase. A clear also sets your fastest clear time, kept in THIS BROWSER STATS; a clear that beats it says so on its results card."],
 ["READ THE TRACK", "Use Show lane dividers in Settings if it is hard to tell where one lane ends and the next begins.\nTHE RUN STATS CHIP names the mode and your points on top, and Chase puts your hearts there too. The row under it carries the number that mode turns on: the seconds left in a timed chapter (on the crossing to the bridge piece that row counts the crossing itself), the Guardian's opening hits in a fight, the mochi count in Mission, or your points on the Meadow and in Mission once the mochi are gathered. The rows below carry the rest of the run: the dew count on the Meadow, the distance, treats and clock in the endless modes and Daily, and the record or today's goal as the last line there.\nThe thin bar under the run stats fills with the current goal: dew on the Meadow, the chapter timer in the timed levels, the crossing on the Storm Sea exit, mochi then the Frost Crossing timer in Mission, and the distance to the 300m Daily goal. During a Guardian fight it is red while the shield is closed, green while it is open, and gold once you have used that opening. In Chill, Classic, Rush and Chase it tracks the magnet and treat-chain windows, otherwise shows Gold progress, and in Chase switches to the Shadow gap once your Gold goal is met.\nLook for JUMP, SLIDE or DODGE on approaching obstacles.\nJUMP: When a low block nears, tap JUMP, press Space, Up or W, or swipe up. Stay above it in the same lane until you see +20 JUMP CLEAR. Switching lanes avoids the block but skips the bonus. Jumping waves on the Storm Sea exit gives no jump bonus.\nSLIDE: As an arch nears, tap SLIDE, press Down or S, or swipe down. If you slid too early, slide again before the arch reaches you to stay low. A clean slide adds no points. Motion: reduced or Fewer visual effects can show a steady CLEAN SLIDE notice in the status strip instead of the moving LIMBO! pop-up.\nDODGE: When a tall obstacle nears, switch lanes. Tap LEFT or RIGHT, use the left or right arrow, or swipe sideways. Jumping won’t clear it. In Chill, Classic, Rush and Chase, passing close to a tall block while grounded can earn +15 NEAR MISS. Get another less than 4 seconds later and the streak rises (x2, x3, and so on). Each block is still worth 15 points. Losing a heart in Chase resets the streak, and that hit's notice ends with the multiplier it cost, like · x3 LOST. From x2 the score pop reads +15 x2. The pause and results cards keep your best streak, and THIS BROWSER STATS keeps each mode's best. The first time a run passes that best, the notice adds BEST YET.\nGold checkered tape marks your best distance in Chill, Classic, Rush and Daily. It only appears after you’ve saved a distance in that mode. It is safe to cross. Crossing it shows BEST DISTANCE! In Daily, a mint checkered tape marks the 300m clear goal, and the gold tape marks your saved best when it sits short of that goal.\nHEARTS (Story, Chase, Mission): If you lose a heart and keep running, the notice names the hazard and hearts left.\nSHADOW COMET: At TOO CLOSE!, grab treats to push Shadow back. The shadow creeps in 1.1m a second. Hits draw it 4.5m closer. If caught, choose RETRY CHECKPOINT to restart Shadow Comet. A treat taken while still inside TOO CLOSE says SHADOW PUSHED · 1 TREAT CLEARS IT, or 2 TREATS, naming how many more clear the band.
STAR BRIDGE (Chase and Shadow Comet): the bridge ahead is labelled BRIDGE. When it cracks the label reads WAIT, and the crack warns you to get ready. With sound on, you hear it too. Stay grounded while the bridge is cracked. When it falls the label reads JUMP: tap JUMP, press Space or swipe up. The gap spans all three lanes. GAP HIT: -1 HEART means you lost a heart."],
 ["DAILY RITUAL", "Reach 300m to clear it. Your first clear starts day 1 of your streak. One hit ends the run. On a first-clear attempt, HALFWAY TO YOUR FIRST CLEAR appears at 150m.\n\nThe route changes at local midnight. Finish the old route after midnight and the clear counts for the new day. Your next run uses the new route. Before today’s clear, RETRY DAILY repeats the route. If an uncleared run ends after the route changes, START TODAY'S DAILY opens the new route.\n\nClear it on consecutive days to build a streak. Missed a day? Your next clear starts a new streak at day 1.\n\nREPLAY DAILY runs today’s route again after a clear. A same-day replay keeps your clear and streak, even if you crash. You can set or beat your Daily best even if you crash before 300m."],
 ["RECORDS & HISTORY", "In THIS BROWSER STATS, choose VIEW FULL RUN HISTORY under RECENT RUNS. Filter by mode, then sort by score, distance, treats or time. Each mode's overall records are in the overview.\nIn RUN HISTORY, · BEST marks the run with that mode's best score. · LONGEST means longest distance, and · MOST TREATS means most treats. With Longest survival selected, · LONGEST TIME marks the longest run by time.\nThe mode picker names each mode's record too. A mode whose record is a distance, like CHASE, shows that distance.\nPausing a run and finishing one both name how the run compares with your previous run of the same mode, in points over or under. When the previous run is also your best, the best line already says it.\nEXPORT JSON saves records, totals and recent runs. EXPORT CSV saves only recent runs for a spreadsheet. Neither restores a Story save or your settings."],
 ["VISUAL COMFORT", "In Settings, choose Motion: reduced to turn off camera shake and score count-up, and to hold the runner, the scenery and the hazards still. Fewer visual effects turns the first two off and holds the scenery still as well. In either case, the low-heart warning stays red without pulsing. In the browser, Motion: system preference follows your device’s reduced-motion setting.\nIf white stats are hard to read during a run, try Yellow run stats text in Settings. If the Shadow's darkening hides the track, turn on Softer Shadow dimming: the warning still shows, at about half strength.\nIf stats take up too much space, try Smaller run stats text. It keeps the same counters. Chase, Shadow Comet and Guardian fights already use the smaller size.\nFor a simpler sky, turn off Show moons and sky stars. To keep moons but hide sky stars, leave it on and choose Fewer visual effects. Neither setting hides collectible stars in the Guardian bonus round.\nIf the JUMP, SLIDE and DODGE words are hard to read at speed, turn on Bigger action words in Settings: it makes those words larger without changing anything else. Try Colorblind-friendly hazard colors in Settings. JUMP, SLIDE and DODGE labels stay the same in either palette.\nTurn off Run-start hints in Settings to clear the opening tip sooner on your next run. Story lines and mid-run notices still show."],
 ["GUARDIAN FIGHTS", "SHIELD: in Story and Mission, LINE UP names the Guardian’s lane. LINED UP means you chose the right lane. FINISH LINING UP means you are still moving into position. Wait for FIRE NOW, then press F or tap FIRE. The shot must reach the Guardian before the shield closes. After two hits in one opening, WAIT FOR OPENING means hold fire until the shield opens again.\n\nFINAL HIT: One more hit wins the fight. If the cue says MOVE, change lanes first; fire at FIRE NOW.\n\nMISSED SHOT: Missed - lined up now means the last shot was off-lane. Try again at FIRE NOW.\n\nSTORY: the Eclipse Key breaks one Guardian light before the fight.\nAIMED BOLT: in Story, BOLT AIM marks the lane to avoid. BOLT IN means the bolt is already moving down that lane. If you see STAY CLEAR, stay out of that lane until the bolt passes. If you stay in its path, jump as the bolt reaches you.\nECLIPSE RING: it covers every lane. While it charges the status line counts it down as ECLIPSE RING CHARGING and the message reads NO SAFE LANE - stay grounded. When the notice changes to ECLIPSE RING - ALL LANES, wait for the shadow bar to reach you, then tap JUMP, press Space or swipe up.\nAFTER THE FIGHT: THE SKY CLEARS starts the bonus round. Tap LEFT or RIGHT, use the arrow keys, or swipe sideways to move under falling stars for +10 bonus points each. Missing stars is safe. Two stars caught in one pass pay together as DOUBLE CATCH! +20; three as TRIPLE CATCH! +30. Each star draws a ring on the track where it will come down, and the ring under a star in your lane is brighter and wider, so you can see which one is yours before it arrives. Look for seconds left next to THE SKY CLEARS. The countdown label changes to STARLIGHT for the final three seconds.\nSTORY ENDING: Stay until Starlight ends to see the Reunion. Leaving or restarting skips the Reunion in this attempt. If you opened a restart or exit prompt, choose KEEP RUN.\nMISSION: Let Starlight finish to see your results. If you choose END STARLIGHT & EXIT? or END STARLIGHT & RESTART?, your clear and earned bonus points still count."],
]
# C2400bk: a phone opened the reference on the keyboard section. Show the section
# for the controls in the player's hands first; SECTIONS keeps its own order so the
# text stays one source of truth and the section index tests keep their meaning.
static func display_order(touch: bool) -> Array:
 var order: Array = []
 for i in range(SECTIONS.size()): order.append(i)
 if touch:
  for i in range(SECTIONS.size()):
   if SECTIONS[i][0] == "TOUCH" and i > 0:
    order.remove_at(i)
    order.insert(0, i)
    break
 return order

static func open(game):
 var list = game.popup_frame("HOW TO PLAY", true)
 var panel = list.get_parent().get_parent() as PanelContainer
 list.get_child(1).text = "BACK TO SETTINGS"
 # C2400cx: the same device rule the in-run hints use, so the guide, the cards
 # and the hints cannot disagree about what the player is holding. In production
 # this is DisplayServer.is_touchscreen_available(); the override exists so the
 # order can be tested on a box with no touchscreen.
 var order := display_order(game.touch_hints())
 var headings: Array[Label] = []
 var heading_focus := StyleBoxFlat.new()
 heading_focus.draw_center = false
 heading_focus.border_color = HUD_THEME.ACCENT
 heading_focus.border_width_bottom = 2
 heading_focus.set_expand_margin_all(0.0)
 for idx in order:
  var section = SECTIONS[idx]
  var heading = Label.new()
  heading.text = section[0]
  heading.add_theme_font_size_override("font_size",18)
  # A jump can focus the heading without adding headings to the Tab stops.
  heading.focus_mode = Control.FOCUS_CLICK
  heading.add_theme_stylebox_override("focus", heading_focus)
  list.add_child(heading)
  headings.append(heading)
  var body = Label.new()
  body.text = section[1]
  body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
  body.add_theme_font_size_override("font_size",15)
  list.add_child(body)
 # C1942: the reference ends several screens down, and getting back to the top
 # meant scrolling the whole way. Same affordance the run history has.
 var scroll_top := list.get_parent() as ScrollContainer
 var to_top := Button.new()
 to_top.text = "BACK TO TOP"
 to_top.custom_minimum_size.y = 44
 list.add_child(to_top)
 var close = Button.new()
 close.text = "BACK TO SETTINGS"
 close.custom_minimum_size.y = 44
 close.pressed.connect(func(): panel.queue_free())
 list.add_child(close)
 # C1940: the reference runs several screens long, so finding one section meant
 # scrolling through the rest. A jump list sits under the top button and scrolls
 # straight to the chosen heading.
 var jump := OptionButton.new()
 jump.add_item("JUMP TO A SECTION")
 for idx in order:
  jump.add_item(SECTIONS[idx][0])
 jump.custom_minimum_size.y = 44
 # Help shortcuts leave the section picker alone while it is open.
 panel.set_meta("controller_page_picker", jump)
 panel.set_meta("controller_menu_back", true)
 panel.set_meta("controller_visible_page_focus", true)
 panel.set_meta("keyboard_visible_page_focus", true)
 # Return keyboard focus too; otherwise it stays on the invisible footer.
 to_top.pressed.connect(func():
  scroll_top.scroll_vertical = 0
  jump.grab_focus()
 )
 var scroll := list.get_parent() as ScrollContainer
 game.enable_popup_reading_focus(scroll)
 jump.item_selected.connect(func(index: int):
  if index <= 0 or index > headings.size(): return
  var heading := headings[index - 1]
  # C2400dj: land with a little air above the heading. Flush against the frame's
  # top edge the chosen section title reads as clipped, and the gold heading is
  # the only thing telling the player the jump worked.
  scroll.scroll_vertical = maxi(0, int(heading.position.y) - 10)
  jump.select(0)
  # Run after the dropdown closes so it cannot reclaim focus offscreen.
  heading.grab_focus.call_deferred()
 )
 list.add_child(jump)
 list.move_child(jump, 2)
 HUD_THEME.style_popup(list)
 for heading in headings:
  heading.add_theme_color_override("font_color", HUD_THEME.GOLD)
 list.get_child(1).grab_focus()
 return list
