extends SceneTree
# C2407: the browser backup key is stored with atob(), which reads the UTF-8
# bytes as Latin-1 code points. A non-ASCII character (the Daily replay
# outcome's middle dot) came back doubled after a reload and doubled again on
# every later save, so the stats history showed garbled text that grew.
func _init(): call_deferred("run")

func js_store(json_text: String) -> String:
 var raw := Marshalls.base64_to_raw(Marshalls.utf8_to_base64(json_text))
 var out := ""
 for b in raw: out += String.chr(b)
 return out

func run():
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 await process_frame
 g.set_process(false)
 var outcome := "Daily replay \u00b7 CAUGHT"
 var data := {"records":{"daily":{"best":3450}},"history":[{"mode":"daily","score":3450,"distance":800,"treats":12,"seconds":95,"completed_at":"2026-12-29T09:00:00","outcome":outcome}],"totals":{"runs":1}}
 # The shipped store corrupted the value, and kept corrupting it.
 var old_once: Variant = JSON.parse_string(js_store(JSON.stringify(data)))
 assert(old_once.history[0].outcome != outcome)
 assert(JSON.parse_string(js_store(JSON.stringify(old_once))).history[0].outcome != old_once.history[0].outcome)
 # The payload is ASCII, so the same store round-trips it exactly.
 var payload: String = g.backup_payload(data)
 assert(payload.to_utf8_buffer().size() == payload.length())
 var fixed: Variant = JSON.parse_string(js_store(payload))
 assert(fixed.history[0].outcome == outcome)
 assert(fixed.history[0].completed_at == data.history[0].completed_at)
 assert(g.apply_stats_data(fixed))
 assert(g.history[0].outcome == outcome)
 # A value already saved by an earlier build is repaired on read.
 assert(JSON.parse_string(g.backup_repair(js_store(JSON.stringify(data)))).history[0].outcome == outcome)
 var twice: String = js_store(JSON.stringify(old_once))
 assert(JSON.parse_string(g.backup_repair(twice)).history[0].outcome == outcome)
 # A genuine non-ASCII string, and a save with no non-ASCII, are untouched.
 assert(g.backup_repair(outcome) == outcome)
 var ascii_data := {"history":[{"mode":"normal","score":10,"outcome":"checkpoint retry"}]}
 assert(g.backup_payload(ascii_data) == JSON.stringify(ascii_data))
 assert(g.backup_repair(JSON.stringify(ascii_data)) == JSON.stringify(ascii_data))
 # An astral character is escaped as a surrogate pair and survives.
 var emoji := {"note":"star \u2b50 and moon \ud83c\udf19"}
 var emoji_payload: String = g.backup_payload(emoji)
 assert(emoji_payload.to_utf8_buffer().size() == emoji_payload.length())
 var emoji_back: Variant = JSON.parse_string(js_store(emoji_payload))
 assert(emoji_back.note == emoji.note)
 print("PASS browser backup keeps non-ASCII exact and repairs a legacy value")
 quit()
