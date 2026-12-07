extends SceneTree
# Step 70 probe (per-size run): opening_card and reunion_card arrange facts as JSON.
var g
func run():
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 await process_frame
 var d = get_root().get_visible_rect().size
 var out = {"w": d.x, "h": d.y}
 g.opening_card.show()
 for i in range(3): await process_frame
 g.adapt_layout()
 var c = g.opening_card
 var ribbon = c.get_node("FestivalRibbon")
 out["oc"] = {"cx": c.position.x, "cy": c.position.y, "cw": c.size.x, "ch": c.size.y,
  "ribbon": ribbon.text, "mx": g.message.position.x, "my": g.message.position.y,
  "mw": g.message.size.x, "mh": g.message.size.y,
  "px": g.panel.position.x, "py": g.panel.position.y, "pvis": g.panel.visible}
 g.opening_card.hide()
 var RC = load("res://scripts/visuals/reunion_card.gd")
 var rc = RC.new(g)
 g.overlay_root.add_child(rc)
 rc.show()
 for i in range(3): await process_frame
 rc.arrange()
 out["rc"] = {"tx": rc.title.position.x, "ty": rc.title.position.y, "tw": rc.title.size.x, "th": rc.title.size.y,
  "px": rc.picture.position.x, "py": rc.picture.position.y, "pw": rc.picture.size.x, "ph": rc.picture.size.y,
  "wx": rc.words.position.x, "wy": rc.words.position.y, "ww": rc.words.size.x, "wh": rc.words.size.y,
  "ax": rc.actions.position.x, "ay": rc.actions.position.y, "aw": rc.actions.size.x}
 print("CARDJSON " + JSON.stringify(out))
 quit(0)
func _init(): call_deferred("run")
