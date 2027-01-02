extends SceneTree
# C2400ds: on a device with no keyboard, every control hint drops its keys - and
# that includes the arrow glyphs, which ten hints still carried ("Swipe right/→
# to center", "Side swipe/← → or swipe up", "SWIPE/← → UNDER STARS"). The pause
# card rebuilt from the Settings toggle follows the same rule as the card that
# opens on pause.
func _init():call_deferred('run')
func find_check(node: Node, label: String) -> CheckButton:
 if node is CheckButton and node.text == label: return node
 for child in node.get_children():
  var hit := find_check(child, label)
  if hit != null: return hit
 return null
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.options.sound=false;g.options.motion=false;g.options.buttons=true;g.touch_hints_override=1
 # The transform itself: no arrow glyph, no key name, no empty parentheses left.
 for pair in [
  ["SWIPE/\u2190 \u2192 UNDER STARS \u00b7 SAFE TO MISS","SWIPE UNDER STARS \u00b7 SAFE TO MISS"],
  ["Swipe right/\u2192 to center","Swipe right to center"],
  ["Swipe left/\u2190 to center","Swipe left to center"],
  ["Bee swarm: swipe sideways/\u2190 \u2192. No jump.","Bee swarm: swipe sideways. No jump."],
  ["swipe left/right or \u2190/\u2192","swipe left/right"],
  ["LEFT/RIGHT (\u2190 \u2192)","LEFT/RIGHT"],
  ["RIGHT/\u2192 to center","RIGHT to center"],
  ["Bolt aims center. As it nears:\nSide swipe/\u2190 \u2192 or swipe up/Space.","Bolt aims center. As it nears:\nSide swipe or swipe up."],
  ["Low blocks: JUMP or Space.","Low blocks: JUMP."],
  ["Swipe up or Space as it nears.","Swipe up as it nears."],
  ["Shield open: lined up. Tap FIRE or press F.","Shield open: lined up. Tap FIRE."],
  ["Then tap FIRE or press F.","Then tap FIRE."],
  ["Dodge bolts. Jump rings. Tap FIRE or press F when the shield opens.","Dodge bolts. Jump rings. Tap FIRE when the shield opens."],
 ]:
  assert(g.touch_hint_text(pair[0],true)==pair[1],'%s -> %s' % [pair[0],g.touch_hint_text(pair[0],true)])
 # A desktop keeps every key it has.
 assert(g.touch_hint_text("Swipe right/\u2192 to center",false)=="Swipe right/\u2192 to center")
 assert(g.touch_hint_text("Low blocks: JUMP or Space.",false)=="Low blocks: JUMP or Space.")
 # The pause card rebuilt by the Settings toggle names only the pad.
 g.mode='mission';g.start_level();g.mission_phase=0;g.mission_cores=2;g.toggle_pause()
 assert(not g.message.text.contains('Space'),'the card that opens on pause: %s' % g.message.text)
 g.open_settings();await process_frame
 var toggle:=find_check(g.popup_stack.back(),'Movement buttons')
 assert(toggle!=null,'settings toggle present')
 toggle.button_pressed=false;await process_frame
 assert(g.message.text.contains('swipe up'),'rebuilt card follows the new scheme: %s' % g.message.text)
 assert(not g.message.text.contains('Space'),'rebuilt card names only the pad: %s' % g.message.text)
 g.queue_free();await process_frame
 # The guardian pause card, same path.
 g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 g.options.sound=false;g.options.motion=false;g.options.buttons=true;g.touch_hints_override=1
 g.mode='story';g.level=5;g.pieces=g.PIECES.slice(0,5);g.start_level();g.toggle_pause()
 g.open_settings();await process_frame
 var toggle2:=find_check(g.popup_stack.back(),'Movement buttons')
 assert(toggle2!=null)
 toggle2.button_pressed=false;await process_frame
 assert(not g.message.text.contains('Space') and not g.message.text.contains('\u2190') and not g.message.text.contains('\u2192'),'guardian card names only the pad: %s' % g.message.text)
 g.queue_free();await process_frame
 print('TOUCH_HINT_GLYPHS_PASS arrow hints drop their keys on touch and keep them on desktop, and a pause card rebuilt from Settings follows the same rule');quit()
