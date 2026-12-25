extends SceneTree
# W24 portrait framing: the outer lanes must project inside the visible
# half-width at player depth across phone-portrait aspects, with the base
# 75-degree FOV preserved on landscape and desktop.
func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(6): await process_frame

 # 1. Landscape and square aspects keep the base FOV.
 assert(g.portrait_fov(16.0 / 9.0) == 75.0, "landscape 16:9 keeps base fov")
 assert(g.portrait_fov(1.0) == 75.0, "square keeps base fov")

 # 2. Portrait aspects widen the FOV just enough, capped at 95.
 var phone = g.portrait_fov(390.0 / 844.0)
 assert(phone > 78.0 and phone < 85.0, "390x844 portrait fov widens near 80, got %s" % phone)
 var narrow = g.portrait_fov(0.30)
 assert(narrow == 95.0, "extreme narrow clamps at 95, got %s" % narrow)
 assert(g.portrait_fov(0.0) == 75.0, "zero aspect falls back to base fov")

 # 3. At every phone-portrait aspect the outer lane plus mesh margin
 # (PORTRAIT_MIN_HALF_WIDTH) projects inside the visible half-width.
 for wh in [[390, 844], [360, 800], [320, 700], [430, 932]]:
  var aspect = float(wh[0]) / float(wh[1])
  var fov = g.portrait_fov(aspect)
  var half_w = g.CAMERA_PLAYER_DEPTH * tan(deg_to_rad(fov) / 2.0) * aspect
  assert(half_w >= g.PORTRAIT_MIN_HALF_WIDTH - 0.001, "half-width %s covers outer lane at %sx%s" % [half_w, wh[0], wh[1]])
  assert(g.PORTRAIT_MIN_HALF_WIDTH > 2.2 + 0.6, "margin covers outer lane 2.2 plus character mesh")

 # 4. Live camera picks the framed FOV up at the current window size.
 g._update_camera_framing()
 var vp = g.get_viewport().get_visible_rect().size
 assert(is_equal_approx(g.camera.fov, g.portrait_fov(vp.x / maxf(vp.y, 1.0))), "camera fov follows viewport aspect")

 # The old run's speed zoom must not leak through a fast Retry.
 g.set_process(false)
 g.options.sound = false
 g.options.motion_system = false
 g.options.motion = false
 g.options.light = false
 g.mode = "normal"
 g.start_level()
 g.speed = 32.0
 for i in range(60): g.update_feel(1.0 / 60.0)
 assert(g.camera.fov > g.base_fov + 3.0)
 g.hit_stop_active = true
 g.last_hit_kind = "tall"
 g.hurt()
 assert(g.action.text == "RETRY CLASSIC")
 g.on_action()
 assert(g.running and is_equal_approx(g.camera.fov, g.base_fov))
 for i in range(9): g._process(1.0 / 60.0)
 assert(g.camera.fov < g.base_fov + 0.25, "fresh run uses only its own speed zoom")
 print("W24-PORTRAIT-FRAMING-OK")
 quit(0)
