extends SceneTree
# C2400du: a standing guard for the wording class fixed in C2400ds and C2400dt.
# Reads main.gd as text, pulls every string literal that names a keyboard control,
# runs each through touch_hint_text and asserts nothing keeps a key name on a
# device with no keyboard. A new hint that forgets the transform fails here instead
# of shipping to a phone.
func _init():call_deferred('run')
# The one literal allowed to keep its keys: C2400bs replaces it at the call site
# with a touch-only cancel line, so the literal itself never reaches a phone.
const DESKTOP_ONLY := ["Cancel: Esc, B / Circle, or switch modes."]
const TOKENS := ["Space", "press F", "Esc", "Down key", "\u2190", "\u2192", "Left/Right"]
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 var text := FileAccess.get_file_as_string("res://scripts/main.gd")
 assert(not text.is_empty(),'main.gd readable')
 var rx := RegEx.new()
 rx.compile('"((?:[^"\\\\]|\\\\.)*)"')
 var candidates := 0
 var leaks: Array = []
 for m in rx.search_all(text):
  var lit: String = m.get_string(1)
  if lit.length() < 4: continue
  if lit.begins_with("res://") or lit.contains(".png") or lit.contains(".gd") or lit.contains(".svg") or lit.contains(".cfg"): continue
  var has_token := false
  for t in TOKENS:
   if lit.contains(t): has_token = true
  if not has_token: continue
  candidates += 1
  var out: String = g.touch_hint_text(lit, true)
  for t in TOKENS:
   if out.contains(t) and not DESKTOP_ONLY.has(lit):
    leaks.append("%s -> %s" % [lit.replace("\n", " / "), out.replace("\n", " / ")])
    break
 assert(candidates >= 90,'the audit must actually find the key-bearing hints (found %d)' % candidates)
 assert(leaks.is_empty(),'hints still naming a key on a phone: %s' % str(leaks))
 # The transform must not touch desktop wording.
 assert(g.touch_hint_text("Shield open: lined up. Tap FIRE or press F.",false)=="Shield open: lined up. Tap FIRE or press F.")
 assert(g.touch_hint_text("Swipe right/\u2192 to center",false)=="Swipe right/\u2192 to center")
 g.queue_free();await process_frame
 print('TOUCH_KEY_AUDIT_PASS %d key-bearing literals in main.gd, none keeps a key name on a device with no keyboard' % candidates);quit()
