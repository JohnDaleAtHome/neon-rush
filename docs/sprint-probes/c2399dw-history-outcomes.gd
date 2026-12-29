extends SceneTree
# C2399dw: what the RUN HISTORY sheet actually prints for the stored outcome
# tokens. Seeds one row per outcome the game writes and prints the row lines it
# renders, then saves a shot of the sheet at the current window size.
func _init(): call_deferred("run")
var g
func find_button(node: Node, label: String) -> Button:
 if node is Button and node.text == label: return node
 for c in node.get_children():
  var b = find_button(c, label)
  if b != null: return b
 return null
func collect(node: Node, out: Array):
 if node is Label: out.append(node.text)
 for c in node.get_children(): collect(c, out)
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(14): await process_frame
 g.options.sound = false; g.options.motion = false
 g.history = [
  {"mode":"story","level":1,"score":382,"distance":191,"treats":0,"seconds":27,"completed_at":"2026-12-29T09:10:00","outcome":"level complete"},
  {"mode":"story","level":2,"score":290,"distance":150,"treats":2,"seconds":22,"completed_at":"2026-12-29T09:05:00","outcome":"discarded"},
  {"mode":"story","level":6,"score":640,"distance":239,"treats":0,"seconds":51,"completed_at":"2026-12-29T09:00:00","outcome":"reunion"},
  {"mode":"story","level":3,"score":210,"distance":120,"treats":1,"seconds":18,"completed_at":"2026-12-29T08:55:00","outcome":"checkpoint retry"},
  {"mode":"daily","score":3450,"distance":800,"treats":12,"seconds":95,"completed_at":"2026-12-29T08:50:00","outcome":"Daily replay \u00b7 CAUGHT"},
  {"mode":"normal","score":127,"distance":63,"treats":3,"seconds":12,"completed_at":"2026-12-29T08:45:00","outcome":"A tall block ended the run."},
 ]
 DirAccess.make_dir_recursive_absolute("/tmp/shots")
 g.open_stats()
 for i in range(6): await process_frame
 var jump = find_button(g, "VIEW FULL RUN HISTORY")
 print("history button found=", jump != null)
 if jump != null: jump.pressed.emit()
 for i in range(10): await process_frame
 var texts: Array = []
 collect(g, texts)
 for t in texts:
  for line in String(t).split("\n"):
   if line.begins_with("Level ") or line.begins_with("level") or line.begins_with("discard") or line.begins_with("reunion") or line.begins_with("checkpoint") or line.begins_with("Daily replay") or line.begins_with("A tall block"):
    print("ROW| ", line)
 await RenderingServer.frame_post_draw
 root.get_texture().get_image().save_png("/tmp/shots/history-outcomes.png")
 print("done")
 quit()
