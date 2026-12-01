extends SceneTree
# W23 recorded campaign run: deterministic bot recording (NOT a human
# playthrough). The skilled-profile natural-flow bot from
# test_difficulty_matrix.gd plays the full story campaign on seed 104729
# with synchronous 60Hz stepping; every 2 simulated seconds the run renders
# and saves a frame for the timelapse, and every meaningful event lands in a
# JSON log. Run: xvfb-run Godot --rendering-driver opengl3 --resolution
# 390x844 -s tools/campaign_record.gd -- <frames_dir> <log_path>
var frames_dir = "/tmp/w23_frames"
var log_path = "/tmp/w23_run.json"
var events = []
var shot = 0

func fight_step(g):
 var acts=[]
 var dodge=-1
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
  if item.position.z <= -9 or item.position.z >= 1: continue
  var il=int(item.get_meta("lane"))
  if (k=="ring" or item.get_meta("guardian_aim",false)) and g.height==0 and item.position.z > -8:
   acts.append(0)
  elif k=="bridge" and item.get_meta("collapsed") and g.height==0 and item.position.z > -0.45*g.speed:
   acts.append(0)
  elif il==g.lane:
   if k=="low" and g.height==0 and item.position.z > -0.45*g.speed: acts.append(0)
   elif k=="beam" and item.position.z > -0.45*g.speed: acts.append(2)
   elif k=="tall": dodge=(il+1)%3
 var desired=g.boss_lane
 var w=int(g.boss_clock/4.8)
 if dodge>=0 and dodge!=g.lane: acts.append(signi(dodge-g.lane))
 elif desired!=g.lane: acts.append(signi(desired-g.lane))
 elif g.lane==desired and g.last_open and g.boss_hits==0 and (w in [0,3,5] or w>=8) and g.fire_time==0 and absf(g.boss.position.x-g.player.position.x)<0.5:
  acts.append(3)
 for a in acts: g.input_action(a)

func field_step(g):
 var target=g.lane
 var nz=-100.0
 for item in g.entities:
  if item.get_meta("kind")=="orb" and item.position.z < -1 and item.position.z > nz:
   target=roundi(item.position.x/2.2)+1
   nz=item.position.z
 var acts=[]
 for item in g.entities:
  if item.get_meta("kind") not in ["orb","shield","shot"] and item.position.z > -9 and item.position.z < 1:
   var il=int(item.get_meta("lane"))
   if il==target: target=(il+1)%3
   if item.get_meta("kind")=="bridge" and item.get_meta("collapsed") and item.position.z > -0.45*g.speed: acts.append(0)
   if il==g.lane:
    if item.get_meta("kind")=="low" and item.position.z > -0.45*g.speed: acts.append(0)
    elif item.get_meta("kind")=="beam" and item.position.z > -0.45*g.speed: acts.append(2)
 if target>=0 and target!=g.lane: acts.append(signi(target-g.lane))
 for a in acts: g.input_action(a)

func attribute_hit(g) -> String:
 var best=""
 var bestz=-99.0
 for item in g.entities:
  var k=item.get_meta("kind")
  if k in ["orb","shield","shot","star"]: continue
  if int(item.get_meta("lane"))!=g.lane and k!="ring": continue
  if item.position.z > bestz and item.position.z < 2:
   bestz=item.position.z
   best=k
 return best

func snap(g, t):
 var img = root.get_viewport().get_texture().get_image()
 img.save_png("%s/f%04d.png" % [frames_dir, shot])
 shot += 1

func note(t, kind, detail):
 events.append({"t": t, "kind": kind, "detail": detail})
 print("EVENT t=", t, " ", kind, " ", detail)

func _init(): call_deferred("run")

func run():
 var args = OS.get_cmdline_user_args()
 if args.size() > 0: frames_dir = args[0]
 if args.size() > 1: log_path = args[1]
 var g = load("res://scenes/main.tscn").instantiate()
 root.add_child(g)
 for i in range(8): await process_frame
 g.set_process(false)
 g.rng.seed = 104729
 g.mode = "story"; g.level = 0; g.pieces = []
 g.options.sound = false
 g.start_level(); g.stop_audio()
 var t = 0.0
 var dt = 1.0 / 60.0
 var steps = 0
 var last_hearts = 3
 var last_level = 0
 var last_pieces = 0
 var deaths = 0
 note(0.0, "start", "story level 0, seed 104729, skilled bot")
 while steps < 30000:
  steps += 1
  var danger = attribute_hit(g)
  if not g.running:
   if g.action.text == "NEW JOURNEY": break
   if g.pending_advance:
    note(t, "advance", "level %d complete" % g.level)
    g.on_action()
   else:
    deaths += 1
    note(t, "death", "level %d by %s (death %d)" % [g.level, danger, deaths])
    if deaths > 8: break
    g.on_action()
    last_hearts = g.hearts
  elif not g.unlock or g.playable_sea_exit():
   if g.level == 5: fight_step(g)
   else: field_step(g)
   g._process(dt); t += dt
  else:
   g._process(dt); t += dt
  if g.level != last_level:
   note(t, "level", "entered level %d" % g.level)
   last_level = g.level
  if g.pieces.size() != last_pieces:
   note(t, "piece", "bridge piece %d / 5" % g.pieces.size())
   last_pieces = g.pieces.size()
  if g.hearts < last_hearts:
   note(t, "hit", "level %d by %s (hearts %d)" % [g.level, danger, g.hearts])
   last_hearts = g.hearts
  if steps % 120 == 0:
   await process_frame
   snap(g, t)
 await process_frame
 snap(g, t)
 var end = g.action.text
 note(t, "end", "final beat: %s, deaths %d, sim seconds %.1f" % [end, deaths, t])
 var f = FileAccess.open(log_path, FileAccess.WRITE)
 f.store_string(JSON.stringify({"seed": 104729, "profile": "skilled", "mode": "story", "end": end, "deaths": deaths, "sim_seconds": t, "frames": shot, "events": events}, "  "))
 f.close()
 print("DONE end=", end, " deaths=", deaths, " t=", t, " frames=", shot)
 quit()
