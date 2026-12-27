extends SceneTree
# W8: story voice lines in the HUD, quoted from STORYLINE.md. Each story
# level opens with its tagline (intro line, first 6s) and closes with its
# spoken line during the bridge crossing (outro line, 5s). Non-story
# modes carry no story line.
func _init():call_deferred('run')
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 # Light mode: the W26 cycle 53 typewriter reveal is feel-gated, so the strip
 # shows the full line at once and this test checks WHICH line is selected,
 # not the reveal timing (reveal evidence lives in the sprint shots).
 g.options.light=true
 g.mode='story';g.level=0;g.pieces=[];g.start_level()
 g._process(1./60)
 assert(g.story_line==g.STORY_INTRO_LINES[0],'intro line set at level start')
 assert(g.story_line_time>0,'intro line timed')
 # W26 cycle 699: light mode names the run start with a GO! beat first; the
 # intro line follows once the beat ends on its own.
 assert(g.status_label.text=='GO!','status strip names the run start in light mode')
 for i in 60: g._process(1./60)
 assert(g.status_label.text==g.STORY_INTRO_LINES[0],'status strip shows the intro line after the GO beat')
 # Gameplay feedback takes priority over the story line.
 g.pickup_feedback='+50';g.pickup_feedback_time=0.9;g.update_hud()
 assert(g.status_label.text=='+50','feedback takes priority over the story line')
 g.pickup_feedback_time=0;g.update_hud()
 assert(g.status_label.text==g.STORY_INTRO_LINES[0],'story line returns after feedback')
 # The line clears after its window.
 for i in 400: g._process(1./60)
 assert(g.status_label.text!=g.STORY_INTRO_LINES[0],'intro line clears after its window')
 # The outro line shows during the bridge crossing. Clear any pickup
 # feedback the simulated play above left active - this checks line
 # selection, not feedback priority (pinned three asserts up).
 g.story_line_time=0
 g.begin_unlock()
 g._process(1./60)
 g.pickup_feedback_time=0;g.update_hud()
 assert(g.story_line==g.STORY_OUTRO_LINES[0],'outro line set at unlock')
 assert(g.status_label.text==g.STORY_OUTRO_LINES[0],'status strip shows the outro line')
 # Every story level carries its approved storyline intro line.
 for lvl in range(6):
  g.level=lvl;g.pieces=['a','a','a','a','a'] if lvl==5 else [];g.start_level()
  if lvl==0:
   var saved_buttons: bool = g.options.buttons
   for buttons_enabled in [true, false]:
    g.options.buttons = buttons_enabled
    g.start_level()
    var bees := "Bees: LEFT/RIGHT to dodge." if buttons_enabled else "Bees: swipe sideways or Left/Right."
    var bales := "Bales: JUMP/Space." if buttons_enabled else "Bales: swipe up/Space."
    assert(g.message.text == "Get 6 dew drops. " + bales + "\n" + bees + "\nHits cost hearts.", "first chapter names the jump and lane-change inputs")
   g.options.buttons = saved_buttons
   g.start_level()
  if lvl==1:
   var saved_buttons: bool = g.options.buttons
   for buttons_enabled in [true, false]:
    g.options.buttons = buttons_enabled
    g.start_level()
    var tall := "Serpents: use LEFT/RIGHT." if buttons_enabled else "Serpents: swipe sideways or Left/Right."
    var crater := "Craters: JUMP or Space." if buttons_enabled else "Craters: swipe up or Space."
    assert(g.message.text == crater + "\n" + tall, "Silver Moon names both active hazard controls")
   g.options.buttons = saved_buttons
   g.start_level()
  if lvl==2:
   var saved_buttons: bool = g.options.buttons
   for buttons_enabled in [true, false]:
    g.options.buttons = buttons_enabled
    g.start_level()
    var branches := "Branches: SLIDE or Down." if buttons_enabled else "Branches: swipe down or Down key."
    var ice := "Ice: JUMP/Space." if buttons_enabled else "Ice: swipe up or Space."
    assert(g.message.text == branches + "\n" + ice + " Help the firefly.", "Cinnamon Moon names both hazard inputs and keeps the firefly tip")
   g.options.buttons = saved_buttons
   g.start_level()
  if lvl==3:
   var saved_buttons: bool = g.options.buttons
   for buttons_enabled in [true, false]:
    g.options.buttons = buttons_enabled
    g.start_level()
    var arch := "Lightning arches: SLIDE or Down." if buttons_enabled else "Lightning arches: swipe down or Down key."
    var whirlpool := "Whirlpools: JUMP or Space." if buttons_enabled else "Whirlpools: swipe up or Space."
    assert(g.message.text == whirlpool + "\n" + arch, "Storm Moon names active controls for whirlpools and lightning arches")
   g.options.buttons = saved_buttons
   g.start_level()
  if lvl==4:
   var saved_buttons: bool = g.options.buttons
   for buttons_enabled in [true, false]:
    g.options.buttons = buttons_enabled
    g.start_level()
    var gap := "All-lane gap: JUMP/Space as bridge falls." if buttons_enabled else "All-lane gap: swipe up/Space as bridge falls."
    assert(g.message.text == "Shadow closes 1.1m a second. Treats push it back 1.4m.\nA catch ends the run.\n" + gap, "Shadow Comet explains shadow pressure and the bridge controls")
   g.options.buttons = saved_buttons
   g.start_level()
  g._process(1./60)
  assert(g.story_line==g.STORY_INTRO_LINES[lvl],'intro line level %d' % lvl)
  g.pickup_feedback_time=0;g.update_hud() # past the c699 GO! beat: this checks line selection, not timing
  assert(g.status_label.text==g.STORY_INTRO_LINES[lvl],'status strip intro level %d' % lvl)
 # Story quotes wrap inside the status strip instead of clipping at the screen edge.
 assert(g.status_label.autowrap_mode==TextServer.AUTOWRAP_WORD_SMART,'status strip wraps story lines')
 var font=g.status_label.get_theme_default_font()
 var fs=g.status_label.get_theme_default_font_size()
 var line_h=font.get_height(fs)
 for line in g.STORY_INTRO_LINES+g.STORY_OUTRO_LINES:
  var wrapped=font.get_multiline_string_size(line,HORIZONTAL_ALIGNMENT_LEFT,g.status_label.size.x,fs)
  assert(wrapped.x<=g.status_label.size.x+0.5,'story line fits strip width')
  assert(wrapped.y<=g.status_label.size.y+0.5,'wrapped story line fits strip height')
 assert(g.status_label.get_global_rect().end.x<=root.get_visible_rect().size.x,'status strip on screen')
 # With the longest outro line on screen, the strip, message and progress labels do not overlap.
 g.level=2;g.pieces=['a','a'];g.start_level();g.begin_unlock();g._process(1./60)
 g.pickup_feedback_time=0;g.update_hud() # past the c699 GO! beat so the strip holds the outro line
 var font2=g.status_label.get_theme_default_font()
 var fs2=g.status_label.get_theme_default_font_size()
 var strip_h2=font2.get_multiline_string_size(g.status_label.text,HORIZONTAL_ALIGNMENT_LEFT,g.status_label.size.x,fs2).y
 assert(strip_h2>font2.get_height(fs2)+2.0,'longest outro wraps to two lines')
 var strip_bottom=g.status_label.position.y+strip_h2
 assert(g.message.position.y>=strip_bottom,'message label below the wrapped strip')
 var msg_h=g.message.get_theme_default_font().get_multiline_string_size(g.message.text,HORIZONTAL_ALIGNMENT_LEFT,g.message.size.x,g.message.get_theme_font_size('font_size')).y
 assert(g.progress_label.position.y>=g.message.position.y+msg_h,'progress label below the message text')
 var progress_h=g.progress_label.get_theme_default_font().get_height(g.progress_label.get_theme_default_font_size())
 assert(g.chain_bar.position.y>=g.progress_label.position.y+progress_h,'story meter sits below its progress text')
 assert(is_equal_approx(g.chain_bar.position.x+90.0,g.progress_label.position.x+g.progress_label.size.x/2.0),'the full meter track is centered under the progress text')
 assert(g.story_back.get_rect().end.y>=g.chain_bar.get_rect().end.y+4.0,'objective backing covers the meter')
 # Keep the full target until the final two dew drops, then name the shortfall.
 g.mode='story';g.level=0;g.pieces=[];g.start_level()
 for target in [[3, 'DEW 3 / 6 TO LIGHT THE LAUNCH PAD'], [4, '2 MORE DEW DROPS FOR THE LAUNCH PAD'], [5, '1 DEW DROP LEFT · THEN TAKE THE VIAL']]:
  g.dew=target[0];g.update_hud()
  assert(g.progress_label.text==target[1] and g.chain_bar.visible)
 # A quick sixth pickup can carry the previous pickup cue to the story card.
 g.pickup_feedback = "ONE MORE DEW!"
 g.pickup_feedback_time = 1.6
 g.score = 382.0
 g.dew = 6
 g._process(1.0/60.0)
 assert(g.pending_advance and not g.running and g.action.text == "TAKE MOON DEW VIAL" and g.pieces.is_empty())
 # C2206: the clear card names the score the chapter earned, which the HUD
 # otherwise takes away with the card.
 assert("382 pts this chapter" in g.message.text, g.message.text)
 g.on_action();g.update_unlock(0.25)
 assert(g.unlock and g.pickup_feedback_time > 0.0)
 assert(g.status_label.text == g.STORY_OUTRO_LINES[0], "the crossing quote replaces outdated pickup feedback without touching its timer")
 # Timed chapters name their halfway point once.
 g.options.light=true;g.mode='story';g.level=1;g.pieces=g.PIECES.slice(0,1);g.start_level()
 g.elapsed=12.4;g._process(1./60)
 assert(g.pickup_feedback!='HALFWAY TO THE SILVER LANTERN','no halfway notice before the midpoint')
 g.elapsed=12.6;g._process(1./60)
 assert(g.pickup_feedback=='HALFWAY TO THE SILVER LANTERN' and g.path_half_announced,'halfway notice at the midpoint')
 g.pickup_feedback='';g.pickup_feedback_time=0.0;g._process(1./60)
 assert(g.pickup_feedback!='HALFWAY TO THE SILVER LANTERN','halfway notice fires once')
 # Each timed Story chapter counts down its last five seconds, never zero.
 for chapter in range(1, 5):
  g.level=chapter;g.pieces=g.PIECES.slice(0,chapter);g.start_level()
  var duration := float(24 + chapter)
  var piece: String = g.PIECES[chapter].to_upper()
  var next_step: String = {1: "THEN LIFT THE LANTERN", 2: "THEN HELP THE FIREFLY", 3: "THEN GREET THE TURTLE", 4: "THEN OFFER A MOCHI"}.get(chapter, piece)
  g.elapsed=duration-5.01;g.update_hud()
  assert(g.progress_label.text.begins_with("PATH TO %s:" % piece))
  g.elapsed=duration-5.0;g.update_hud()
  assert(g.progress_label.text == "SURVIVE 5s · %s" % next_step)
  g.elapsed=duration-0.01;g.update_hud()
  assert(g.progress_label.text == "SURVIVE 1s · %s" % next_step)
 g.level=1;g.pieces=g.PIECES.slice(0,1);g.start_level()
 g.elapsed=19.99;g.toggle_pause()
 assert("6s to lift the lantern" in g.message.text)
 g.on_action()
 g.elapsed=20.0;g.toggle_pause()
 assert("5s to lift the lantern · Time 20s" in g.message.text)
 g.on_action()
 g.elapsed=24.95;g.toggle_pause()
 assert("1s to lift the lantern · Time 24s" in g.message.text)
 g._process(0.2)
 assert(g.elapsed == 24.95 and g.pieces.size() == 1 and not g.pending_advance)
 g.on_action()
 g.spawn_time=999.0;g._process(0.06)
 assert(g.pending_advance and g.action.text == "LIFT SILVER LANTERN" and g.pieces.size() == 1)
 assert("Next: Cinnamon Grove · help the firefly." in g.message.text, g.message.text)
 g.level=2;g.pieces=g.PIECES.slice(0,2);g.start_level()
 g.elapsed=20.99;g.toggle_pause()
 assert("6s to help the firefly" in g.message.text)
 g.on_action()
 g.elapsed=21.0;g.toggle_pause()
 assert("5s to help the firefly · Time 21s" in g.message.text)
 g.on_action()
 g.elapsed=25.95;g.toggle_pause()
 assert("1s to help the firefly · Time 25s" in g.message.text)
 g._process(0.2)
 assert(g.elapsed == 25.95 and g.pieces.size() == 2 and not g.pending_advance)
 g.on_action()
 g.spawn_time=999.0;g._process(0.06)
 assert(g.pending_advance and g.action.text == "HELP THE FIREFLY" and g.pieces.size() == 2)
 g.level=3;g.pieces=g.PIECES.slice(0,3);g.start_level()
 g.elapsed=21.99;g.toggle_pause()
 assert("6s to meet the turtle" in g.message.text)
 g.on_action()
 g.elapsed=26.95;g.toggle_pause()
 assert("1s to meet the turtle · Time 26s" in g.message.text)
 g._process(0.2)
 assert(g.elapsed == 26.95 and g.pieces.size() == 3 and not g.pending_advance)
 g.on_action()
 g.spawn_time=999.0;g._process(0.06)
 assert(g.pending_advance and g.action.text == "SPEAK KINDLY TO THE TURTLE" and g.pieces.size() == 3)
 # Non-story modes carry no story line.
 g.mode='easy';g.start_level();g._process(1./60)
 assert(g.story_line=='' and g.story_line_time==0,'non-story modes carry no story line')
 assert(g.status_label.text!=g.STORY_INTRO_LINES[0],'no story line in non-story status strip')
 # Full motion still types the six-second intro but shows the crossing quote whole.
 g.options.light=false;g.options.motion_system=false;g.options.motion=false
 g.mode='story';g.level=0;g.pieces=[];g.start_level()
 for i in 15:g._process(1./60)
 assert(g.status_label.text.length()>0 and g.status_label.text.length()<g.story_line.length(),'full-motion intro still types in')
 g.dew=6;g.begin_unlock();g._process(1./60)
 assert(g.status_label.text==g.STORY_OUTRO_LINES[0],'full-motion crossing shows the whole quote immediately')
 print('OK')
 quit()
