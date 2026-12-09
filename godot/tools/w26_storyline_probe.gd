extends SceneTree
# Step 87 probe: story intro/outro line timing and labels.
# Intro: STORY_INTRO_LINES[level] for 6.0s at start_level (story only).
# Outro: STORY_OUTRO_LINES[level] for 5.0s at begin_unlock.
# Decay gated by running and not paused; display is lowest status priority.
var g
var fails = 0
func check(name, cond):
 print(("PASS " if cond else "FAIL ") + name)
 if not cond: fails += 1
func boot(m = "story", lvl = 0):
 if g: g.queue_free()
 g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.mode = m
 g.level = lvl
 g.pieces = []
 for i in range(lvl): g.pieces.append("Piece %d" % i)
 g.options.sound = false
 g.start_level(); g.stop_audio()
 g.hearts = 99; g.spawn_time = 9999
func drive(seconds, dt = 0.5):
 var n = int(round(seconds / dt))
 for i in range(n): g._process(dt)
func _init(): call_deferred("run")
func run():
 # S1: intro wiring per mode
 await boot("story", 0)
 check("S1 story L0 intro line", g.story_line == "Where the journey begins.")
 check("S1 intro window 6s", abs(g.story_line_time - 6.0) < 0.001)
 await boot("easy")
 check("S1 non-story has no line", g.story_line == "" and g.story_line_time == 0.0)
 # S2: decay while running and display during window
 await boot("story", 1)
 g.update_hud()
 check("S2 intro shows at start", g.status_label.text == "A desert of moonlight.")
 drive(2.0)
 g.update_hud()
 check("S2 clock decayed by run time", abs(g.story_line_time - 4.0) < 0.01)
 check("S2 line still shown mid-window", g.status_label.text == "A desert of moonlight.")
 # S3: pause freezes the clock
 g.paused = true
 drive(1.5)
 check("S3 pause freezes clock", abs(g.story_line_time - 4.0) < 0.01)
 g.paused = false
 # S4: expiry clears the line
 drive(4.5)
 g.update_hud()
 check("S4 clock expired", g.story_line_time <= 0.0)
 check("S4 status empty after window", g.status_label.text == "")
 # S5: outro line at unlock
 await boot("story", 2)
 g.begin_unlock()
 check("S5 outro line for level", g.story_line == "\"Kindness opens more doors than axes. Take the blossom.\"")
 check("S5 outro window 5s", abs(g.story_line_time - 5.0) < 0.001)
 # S6: higher-priority status overrides, then line returns
 await boot("story", 3)
 g.chain = 1
 g.update_hud()
 check("S6 chain overrides intro", g.status_label.text == "CHAIN 1 / 3")
 g.chain = 0
 g.update_hud()
 check("S6 intro returns after chain", g.status_label.text == "Where the sky meets the water.")
 # S7: L5 intro
 await boot("story", 5)
 check("S7 L5 intro line", g.story_line == "Home, at last." and abs(g.story_line_time - 6.0) < 0.001)
 # S8: constants cover all six levels
 check("S8 six intro lines", g.STORY_INTRO_LINES.size() == 6)
 check("S8 six outro lines", g.STORY_OUTRO_LINES.size() == 6)
 print("DONE fails=", fails)
 quit(1 if fails > 0 else 0)
