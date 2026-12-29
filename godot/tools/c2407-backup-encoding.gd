extends SceneTree
# C2407: the browser stats backup is written with atob(base64(utf8(json))).
# atob turns every UTF-8 byte into a code point of the same value, so a
# non-ASCII character (the Daily replay outcome's middle dot) came back doubled
# after a reload and doubled again on every later save. Measurement only; the
# regression guard is test_backup_encoding.gd.
func _init(): call_deferred("run")

func js_store(json_text: String) -> String:
 # Exactly what the shipped store does: base64 the UTF-8, then atob it.
 var raw := Marshalls.base64_to_raw(Marshalls.utf8_to_base64(json_text))
 var out := ""
 for b in raw: out += String.chr(b)
 return out

func codes(text: String) -> String:
 var parts := PackedStringArray()
 for i in range(mini(text.length(), 24)): parts.append("%02X" % text.unicode_at(i))
 return " ".join(parts)

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var outcome := "Daily replay \u00b7 CAUGHT"
 var data := {"records":{"daily":{"best":3450}},"history":[{"mode":"daily","score":3450,"distance":800,"treats":12,"seconds":95,"completed_at":"2026-12-29T09:00:00","outcome":outcome}],"totals":{"runs":1},"totals_scope":"Tracked from this engine update"}
 print("original outcome: ", outcome, "  codes: ", codes(outcome))
 var old_stored := js_store(JSON.stringify(data))
 var old_once: Variant = JSON.parse_string(old_stored)
 print("pre-fix store -> read once: ", old_once.history[0].outcome, "  codes: ", codes(old_once.history[0].outcome))
 var old_twice: Variant = JSON.parse_string(js_store(JSON.stringify(old_once)))
 print("pre-fix store -> read twice: ", old_twice.history[0].outcome, "  codes: ", codes(old_twice.history[0].outcome))
 if not g.has_method("backup_payload"):
  print("FIXED PATH ABSENT ON THIS TREE")
  quit()
  return
 var payload: String = g.backup_payload(data)
 print("fixed payload ascii only: ", payload.to_utf8_buffer().size() == payload.length())
 var fixed: Variant = JSON.parse_string(js_store(payload))
 print("fixed store -> read: ", fixed.history[0].outcome, "  exact: ", fixed.history[0].outcome == outcome)
 var legacy_once: Variant = JSON.parse_string(g.backup_repair(old_stored))
 print("legacy once-corrupted repaired: ", legacy_once.history[0].outcome, "  exact: ", legacy_once.history[0].outcome == outcome)
 var legacy_twice: Variant = JSON.parse_string(g.backup_repair(js_store(JSON.stringify(old_once))))
 print("legacy twice-corrupted repaired: ", legacy_twice.history[0].outcome, "  exact: ", legacy_twice.history[0].outcome == outcome)
 var plain := "Daily replay \u00b7 CAUGHT"
 print("genuine non-ascii untouched by repair: ", g.backup_repair(plain) == plain)
 var ascii_data := {"history":[{"mode":"normal","score":10,"outcome":"checkpoint retry"}]}
 print("ascii payload unchanged from pre-fix bytes: ", g.backup_payload(ascii_data) == JSON.stringify(ascii_data))
 var passes: bool = payload.to_utf8_buffer().size() == payload.length() and fixed.history[0].outcome == outcome and legacy_once.history[0].outcome == outcome and legacy_twice.history[0].outcome == outcome and g.backup_repair(plain) == plain and g.backup_payload(ascii_data) == JSON.stringify(ascii_data)
 print("RESULT ", "PASS" if passes else "FAIL")
 quit()
