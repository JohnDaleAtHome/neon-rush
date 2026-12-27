extends SceneTree
# C2299 prototype (probe only, not wired into the game): an edge-anchored Shadow
# body for Shadow Comet. The shape rises from the bottom edge and grows with the
# closing gap instead of sitting at a world position, which the c2298 mockup
# showed only reads at the closest gaps. Steady under reduced motion: nothing
# here pulses. Frames captured at 8m, 4.5m and inside TOO CLOSE (4.0m) on a real
# Shadow Comet run so Vic can judge it against normal play.

class ShadowEdge extends Control:
 var gap := 99.0
 func _ready() -> void:
  mouse_filter = Control.MOUSE_FILTER_IGNORE
  set_anchors_preset(Control.PRESET_FULL_RECT)
  size = get_viewport().get_visible_rect().size
 func _draw() -> void:
  var w := size.x
  var h := size.y
  # 0 at 9m (invisible), 1 at 3m (the catch).
  var t := clampf((9.0 - gap) / 6.0, 0.0, 1.0)
  if t <= 0.0: return
  var dome_w := lerpf(w * 0.40, w * 0.92, t)
  var dome_h := lerpf(h * 0.10, h * 0.30, t)
  var alpha := lerpf(0.34, 0.86, t)
  var col := Color(0.04, 0.0, 0.09, alpha)
  var cx := w * 0.5
  var cy := h + dome_h * 0.55
  draw_set_transform(Vector2(cx, cy), 0.0, Vector2(1.0, dome_h / dome_w))
  # A dim violet rim so the body separates from the dark track instead of
  # dissolving into it.
  draw_circle(Vector2.ZERO, dome_w * 0.52, Color(0.42, 0.20, 0.62, alpha * 0.45))
  draw_circle(Vector2.ZERO, dome_w * 0.5, col)
  draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
  # Two dim glints so the shape reads as a presence, not a vignette.
  var eye_y := cy - dome_h * 0.62
  var eye_dx := dome_w * 0.12
  var glint := Color(0.62, 0.42, 0.95, alpha * 0.9)
  draw_circle(Vector2(cx - eye_dx, eye_y), maxf(2.0, dome_w * 0.012), glint)
  draw_circle(Vector2(cx + eye_dx, eye_y), maxf(2.0, dome_w * 0.012), glint)

func _init(): call_deferred("run")
func run():
 var g=load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound=false; g.options.motion=false
 g.mode="story"; g.level=4; g.start_level()
 for i in range(60*4):
  g._process(1.0/60.0)
  if not g.running: break
  g.shadow_gap = 12.0
  for e in g.entities.duplicate():
   if is_instance_valid(e) and e.get_meta("kind","") in ["low","tall","beam","bridge","bolt","shot"]:
    g.entities.erase(e); e.queue_free()
 var shape := ShadowEdge.new()
 root.add_child(shape)
 shape.size = Vector2(320, 568)
 print("SHAPE size=%s visible=%s" % [str(shape.size), str(shape.visible)])
 for gap in [8.0, 4.5, 4.0]:
  shape.gap = gap
  g.shadow_gap = gap
  shape.queue_redraw()
  for k in range(3): await process_frame
  var path := "/tmp/look/c2299-edge-%.1fm.png" % gap
  root.get_viewport().get_texture().get_image().save_png(path)
  print("EDGE gap=%.1f t=%.2f saved=%s" % [gap, clampf((8.0-gap)/5.5,0.0,1.0), path])
 quit(0)
