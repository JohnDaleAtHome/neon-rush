extends SceneTree
# C2399dk: the web tab-hidden pause. The listener itself needs a browser, but
# the decision it makes is a pure rule, so pin it here: a hidden tab pauses a
# live, unpaused run and nothing else.
func _init(): call_deferred("run")
var g
func run():
 g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(12): await process_frame
 g.options.sound = false; g.options.motion = false
 # not running: a hidden tab must not pause a menu
 g.running = false; g.paused = false
 assert(not g.hidden_tab_should_pause(true), "a hidden tab leaves the menu alone")
 assert(not g.hidden_tab_should_pause(false))
 # running and visible: nothing to do
 g.mode = "story"; g.level = 0; g.pieces = g.PIECES.duplicate()
 g.start_level(); g.stop_audio()
 for i in range(10): g._process(1.0/60.0); await process_frame
 assert(g.running and not g.paused, "the probe starts a live run")
 assert(not g.hidden_tab_should_pause(false), "a visible tab never pauses")
 assert(g.hidden_tab_should_pause(true), "a hidden tab pauses a live run")
 # already paused: do not toggle it back on
 g.toggle_pause()
 assert(g.paused, "the pause toggle works in the probe")
 assert(not g.hidden_tab_should_pause(true), "a hidden tab does not resume or double-toggle")
 # the installer is a no-op off the web build and never throws
 g.web_visibility_cb = null
 g.install_web_visibility_pause()
 assert(g.web_visibility_cb == null, "no browser listener is installed in the engine build")
 print("WEB_VISIBILITY_PAUSE failures=0")
 quit()
