extends RefCounted
# Read-only reference. Keep these mappings aligned with main.gd input handlers.
const HUD_THEME = preload("res://scripts/visuals/hud_theme.gd")
const SECTIONS = [
 ["KEYBOARD", "Move: Left / Right arrows or A / D.\nJump: Space, Up arrow or W. Press just before landing to jump again as you touch down.\nSlide: Down arrow or S in Story, Chase and Mission.\nFire moonlight: F during Guardian fights.\nPause / resume: P or Escape.\nIn a popup, Escape closes it without resuming the run.\nSound on / off: M.\nSwitching away pauses a live run. Resume when you return."],
 ["TOUCH", "Swipe left / right to change lanes, up to jump, down to slide. Slide works in Story, Chase and Mission. Swipe up just before landing to jump again as you touch down.\nWith Tap to jump on, tap the open play area to jump. Turn it off in Settings to avoid stray jumps. Swipe up still works.\nTurn off Movement buttons in Settings to hide them without disabling swipes. FIRE stays visible during Guardian fights.\nFor easier reach, set Touch buttons to Left or Right. For taller buttons, turn on Larger touch buttons.\nLane change in Settings: choose short swipe for less finger travel, or long swipe if you change lanes by accident. One long drag can move you two lanes. For one lane, lift your finger after the move.\nTap PAUSE, then RESUME to continue. While paused, tap TURN SOUND ON or TURN SOUND OFF to change audio.\nChanged your mind about restarting or leaving? Tap KEEP RUN to resume. To end the attempt, confirm DISCARD & RESTART? or DISCARD & EXIT TO MENU?"],
 ["STORY", "Gather six dew drops on Earth in the Meadow. Silver Dunes is on the Silver Moon, Cinnamon Grove on the Cinnamon Moon, and Storm Sea on the Storm Moon. Every chapter shows its progress and calls out the halfway point. Treats add score; they are not bridge pieces.\nCollect all five bridge pieces in order. Help the firefly, greet the turtle and offer the shadow a treat.\nSTORM SEA EXIT: after the Tide Pearl, jump waves and slide under arches to cross."],
 ["STORY SAVES", "CHECKPOINTS: finish a level to save your progress. In the same browser profile, choose Story. The mode picker shows your saved chapter. Select RESUME JOURNEY to start that chapter.\nRETRY: start the current level again, not where you fell. Bridge pieces from earlier levels are kept.\nEXIT TO MENU: your current attempt ends, but your last Story checkpoint is kept.\nNEW JOURNEY: tap again at ERASE SAVE & RESTART? to delete your checkpoint and start over in the Meadow.\nBACKUPS: clearing browser data can remove saves. In THIS BROWSER STATS, EXPORT JSON and EXPORT CSV save stats, not a restorable journey save. If you see SAVE WARNING, use OPEN THIS BROWSER STATS before leaving to export your records."],
 ["MODES AND GOALS", "CHILL, CLASSIC and RUSH are endless score runs: CHILL gentle, CLASSIC standard, RUSH fast. An unshielded hit ends the run in all three.\nMAGNET (also in Chase): catch three treats, less than 4 seconds apart. CHAIN shows how long you have to catch the next treat. When the magnet starts pulling in treats, MAGNET counts down to its end. While the magnet is active, another chain earns bonus points without refilling its timer.\nSHIELD: collect the mint bubble to block one hit. SHIELD HELD means you already had one, so the pickup did not add a second charge.\nCHASE: the Shadow number shows the gap in meters. It shrinks even when you avoid every hit. Grab treats to push the shadow back before TOO CLOSE! appears. Hits pull it closer. If it catches up, the run ends even if you have hearts left.\nGOLD ACCENTS: reach 250m and 10 treats in one CHILL, CLASSIC, RUSH or CHASE run. The gold look turns on when first unlocked. Toggle it under Gold accents in Settings. It only changes how your runner looks.\nMISSION: gather six mochi (jump low blocks), survive the frost moon (slide under arches, jump low blocks), then face the guardian. Notices mark both halfway points. RETRY MISSION starts over at the mochi phase.\nDAILY: the route changes at local midnight. Reach 300m to clear it. One hit ends the run unless you have a shield. Before your first clear, RETRY DAILY starts the same route again until midnight. Clear it on consecutive days to build a streak. After a clear, REPLAY DAILY runs the same route without adding to your streak. You can still improve your best Daily score. A notice marks halfway."],
 ["READ THE TRACK", "Use Show lane dividers in Settings if it is hard to tell where one lane ends and the next begins.\nLook for JUMP, SLIDE or DODGE on approaching obstacles.\nJUMP: go over low obstacles. For a jump-clear bonus, stay above the block in its lane until it passes.\nSLIDE: go under arches. LIMBO! confirms a clean slide without adding points.\nDODGE: change lanes to avoid tall obstacles. They are too tall to jump over. In Chill, Classic, Rush and Chase, a close dodge on the ground can earn a near-miss bonus. The x-count is a streak, not a score multiplier.\nGold checkered tape marks your best distance in Chill, Classic, Rush and Daily. It is safe to cross.\nA hit notice names what hit you.\nIn the Shadow Comet, treats push the shadow back and hits bring it closer. If it catches you, retry the checkpoint.
In Chase and the Shadow Comet, the star bridge cracks before it falls. With sound on, you hear a short crack too. Wait for the drop, then jump: the gap spans all three lanes."],
 ["VISUAL COMFORT", "In Settings, choose Motion: reduced to turn off camera shake and score count-up. Fewer visual effects also turns both off. In either case, the low-heart warning stays red without pulsing. In the browser, Motion: system preference follows your device’s reduced-motion setting.\nIf white stats are hard to read during a run, try Yellow run stats text in Settings.\nIf stats take up too much space, try Smaller run stats text.\nFor a simpler sky, turn off Show moons and sky stars in Settings.\nTry Colorblind-friendly hazard colors in Settings. JUMP, SLIDE and DODGE labels stay the same in either palette.\nTurn off Run-start hints in Settings to dismiss the opening tip faster. Mid-run notices still show."],
 ["GUARDIAN FIGHTS", "SHIELD: line up with the Guardian while the shield is closed. Press F or tap FIRE when the shield opens. Land up to two hits per opening. In Mission, LINE UP names the lane. FIRE NOW means take the shot.\nSTORY: the Eclipse Key breaks one Guardian light before the fight.\nAIMED BOLT: in Story, BOLT AIM marks the lane to avoid. STAY CLEAR means you are already out of that lane. If you stay in its path, jump as the bolt reaches you.\nECLIPSE RING: it covers every lane. When you see WAIT FOR THE RING, THEN JUMP, stay grounded. Jump when the ring reaches you.\nAFTER THE FIGHT: CATCH THE STARLIGHT starts a safe bonus round. Change lanes to catch stars for bonus points. Missing stars is safe."],
]
static func open(game):
 var list = game.popup_frame("HOW TO PLAY")
 var panel = list.get_parent().get_parent() as PanelContainer
 list.get_child(1).text = "BACK TO SETTINGS"
 for section in SECTIONS:
  var heading = Label.new()
  heading.text = section[0]
  heading.add_theme_font_size_override("font_size",18)
  list.add_child(heading)
  var body = Label.new()
  body.text = section[1]
  body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
  body.add_theme_font_size_override("font_size",15)
  list.add_child(body)
 var close = Button.new()
 close.text = "DONE - CLOSE HELP"
 close.custom_minimum_size.y = 44
 close.pressed.connect(func(): panel.queue_free())
 list.add_child(close)
 HUD_THEME.style_popup(list)
 for i in range(2, 2 + 2 * SECTIONS.size(), 2):
  list.get_child(i).add_theme_color_override("font_color", HUD_THEME.GOLD)
 list.get_child(1).grab_focus()
 return list
