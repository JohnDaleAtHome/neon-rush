extends SceneTree
# W8: story voice lines in the HUD, quoted from STORYLINE.md. Each story
# level opens with its tagline (intro line, first 6s) and closes with its
# spoken line during the bridge crossing (outro line, 5s). Non-story
# modes carry no story line.
func _init():call_deferred('run')
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.mode='story';g.level=0;g.pieces=[];g.start_level()
 g._process(1./60)
 assert(g.story_line==g.STORY_INTRO_LINES[0],'intro line set at level start')
 assert(g.story_line_time>0,'intro line timed')
 assert(g.status_label.text==g.STORY_INTRO_LINES[0],'status strip shows the intro line')
 # Gameplay feedback takes priority over the story line.
 g.pickup_feedback='+50';g.pickup_feedback_time=0.9;g.update_hud()
 assert(g.status_label.text=='+50','feedback takes priority over the story line')
 g.pickup_feedback_time=0;g.update_hud()
 assert(g.status_label.text==g.STORY_INTRO_LINES[0],'story line returns after feedback')
 # The line clears after its window.
 for i in 400: g._process(1./60)
 assert(g.status_label.text!=g.STORY_INTRO_LINES[0],'intro line clears after its window')
 # The outro line shows during the bridge crossing.
 g.story_line_time=0
 g.begin_unlock()
 g._process(1./60)
 assert(g.story_line==g.STORY_OUTRO_LINES[0],'outro line set at unlock')
 assert(g.status_label.text==g.STORY_OUTRO_LINES[0],'status strip shows the outro line')
 # Every story level carries its approved storyline intro line.
 for lvl in range(6):
  g.level=lvl;g.pieces=['a','a','a','a','a'] if lvl==5 else [];g.start_level()
  g._process(1./60)
  assert(g.story_line==g.STORY_INTRO_LINES[lvl],'intro line level %d' % lvl)
  assert(g.status_label.text==g.STORY_INTRO_LINES[lvl],'status strip intro level %d' % lvl)
 # Non-story modes carry no story line.
 g.mode='easy';g.start_level();g._process(1./60)
 assert(g.story_line=='' and g.story_line_time==0,'non-story modes carry no story line')
 assert(g.status_label.text!=g.STORY_INTRO_LINES[0],'no story line in non-story status strip')
 print('OK')
 quit()
