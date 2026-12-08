extends SceneTree
# Step 75 probe: options save/load round-trip, validation, legacy migration, apply effects.
# Mechanics under test (main.gd): validated_options accepts only bool-typed bools,
# hand/color/shape/last_mode from whitelists, swipe in {30,45,65}; sound forced off on
# load; legacy {"motion": bool} without motion_system migrates motion_system=false;
# gold_unlocked persists alongside options.json.
var g
var fails = 0
const OPATH = "user://options.json"
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func wipe():
 if FileAccess.file_exists(OPATH): DirAccess.remove_absolute(OPATH)
func fresh_instance():
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.options.sound = false
 g.stop_audio()
func _init(): call_deferred("run")
func run():
 # S1: defaults on missing file
 wipe()
 await fresh_instance()
 check("S1 defaults: hand center", g.options.hand == "center")
 check("S1 defaults: swipe 45", int(g.options.swipe) == 45)
 check("S1 defaults: shape rabbit", g.options.shape == "rabbit")
 check("S1 defaults: large off, buttons on", g.options.large == false and g.options.buttons == true)
 # S2: round-trip of changed options
 g.options.hand = "left"; g.options.color = "mint"; g.options.shape = "diamond"
 g.options.swipe = 65; g.options.large = true; g.options.contrast = true
 g.options.compact = true; g.options.guides = false; g.options.stars = false
 g.options.tap = false; g.options.banners = false; g.options.cbsafe = true
 g.options.motion = true; g.options.last_mode = "chase"
 g.gold_unlocked = true
 g.save_options()
 await fresh_instance()
 check("S2 round-trip: hand left", g.options.hand == "left")
 check("S2 round-trip: color mint", g.options.color == "mint")
 check("S2 round-trip: shape diamond", g.options.shape == "diamond")
 check("S2 round-trip: swipe 65", int(g.options.swipe) == 65)
 check("S2 round-trip: bools persist", g.options.large and g.options.contrast and g.options.compact and not g.options.guides and not g.options.stars and not g.options.tap and not g.options.banners and g.options.cbsafe)
 check("S2 round-trip: last_mode chase", g.options.last_mode == "chase")
 check("S2 round-trip: gold_unlocked persists", g.gold_unlocked == true)
 # S3: invalid values rejected
 wipe()
 var bad = {"hand":"middle","color":"blue","shape":"cube","swipe":50,"last_mode":"bogus","large":"yes","stars":1}
 var f = FileAccess.open(OPATH, FileAccess.WRITE); f.store_string(JSON.stringify(bad)); f.close()
 await fresh_instance()
 check("S3 invalid hand/color/shape rejected", g.options.hand == "center" and g.options.color == "pink" and g.options.shape == "rabbit")
 check("S3 invalid swipe rejected", int(g.options.swipe) == 45)
 check("S3 invalid last_mode rejected", g.options.last_mode == "story")
 check("S3 non-bool bools rejected", g.options.large == false and g.options.stars == true)
 # S4: legacy motion migration (motion true, no motion_system -> motion_system false)
 wipe()
 f = FileAccess.open(OPATH, FileAccess.WRITE); f.store_string(JSON.stringify({"motion":true})); f.close()
 await fresh_instance()
 check("S4 legacy motion migrates motion_system=false", g.options.motion_system == false)
 # S5: swipe whitelist boundaries
 wipe()
 f = FileAccess.open(OPATH, FileAccess.WRITE); f.store_string(JSON.stringify({"swipe":30})); f.close()
 await fresh_instance()
 check("S5 swipe 30 accepted", int(g.options.swipe) == 30)
 # S6: apply_options visual effects
 g.options.large = true; g.options.compact = true; g.options.contrast = true
 g.options.guides = false; g.options.shape = "sphere"
 g.apply_options()
 check("S6 large: controls raised and taller", g.controls.offset_top == -110 and g.controls.get_children()[0].custom_minimum_size.y == 78)
 check("S6 compact: hud font 14", g.hud.get_theme_font_size("font_size") == 14)
 check("S6 contrast: hud font color", g.hud.get_theme_color("font_color") == Color("ffffb0"))
 check("S6 guides hidden", not g.lane_guides[0].visible)
 check("S6 shape sphere swaps mesh", not g.bunny.visible and g.runner_variant.visible and g.runner_variant.mesh is SphereMesh)
 g.options.large = false; g.options.compact = false; g.options.contrast = false; g.options.shape = "rabbit"
 g.apply_options()
 check("S6 restore defaults", g.controls.offset_top == -88 and g.hud.get_theme_font_size("font_size") == 17 and g.bunny.visible)
 wipe()
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
