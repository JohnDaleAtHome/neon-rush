extends SceneTree
# W20 stats in play: personal bests surfaced during runs.
# Covers the in-run NEW BEST flash (once, only with a prior best), the
# enriched HUD best line (score + distance), and the completion marker.
func _init(): call_deferred("run")

func run():
 var g = load("res://scenes/main.tscn").instantiate(); root.add_child(g)
 for i in range(6): await process_frame

 # 1. in-run flash: fires once, only when a prior best exists
 g.stats["daily"] = {"best": 100, "distance": 380, "treats": 0, "seconds": 0, "runs": 3}
 g.mode = "daily"
 g.start_level()
 g.running = true
 assert(g.run_best_at_start == 100, "best captured at run start: %d" % g.run_best_at_start)
 assert(not g.new_best_announced, "not announced at run start")
 g.score = 50
 g.check_new_best()
 assert(not g.new_best_announced and g.pickup_feedback != "NEW BEST!", "no flash below the best")
 g.score = 100.75
 assert(not g.check_new_best() and not g.new_best_announced, "a fractional lead still ties the displayed best")
 g.score = 101.0
 assert(g.check_new_best())
 assert(g.new_best_announced and g.pickup_feedback == "NEW BEST!", "flash fires at the first displayed point over the best")
 # the status panel fits its content: the strip gets its own backing and
 # story_back starts at the message/progress lines, not at the strip
 g.update_hud()
 assert(g.status_back.visible, "strip has its own fitted backing")
 assert(g.status_back.size.y < 40.0, "strip backing hugs one line: %s" % g.status_back.size.y)
 if g.story_back.visible:
  var strip_bottom = g.status_back.position.y + g.status_back.size.y
  assert(g.story_back.position.y >= strip_bottom - 1.0, "story_back starts below the strip backing: story %s strip bottom %s" % [g.story_back.position.y, strip_bottom])
 g.pickup_feedback = ""
 g.score = 200
 g.check_new_best()
 assert(g.pickup_feedback != "NEW BEST!", "flash fires only once per run")

 # first-ever run: no stored best, no flash
 g.mode = "chase"
 g.stats.erase("chase")
 var opening_buttons: bool = g.options.buttons
 for buttons_enabled in [true, false]:
  g.options.buttons = buttons_enabled
  g.start_level()
  # The Chase opener keeps the two hazards that need special inputs clear
  # without repeating the full guide on top of the track.
  var hazard_hint := "Arch: SLIDE/Down · Gap: JUMP/Space." if buttons_enabled else "Arch: swipe down · Gap: swipe up."
  assert(g.message.text == "Treats repel Shadow. Don't get caught.\n" + hazard_hint)
  var opening_text_h: float = g.message.get_theme_default_font().get_multiline_string_size(g.message.text, HORIZONTAL_ALIGNMENT_LEFT, g.message.size.x, g.message.get_theme_font_size("font_size")).y
  assert(g.progress_label.position.y >= g.message.position.y + opening_text_h, "Chase goal sits below the opening tip")
 g.options.buttons = opening_buttons
 g.start_level()
 g.running = true
 assert(g.run_best_at_start == 0, "no prior best reads as 0")
 g.score = 500
 g.check_new_best()
 assert(not g.new_best_announced, "first-ever run does not flash")

 # 2. The standard HUD best line carries score and distance bests.
 g.stats["easy"] = {"best": 1240, "distance": 380, "treats": 0, "seconds": 0, "runs": 3}
 g.mode = "easy"
 g.update_hud()
 assert(g.hud.text.contains("Best 1,240 pts - 380m"), "HUD shows score and distance best: %s" % g.hud.text.replace("\n", " | "))
 # C1865: a saved score with no recorded distance keeps its unit too.
 g.stats["easy"] = {"best": 1240, "distance": 0, "treats": 0, "seconds": 0, "runs": 3}
 g.update_hud()
 assert(g.hud.text.contains("Best 1,240 pts") and not g.hud.text.contains("Best 1,240 -"), "score-only best names its unit: %s" % g.hud.text.replace("\n", " | "))
 g.stats["easy"] = {"best": 1240, "distance": 380, "treats": 0, "seconds": 0, "runs": 3}
 for count in [0, 1, 2]:
  g.collected = count
  g.update_hud()
  var counter := "%d %s" % [count, "treat" if count == 1 else "treats"]
  assert(("  %s  " % counter) in g.hud.text, "the live HUD uses the current treat count and correct noun")
  assert(g.pause_run_totals().ends_with(" · " + counter), "the pause totals match the live HUD count")
 g.collected = 0
 # Daily uses today's goal, never an all-time best from a different seed.
 g.mode = "daily"
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.update_hud()
 assert(g.hud.text.contains("Goal: reach 300m"), "yesterday's clear does not count today")
 g.stats["daily_streak"] = 1
 g.start_level()
 assert(g.message.text.begins_with("Clear again: 300m for streak day 2."))
 assert(g.hud.text.contains("300m to streak day 2") and g.stats.daily_streak == 1)
 g.stats["daily_last_date"] = g.date_days_ago(2)
 g.start_level()
 assert(not "streak day 2" in g.message.text and g.hud.text.contains("300m to streak day 1"))
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats["daily_streak"] = 7
 g.update_hud()
 assert(g.hud.text.contains("300m to streak day 8") and g.stats.daily_streak == 7)
 var active_seed: int = g.rng.seed
 for sample in [[184.2, 116], [299.9, 1]]:
  g.distance = sample[0]
  g.update_hud()
  assert("%dm to streak day 8" % sample[1] in g.hud.text and g.stats.daily_streak == 7)
 g.rng.seed = active_seed + 1
 g.update_hud()
 assert("Goal: reach 300m" in g.hud.text and not "streak day 8" in g.hud.text)
 g.rng.seed = active_seed
 g.distance = 0.0
 g.stats["daily_last_date"] = g.date_days_ago(2)
 g.update_hud()
 assert(g.hud.text.contains("300m to streak day 1") and g.stats.daily_streak == 7, "the HUD names day 1 without changing the expired record")
 for sample in [[184.2, 116], [299.9, 1]]:
  g.distance = sample[0]
  g.update_hud()
  assert("%dm to streak day 1" % sample[1] in g.hud.text)
 var restart_seed: int = g.rng.seed
 g.rng.seed = g.daily_seed() + 1
 g.update_hud()
 assert("Goal: reach 300m" in g.hud.text and not "to streak day 1" in g.hud.text)
 g.rng.seed = restart_seed
 g.distance = 0.0
 g.stats.erase("daily_last_date")
 g.update_hud()
 assert("Goal: reach 300m" in g.hud.text and not "to streak day 1" in g.hud.text)
 g.stats["daily_last_date"] = "9999-12-31"
 g.update_hud()
 assert("Goal: reach 300m" in g.hud.text and not "to streak day 1" in g.hud.text)
 g.stats.erase("daily_streak")
 g.stats.erase("daily_last_date")
 g.start_level()
 for sample in [[0.0, 300], [184.2, 116], [299.9, 1]]:
  g.distance = sample[0]
  g.update_hud()
  assert("%dm to start a streak" % sample[1] in g.hud.text)
 g.rng.seed = g.daily_seed() + 1
 g.update_hud()
 assert("Goal: reach 300m" in g.hud.text and not "to start a streak" in g.hud.text)
 g.rng.seed = g.daily_seed()
 g.distance = 0.0
 g.stats["daily_last_date"] = g.daily_date()
 g.running = true
 g.score = 75
 g.update_hud()
 assert(g.hud.text.contains("Cleared · Best 100 pts"), "the replay HUD shows the stored best outside the near-record window")
 for sample in [[274.9, true, "Best 100 pts"], [275.0, true, "26 pts to beat best"], [299.9, true, "26 pts to beat best"], [275.0, false, "Best 100 pts"]]:
  g.distance = sample[0]
  g.rng.seed = g.daily_seed() if sample[1] else g.daily_seed() + 1
  g.update_hud()
  assert(g.hud.text.contains("Cleared · " + sample[2]), "Daily replay HUD case %s: %s" % [sample, g.hud.text])
 g.distance = 0.0
 g.rng.seed = g.daily_seed()
 g.score = 76
 g.update_hud()
 assert(g.hud.text.contains("Cleared · 25 pts to beat best"))
 g.score = 100.75
 g.update_hud()
 assert(g.hud.text.contains("Cleared · 1 pt to beat best"), "the replay keeps today's clear and counts a displayed tie as one point short")
 g.score = 101
 g.update_hud()
 assert(g.hud.text.contains("Cleared · Best beaten") and int(g.stats.daily.best) == 100, "the replay names a live best without changing the saved record")
 g.stats.daily.best = 0
 g.distance = 182.0
 g.score = 0
 g.update_hud()
 assert("Cleared · Set a score" in g.hud.text, "the first-score reminder stays after the opening banner")
 g.rng.seed = g.daily_seed() + 1
 g.update_hud()
 assert(g.hud.text.ends_with("Cleared"), "a stale route does not get the first-score goal")
 g.rng.seed = g.daily_seed()
 g.score = 1
 g.update_hud()
 assert(g.hud.text.ends_with("Cleared") and g.stats.daily.best == 0, "one point retires the goal without saving a live score")
 g.stats.daily.best = 100
 g.mode = "daily"
 g.start_level()
 g.running = true
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats.erase("daily_streak")
 g.distance = float(g.DAILY_GOAL) - 25.1
 g.update_hud()
 assert(g.progress_label.text.ends_with("274 / 300m"), "ordinary Daily progress retains both distances")
 g.distance = float(g.DAILY_GOAL) - 25.0
 g.update_hud()
 assert(g.progress_label.text.ends_with("25m TO CLEAR") and g.chain_bar.visible)
 g.distance = float(g.DAILY_GOAL) - 0.1
 g.update_hud()
 assert(g.progress_label.text.ends_with("1m TO CLEAR"), "no premature zero just before the finish")
 g.stats["daily_last_date"] = g.daily_date()
 g.update_hud()
 assert(g.progress_label.text.ends_with("1m TO FINISH") and g.hud.text.contains("Cleared"), "replays have a finish, not a second clear")
 g.distance = float(g.DAILY_GOAL) / 2.0 - 1.0
 g._process(0.016)
 assert(not g.pickup_feedback.begins_with("HALFWAY"), "no halfway notice before the midpoint")
 g.distance = float(g.DAILY_GOAL) / 2.0 + 1.0
 g._process(0.016)
 assert(g.pickup_feedback == "HALFWAY · BEST: 100 PTS" and g.path_half_announced, "the replay midpoint names the best to beat")
 g.pickup_feedback = ""
 g.pickup_feedback_time = 0.0
 g._process(0.016)
 assert(not g.pickup_feedback.begins_with("HALFWAY"), "Daily halfway notice fires once")
 # The first-clear cue uses the live label and never claims a saved streak.
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 for current_route in [true, false]:
  g.start_level()
  if not current_route: g.rng.seed = g.daily_seed() + 1
  g.distance = float(g.DAILY_GOAL) - 25.1
  g.update_hud()
  var route_prefix: String = "DAILY %s" % g.daily_date().substr(5,5) if current_route else "PRIOR DAILY"
  assert(g.progress_label.text == "%s - 274 / 300m" % route_prefix)
  for remaining in [25.0, 0.1]:
   g.distance = float(g.DAILY_GOAL) - remaining
   g.update_hud()
   assert(g.progress_label.text == "%s · %dm TO %s" % [route_prefix, ceili(remaining), "FIRST CLEAR" if current_route else "TODAY'S CLEAR"])
  g.spawn_time = 999.0
  g.dist_mark = 1
  g.distance = float(g.DAILY_GOAL) / 2.0 - 1.0
  g._process(0.016)
  assert(not g.path_half_announced)
  g.distance = float(g.DAILY_GOAL) / 2.0 + 1.0
  g._process(0.016)
  assert(g.status_label.text == ("HALFWAY TO YOUR FIRST CLEAR" if current_route else "HALFWAY TO TODAY'S CLEAR"))
  assert(g.path_half_announced and not g.stats.has("daily_streak"))
  g.pickup_feedback = ""
  g.pickup_feedback_time = 0.0
  g._process(0.016)
  assert(not g.status_label.text.begins_with("HALFWAY"))
 # Midpoint stakes are specific to today's route and the saved clear.
 var midpoint_fixture_best: int = g.stats.daily.best
 for example in [[3, true, "HALFWAY TO A NEW STREAK", 4], [3, false, "HALFWAY TO TODAY'S CLEAR", 4], [1, true, "HALFWAY TO A 5-DAY STREAK", 4], [1, true, "HALFWAY TO A 2-DAY STREAK", 1], [1, false, "HALFWAY TO TODAY'S CLEAR", 4], [0, true, "HALFWAY · BEST: 100 PTS", 4], [0, false, "HALFWAY THROUGH REPLAY", 4], [0, true, "HALFWAY THROUGH REPLAY", 4]]:
  g.stats["daily_last_date"] = g.date_days_ago(example[0])
  g.stats["daily_streak"] = example[3]
  g.stats.daily.best = 0 if example[2] == "HALFWAY THROUGH REPLAY" else 100
  g.start_level()
  if not example[1]: g.rng.seed = g.daily_seed() + 1
  g.spawn_time = 999.0
  g.dist_mark = 1
  g.distance = float(g.DAILY_GOAL) / 2.0
  g._process(0.016)
  assert(g.status_label.text == example[2] and g.stats.daily_streak == example[3])
  g.pickup_feedback = ""
  g.pickup_feedback_time = 0.0
  g._process(0.016)
  assert(g.path_half_announced and not g.status_label.text.begins_with("HALFWAY"))
  g.distance = float(g.DAILY_GOAL) - 25.1
  g.update_hud()
  assert(g.progress_label.text.ends_with("274 / 300m"))
  var ending := "FINISH" if example[0] == 0 else "CLEAR"
  if not example[1] and example[0] != 0: ending = "TODAY'S CLEAR"
  elif example[1] and example[0] == 1: ending = "STREAK DAY %d" % (example[3] + 1)
  elif example[1] and example[0] > 1: ending = "STREAK DAY 1"
  for remaining in [25.0, 0.1]:
   g.distance = float(g.DAILY_GOAL) - remaining
   g.update_hud()
   assert(g.progress_label.text.ends_with("%dm TO %s" % [ceili(remaining), ending]))
   assert(g.stats.daily_streak == example[3])
 g.stats.daily.best = midpoint_fixture_best
 g.mode = "story"
 g.level = 4
 g.pieces = g.PIECES.slice(0,4)
 g.start_level()
 g.guard = 0.0
 g.hearts = 1
 g.last_hit_kind = ""
 g.hurt()
 assert("switch lanes for tall ones, slide under arches" in g.message.text and "comet strikes" not in g.message.text, "Shadow Comet fallback names the actual hazards")
 var comet_original_buttons: bool = g.options.buttons
 var comet_cases := [
  ["low", true, "4 of 5 bridge pieces safe.\nLow block: JUMP or Space as it nears."], ["low", false, "4 of 5 bridge pieces safe.\nLow block: swipe up/Space as it nears."],
  ["beam", true, "4 of 5 bridge pieces safe.\nArch: SLIDE or Down as it nears."], ["beam", false, "4 of 5 bridge pieces safe.\nArch: swipe down or Down as it nears."],
  ["tall", true, "4 of 5 bridge pieces safe.\nTall block: LEFT/RIGHT, not JUMP."], ["tall", false, "4 of 5 bridge pieces safe.\nTall: swipe sideways or Left/Right. No jump."]
 ]
 for comet_case in comet_cases:
  var kind: String = comet_case[0]
  g.options.buttons = comet_case[1]
  g.start_level()
  g.hearts = 1
  g.guard = 0.0
  g.spawn_time = 999.0
  g.height = 0.0
  g.velocity = 0.0
  g.slide_time = 0.0
  var hazard_height: float = {"beam": 0.4, "low": 0.8, "tall": 2.5}[kind]
  var obstacle = g.box(Vector3(1.4, hazard_height, 1.2), Vector3(g.player.position.x, 1.65 if kind == "beam" else hazard_height * 0.5, -0.05), g.hazard_color(kind))
  g.decorate_hazard(obstacle, kind)
  obstacle.set_meta("kind", kind)
  obstacle.set_meta("lane", g.lane)
  g.entities.append(obstacle)
  g._process(1.0 / 60.0)
  assert(not g.running and g.hearts == 0 and g.last_hit_kind == kind, "a grounded runner hits the %s" % kind)
  assert(comet_case[2] in g.message.text)
  assert("4 of 5 bridge pieces safe." in g.message.text and g.pieces.size() == 4 and g.action.text == "RETRY CHECKPOINT")
 g.options.buttons = comet_original_buttons
 g.start_level()
 for hearts_left in [1, 2, 3]:
  g.start_level()
  g.hearts = hearts_left
  g.shadow_gap = 2.5
  g._process(1.0 / 60.0)
  assert(not g.running and g.hearts == hearts_left, "a shadow catch does not use a heart")
  # C2295: a catch at full health now reads "at full health" in Story too, the
  # wording Chase has used since W26 c201 - "3 hearts left" read as if hearts
  # were the cause of the catch.
  var why := "Shadow caught you at full health." if hearts_left == 3 else "Shadow caught you: %d %s left." % [hearts_left, "heart" if hearts_left == 1 else "hearts"]
  var advice := "Shadow gains 1.1m a second. Grab treats." if hearts_left == 3 else "Treats repel Shadow. Hits draw it in."
  assert(why + "\n" + advice + "\n4 of 5 bridge pieces safe." in g.message.text)
  assert(g.pieces.size() == 4 and g.action.text == "RETRY CHECKPOINT")
 g.on_action()
 assert(g.running and g.pieces.size() == 4 and g.level == 4 and g.shadow_gap > 2.5)
 g.level = 0
 g.pieces = g.PIECES.slice(0,0)
 var meadow_original_buttons: bool = g.options.buttons
 for buttons_enabled in [false, true]:
  g.options.buttons = buttons_enabled
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "low"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.is_empty())
  var bale_hint := "Hay bale: JUMP/Space as it nears." if buttons_enabled else "Hay bale: swipe up/Space as it nears."
  assert("Neon Meadow restarts: 6 dew to the vial.\n" + bale_hint in g.message.text)
  assert("Bee swarm" not in g.message.text)
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "tall"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.is_empty())
  var bee_hint := "Bee swarm: LEFT/RIGHT. No jump." if buttons_enabled else "Bee swarm: swipe sideways/← →. No jump."
  assert("Neon Meadow restarts: 6 dew to the vial.\n" + bee_hint in g.message.text)
  assert("Hay bale" not in g.message.text)
  g.start_level()
  g.dew = 5
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "low"
  g.hurt()
  assert("Dew drops: 5 of 6. Retry starts at 0.\n" + bale_hint in g.message.text, g.message.text)
  g.on_action()
  assert(g.running and g.level == 0 and g.dew == 0 and g.pieces.is_empty())
 g.options.buttons = meadow_original_buttons
 g.level = 1
 g.pieces = g.PIECES.slice(0,1)
 var dunes_original_buttons: bool = g.options.buttons
 for buttons_enabled in [false, true]:
  g.options.buttons = buttons_enabled
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "low"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.size() == 1)
  var crater_hint := "Crater: JUMP/Space as it nears." if buttons_enabled else "Crater: swipe up/Space as it nears."
  assert("1 of 5 bridge pieces safe.\n" + crater_hint in g.message.text)
  assert("Switch lanes" not in g.message.text)
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "tall"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.size() == 1)
  var serpent_hint := "Serpent: LEFT/RIGHT. No jump." if buttons_enabled else "Serpent: swipe sideways/← →. No jump."
  assert("1 of 5 bridge pieces safe.\n" + serpent_hint in g.message.text)
  assert("Jump low blocks." not in g.message.text)
 g.options.buttons = dunes_original_buttons
 g.level = 2
 g.pieces = g.PIECES.slice(0,2)
 var buttons_before_branch: bool = g.options.buttons
 for buttons_enabled in [false, true]:
  g.options.buttons = buttons_enabled
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "low"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.size() == 2)
  assert(("Ice patch: JUMP/Space as it nears." if buttons_enabled else "2 of 5 bridge pieces safe.\nIce patch: swipe up/Space as it nears.") in g.message.text)
  # C2081: the failure card names the chapter it rang in.
  assert("Level 3 of 6: Cinnamon Grove." in g.message.text, g.message.text)
  assert("branch" not in g.message.text)
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "beam"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.size() == 2)
  assert(("Branch: SLIDE or Down as it nears." if buttons_enabled else "2 of 5 bridge pieces safe.\nBranch: swipe down/Down as it nears.") in g.message.text)
  assert("ice patch" not in g.message.text)

 g.start_level()
 g.guard = 0.0
 g.hearts = 1
 g.last_hit_kind = "low"
 g.elapsed = float(g.STORY_DURATIONS[g.level]) - 1.1
 g.hurt()
 assert(g.history[0].outcome == "Checkpoint retry · 2s short of the encounter.")
 assert("2s short of clearing Cinnamon Grove." in g.message.text)
 for buttons_enabled in [false, true]:
  g.level = 3
  g.pieces = g.PIECES.slice(0,3)
  g.options.buttons = buttons_enabled
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "low"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.size() == 3)
  assert("3 of 5 bridge pieces safe.\n" + ("Whirlpool: JUMP or Space as it nears." if buttons_enabled else "Whirlpool: swipe up or Space as it nears.") in g.message.text)
  assert("lightning arches" not in g.message.text)
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "beam"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.size() == 3)
  assert("3 of 5 bridge pieces safe.\n" + ("Lightning gate: SLIDE/Down as it nears." if buttons_enabled else "Lightning gate: swipe down/↓ as it nears.") in g.message.text)
  assert("whirlpool" not in g.message.text)
 # A near clear reports the gap without changing the saved checkpoint.
 for remaining in [[23.26, "2s short of clearing Silver Dunes."], [24.95, "1s short of clearing Silver Dunes."], [19.5, ""]]:
  g.level = 1
  g.pieces = g.PIECES.slice(0, 1)
  g.start_level()
  g.elapsed = remaining[0]
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "tall"
  g.hurt()
  assert(("short of clearing" in g.message.text) == (remaining[1] != ""), g.message.text)
  assert(remaining[1] == "" or remaining[1] in g.message.text, g.message.text)
  assert("1 of 5 bridge pieces safe." in g.message.text and g.level == 1, g.message.text)
 g.options.buttons = buttons_before_branch
 for hit_case in [[0, "low", "HAY BALE"], [0, "tall", "BEE SWARM"], [1, "low", "CRATER"], [1, "tall", "SERPENT"], [1, "beam", "ARCH"], [2, "low", "ICE PATCH"], [2, "beam", "BRANCH"], [3, "low", "WHIRLPOOL"], [3, "beam", "LIGHTNING GATE"]]:
  g.level = hit_case[0]
  g.pieces = g.PIECES.slice(0, g.level)
  g.start_level()
  g.guard = 0.0
  g.hearts = 3
  g.last_hit_kind = hit_case[1]
  g.hurt()
  g.update_hud()
  assert(g.running and g.hearts == 2 and g.status_label.text == hit_case[2] + " HIT: -1 HEART (2 LEFT)", "a surviving hit names the chapter hazard and remaining hearts")
  g.start_level()
  g.guard = 0.0
  g.hearts = 3
  g.shield = true
  g.last_hit_kind = hit_case[1]
  g.hurt()
  g.update_hud()
  var shield_notice: String = "HIT BLOCKED · SHIELD USED" if hit_case[2] == "ARCH" else hit_case[2] + " BLOCKED · SHIELD USED"
  assert(g.running and g.hearts == 3 and not g.shield and g.status_label.text == shield_notice, "Story shield feedback names authored hazards and leaves generic arches alone")
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.start_level()
 g.guard = 0.0
 g.hearts = 1
 g.last_hit_kind = "low"
 g.hurt()
 assert("Dodge bolts. Jump rings. Tap FIRE or press F when the shield opens." in g.message.text, "Palace retry keeps the hazard reminders and names both firing inputs")
 g.level = 3
 g.pieces = g.PIECES.slice(0,3)
 g.start_level()
 g.guard = 0.0
 g.hearts = 1
 g.last_hit_kind = "beam"
 g.hurt()
 assert("lightning gate" in g.message.text.to_lower() and "collapsing" not in g.message.text, "Storm Sea retry names its own hazards")
 g.level = 4
 g.pieces = g.PIECES.slice(0,4)
 for hit_name in [["low", "LOW BLOCK STOPPED"], ["beam", "ARCH BLOCKED"], ["tall", "TALL BLOCK STOPPED"]]:
  g.start_level()
  g.guard = 0.0
  g.hearts = 3
  g.shield = true
  g.last_hit_kind = hit_name[0]
  g.hurt()
  g.update_hud()
  assert(g.running and not g.shield and g.hearts == 3)
  assert(g.status_label.text == hit_name[1] + " · SHIELD USED")
 var bridge_original_buttons: bool = g.options.buttons
 for buttons_enabled in [false, true]:
  g.options.buttons = buttons_enabled
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  g.last_hit_kind = "bridge"
  g.hurt()
  assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.size() == 4)
  var bridge_cue := "All-lane gap: JUMP/Space as bridge falls." if buttons_enabled else "All-lane gap: swipe up/Space as bridge falls."
  assert(("The gap took your last heart.\n4 of 5 bridge pieces safe.\n" + bridge_cue) in g.message.text)
  for comet_hit in [["low", "A low block"], ["beam", "An arch"], ["tall", "A tall block"]]:
   g.start_level()
   g.guard = 0.0
   g.hearts = 1
   g.last_hit_kind = comet_hit[0]
   g.hurt()
   assert(g.action.text == "RETRY CHECKPOINT" and g.pieces.size() == 4)
   assert((comet_hit[1] + " took your last heart.\n4 of 5 bridge pieces safe.\n") in g.message.text)
 g.options.buttons = bridge_original_buttons
 g.pieces = []
 g.level = 0
 g.mode = "daily"
 var daily_open_buttons: bool = g.options.buttons
 g.options.buttons = true
 g.stats["daily_last_date"] = g.daily_date()
 g.start_level()
 var saved_daily_best: int = int(g.stats.daily.best)
 g.stats.daily.best = 1234500
 g.start_level()
 assert(g.message.text == "Same route. Beat 1,234,500 pts.\nOne hit ends the run.\nLow: JUMP/Space. Tall: LEFT/RIGHT.", "Daily replay names the score to beat and the lane buttons")
 g.stats.daily.best = 0
 g.start_level()
 assert(g.message.text == "Same route. Set your first score.\nOne hit ends the run.\nLow: JUMP/Space. Tall: LEFT/RIGHT.", "Daily replay names the first score goal and lane buttons")
 g.options.buttons = false
 g.start_level()
 assert(g.message.text == "Same route. Set your first score.\nOne hit ends the run.\nLow: swipe up/Space. Tall: swipe sideways/← →.", "Daily replay explains the same goal with swipe controls")
 g.stats.daily.best = saved_daily_best
 g.stats["daily_last_date"] = g.date_days_ago(2)
 g.stats["daily_streak"] = 7
 g.start_level()
 assert(g.message.text == "Missed a day. 300m starts a new streak.\nOne hit ends the run.\nLow: swipe up/Space. Tall: swipe sideways/← →.", "the expired-streak opening names the restart goal and controls")
 g.distance = 280.2
 g.finish_run("OUT OF HEARTS")
 assert(g.message.text.contains("20m short of streak day 1"), "a returning player sees how close they came to reaching streak day 1")
 assert(g.message.text.begins_with("DAILY NOT CLEARED"), "a first Daily crash cannot read as a clear")
 assert(g.action.text == "RETRY DAILY", "an unfinished ritual offers retry")
 assert("Same route for another " in g.message.text)
 g.stats["daily_last_date"] = g.date_days_ago(1)
 g.stats["daily_streak"] = 7
 g.start_level()
 assert(g.message.text == "Clear again: 300m for streak day 8.\nOne hit ends the run.\nLow: swipe up/Space. Tall: swipe sideways/← →.")
 g.options.buttons = daily_open_buttons
 assert(g.stats.daily_last_date == g.date_days_ago(1) and g.stats.daily_streak == 7)
 g.guard = 0.0
 g.distance = 282.0
 g.score = g.run_best_at_start
 g.last_hit_kind = "low"
 g.hurt()
 assert("18m short of streak day 8" in g.message.text and g.action.text == "RETRY DAILY")
 # C2075: a streak still alive from yesterday now says today's clear keeps it.
 assert("Same route · Keep your 7-day streak." in g.message.text)
 assert(not "Same route until local midnight." in g.message.text)
 assert(g.stats.daily_streak == 7 and g.stats.daily_last_date == g.date_days_ago(1))
 g.start_level()
 g.rng.seed = g.daily_seed() + 1
 g.distance = 282.0
 g.finish_run("Low block: jump as it gets close.")
 assert("Prior route · 18m short of today's clear" in g.message.text and not "streak day 8" in g.message.text)
 assert("Next run uses today's new route." in g.message.text and g.action.text == "START TODAY'S DAILY" and g.stats.daily_streak == 7)
 g.stats["daily_streak"] = 1
 for days_ago in [1, 2]:
  g.stats["daily_last_date"] = g.date_days_ago(days_ago)
  g.start_level()
  g.guard = 0.0
  g.distance = 282.0
  g.score = g.run_best_at_start
  g.last_hit_kind = "low"
  g.hurt()
  assert(g.action.text == "RETRY DAILY" and g.stats.daily_streak == 1 and g.stats.daily_last_date == g.date_days_ago(days_ago))
  assert(("18m short of streak day 2" in g.message.text) == (days_ago == 1))
  assert(("18m short of streak day 1" in g.message.text) == (days_ago == 2))
 g.stats.erase("daily_last_date")
 g.stats.erase("daily_streak")
 g.start_level()
 assert("Clear 300m. New route at local midnight." in g.message.text and "300m to start a streak" in g.hud.text, "first-time Daily shows the clear goal and the rollover in the banner and the goal in the HUD")
 g.guard = 0.0
 g.distance = 280.2
 g.score = g.run_best_at_start + 150
 g.last_hit_kind = "tall"
 g.hurt()
 assert("New Daily best score!" in g.message.text and "20m short of your first Daily clear" in g.message.text)
 assert(g.message.text.begins_with("DAILY NOT CLEARED") and g.action.text == "RETRY DAILY")
 assert(("Tall block: use LEFT/RIGHT, don't jump." if daily_open_buttons else "Tall: swipe sideways or Left/Right. No jump.") in g.message.text, "Daily explains how to dodge an unjumpable block")
 # Simulate a midnight crossing in an unfinished run: a retry uses the new seed.
 g.stats["daily_last_date"] = g.date_days_ago(2)
 g.stats["daily_streak"] = 4
 g.start_level()
 g.rng.seed = g.daily_seed() + 1
 g.distance = 282.0
 g.finish_run("Low block: jump as it gets close.")
 assert(not "Same route until local midnight." in g.message.text and g.action.text == "START TODAY'S DAILY")
 assert("Next run uses today's new route." in g.message.text)
 assert("Prior route · 18m short of today's clear" in g.message.text and not "streak day 1" in g.message.text)
 var old_route_seed: int = g.rng.seed
 g.on_action()
 assert(g.running and g.rng.seed == g.daily_seed() and g.rng.seed != old_route_seed)
 g.start_level()
 g.stats["daily_last_date"] = g.daily_date()
 g.distance = 300.2
 g.finish_run("A new seeded run arrives tomorrow", "DAILY RITUAL CLEARED")
 assert(g.message.text.contains("Ritual goal reached: 300m"), "Daily clear result confirms the goal")
 assert(g.action.text == "REPLAY DAILY", "a finished ritual offers replay")
 g.start_level()
 g.distance = 283.0
 var replay_best: int = g.run_best_at_start
 g.score = float(replay_best) + 0.75
 g.guard = 0.0
 g.last_hit_kind = "low"
 g.hurt()
 assert("DAILY REPLAY ENDED" in g.message.text and "Clear kept · Best matched" in g.message.text)
 assert(int(g.stats.daily.best) == replay_best and "New Daily best" not in g.message.text)
 assert(("Low block: JUMP or Space as it nears." if daily_open_buttons else "Low: swipe up or press Space as it nears.") in g.message.text and g.action.text == "REPLAY DAILY")

 # Classic modes name the tall-block input in either control layout.
 var classic_buttons: bool = g.options.buttons
 for classic_mode in ["easy", "normal", "hard"]:
  g.mode = classic_mode
  for buttons_enabled in [true, false]:
   g.options.buttons = buttons_enabled
   g.start_level()
   var hazards := "Low: JUMP/Space. Tall: LEFT/RIGHT." if buttons_enabled else "Low: swipe up/Space. Tall: swipe sideways/← →."
   assert(g.message.text == hazards + "\nMint bubble blocks 1 hit.\nThree quick treats trigger a magnet.")
  g.options.buttons = classic_buttons
  g.start_level()
  g.guard = 0.0
  g.last_hit_kind = "tall"
  g.hurt()
  assert(("Tall block: use LEFT/RIGHT, don't jump." if classic_buttons else "Tall: swipe sideways or Left/Right. No jump.") in g.message.text, "%s explains the lane change" % classic_mode)
  var expected_retry: String = {"easy": "RETRY CHILL", "normal": "RETRY CLASSIC", "hard": "RETRY RUSH"}[classic_mode]
  assert(g.action.text == expected_retry, "%s names the selected mode" % classic_mode)
  assert(g.message.text.begins_with(expected_retry.trim_prefix("RETRY ") + " RUN OVER"))
  g.on_action()
  assert(g.running and g.mode == classic_mode, "%s retries the same mode" % classic_mode)

 # Picking the next mode does not rename the result from the finished mode.
 g.mode = "hard"
 g.start_level()
 g.finish_run("test")
 g.mode_select.select(1)
 g.mode_select.item_selected.emit(1)
 assert(g.action.text == "START CHILL" and g.message.text.begins_with("RUSH RUN OVER"))

 # The result remedy names the selected input without relying on hazard color.
 var hazard_original_buttons = g.options.buttons
 for hazard_mode in ["easy", "normal", "hard", "daily"]:
  for hazard_case in [["beam", true, "Overhead arch: use SLIDE as it nears."], ["beam", false, "Overhead arch: swipe down to slide."], ["low", true, "Low block: JUMP or Space as it nears."], ["low", false, "Low: swipe up or press Space as it nears."], ["tall", true, "Tall block: use LEFT/RIGHT, don't jump."], ["tall", false, "Tall: swipe sideways or Left/Right. No jump."]]:
   g.mode = hazard_mode
   g.options.buttons = hazard_case[1]
   g.start_level()
   g.guard = 0.0
   g.last_hit_kind = hazard_case[0]
   g.hurt()
   assert(hazard_case[2] in g.message.text, "%s names the selected input for %s" % [hazard_mode, hazard_case[0]])
   var daily_retry := "REPLAY DAILY" if str(g.stats.get("daily_last_date", "")) == g.daily_date() else "RETRY DAILY"
   var hazard_retry: String = {"easy": "RETRY CHILL", "normal": "RETRY CLASSIC", "hard": "RETRY RUSH", "daily": daily_retry}[hazard_mode]
   assert(g.action.text == hazard_retry)
 g.options.buttons = hazard_original_buttons

 # 3. completion beat marks a new record only when the run set it
 g.stats["easy"] = {"best": 100, "distance": 0, "treats": 0, "seconds": 0, "runs": 1}
 g.mode = "easy"
 g.start_level()
 g.running = true
 g.score = 150
 g.distance = 120
 g.finish_run("test")
 assert(g.message.text.contains("(NEW BEST)"), "completion marks a new record: %s" % g.message.text.replace("\n", " | "))
 g.start_level()
 g.running = true
 g.score = 90
 g.distance = 60
 g.finish_run("test")
 assert(not g.message.text.contains("(NEW BEST)"), "no marker when the record stands")

 # Gold results name the missing requirements for one-leg and close two-leg misses.
 for gold_case in [[283.0, 9, "Gold: 1 treat short"], [249.1, 10, "Gold: 1m short"], [283.0, 8, "Gold: 2 treats short"], [249.9, 9, "Gold: 1m and 1 treat short"], [225.0, 8, "Gold: 25m and 2 treats short"], [224.9, 8, ""], [248.0, 7, ""], [200.0, 5, ""]]:
  g.start_level()
  g.distance = gold_case[0]
  g.collected = gold_case[1]
  g.finish_run("test")
  assert("Best 150" in g.message.text)
  assert((gold_case[2] in g.message.text) if gold_case[2] != "" else ("Gold:" not in g.message.text))

 # A far miss on the first attempt teaches the locked Gold goal, without
 # adding another line to later results or displacing the near-goal shortfall.
 var old_gold_unlocked: bool = g.gold_unlocked
 for example in [[false, 0, 79.0, 2, true], [false, 1, 79.0, 2, false], [true, 0, 79.0, 2, false], [false, 0, 240.0, 9, false]]:
  g.gold_unlocked = example[0]
  g.stats["easy"] = {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": example[1]}
  g.start_level()
  g.distance = example[2]
  g.collected = example[3]
  g.finish_run("test")
  assert(("Unlock Gold: 250m + 10 treats in one run." in g.message.text) == example[4], g.message.text)
  if example[2] == 240.0: assert("Gold: 10m and 1 treat short" in g.message.text)
 g.gold_unlocked = old_gold_unlocked

 # Read out the near-best margin with the right unit and cutoff.
 for near_case in [[1001, 1000, "1 point short!"], [100, 90, "10 points short!"], [99, 89, ""], [1000, 1000, "Best 1,000 pts - matched!"], [25000, 23900, "Best 25,000 pts - 1,100 points short!"], [0, 0, ""]]:
  g.stats["easy"] = {"best": near_case[0], "distance": 0, "treats": 0, "seconds": 0, "runs": 1}
  g.start_level()
  g.score = near_case[1]
  g.finish_run("test")
  assert((near_case[2] in g.message.text) if near_case[2] != "" else ("short!" not in g.message.text))
  if near_case[0] == near_case[1]:
   assert("NEW BEST" not in g.message.text)
   assert(("matched!" in g.message.text) == (near_case[0] > 0))
  if near_case[0] == 0 and near_case[1] == 0:
   assert("No best score yet." in g.message.text and "Best 0" not in g.message.text)

 # Mission result advice and saved outcomes stay tied to the failed phase.
 var retry_original_buttons: bool = g.options.buttons
 for retry in [[0, "", "5 of 6 mochi. Retry starts at 0.\nLow blocks: JUMP or Space.", "gathering mochi", 5], [0, "", "5 of 6 mochi. Retry starts at 0.\nLow blocks: swipe up or Space.", "gathering mochi", 5, false], [0, "low", "6 mochi short of opening the crossing.\nLow block: JUMP/Space as it nears.", "gathering mochi", 0], [0, "low", "5 of 6 mochi. Retry starts at 0.\nLow block: JUMP/Space as it nears.", "gathering mochi", 5], [0, "low", "6 found. Gather all 6 again to cross.\nLow block: JUMP/Space as it nears.", "gathering mochi", 6], [0, "low", "5 of 6 mochi. Retry starts at 0.\nLow block: swipe up/Space as it nears.", "gathering mochi", 5, false], [0, "low", "6 found. Gather all 6 again to cross.\nLow block: swipe up/Space as it nears.", "gathering mochi", 6, false], [1, "beam", "Arch hit · 7s short of the Guardian.\nSLIDE or Down as it nears.", "An arch ended the mission at Frost Crossing. Slide as it nears.", 11.2], [1, "beam", "Arch hit · 7s short of the Guardian.\nSwipe down or press Down as it nears.", "An arch ended the mission at Frost Crossing. Slide as it nears.", 11.2, false], [1, "low", "Low block hit · 1s short of the Guardian.\nJUMP or Space as it nears.", "A low block ended the mission at Frost Crossing. Jump as it nears.", 17.75], [1, "low", "Low block hit · 1s short of the Guardian.\nSwipe up or Space as it nears.", "A low block ended the mission at Frost Crossing. Jump as it nears.", 17.75, false], [1, "", "18s short of the Guardian.\nSlide under arches; jump low blocks.", "crossing the frost moon", 0.0], [2, "low", "Guardian: 1 hit left.\nLow block: JUMP or Space.", "facing the guardian", 1], [2, "low", "Guardian: 1 hit left.\nLow block: swipe up or Space.", "facing the guardian", 1, false], [2, "beam", "Guardian: 4 hits left.\nArch: SLIDE or Down.", "facing the guardian", 4], [2, "beam", "Guardian: 4 hits left.\nArch: swipe down or Down key.", "facing the guardian", 4, false], [2, "", "Guardian: 4 hits left. Fire when the shield opens.", "facing the guardian", 4], [2, "ring", "Guardian: 2 hits left.\nAll lanes: JUMP/Space at the shadow bar.", "An eclipse ring ended the mission", 2], [2, "ring", "Guardian: 1 hit left.\nAll lanes: swipe up/Space at the shadow bar.", "An eclipse ring ended the mission", 1, false], [2, "bolt", "Guardian: 2 hits left.\nBolt: LEFT/RIGHT at lock-on.", "A bolt ended the mission", 2], [2, "bolt", "Guardian: 1 hit left.\nBolt: swipe to a new lane at lock-on.", "A bolt ended the mission", 1, false]]:
  g.mode = "mission"
  g.options.buttons = retry[5] if retry.size() == 6 else true
  g.start_level()
  g.mission_phase = retry[0]
  if retry.size() >= 5 and g.mission_phase == 0: g.mission_cores = retry[4]
  if retry.size() >= 5 and g.mission_phase == 1: g.mission_time = retry[4]
  if retry.size() >= 5 and g.mission_phase == 2: g.boss_hp = retry[4]
  g.last_hit_kind = retry[1]
  g.hearts = 1
  g.guard = 0.0
  g.hurt()
  assert(g.message.text.begins_with("MISSION FAILED") and retry[2] in g.message.text)
  assert(g.action.text == "RETRY MISSION" and retry[3] in g.history[0].outcome)
  if retry[0] == 0 and retry[4] in [5, 6]:
   g.on_action()
   assert(g.running and g.mission_phase == 0 and g.mission_cores == 0, "Mission retry starts the gather from zero")
 g.options.buttons = retry_original_buttons
 g.mode = "easy"

 # Shielded Chase hits identify the hazard without losing a heart.
 g.mode = "chase"
 for hit_name in [["low", "LOW BLOCK"], ["beam", "ARCH"], ["tall", "TALL BLOCK"]]:
  g.start_level()
  g.guard = 0.0
  g.hearts = 3
  g.shield = true
  g.last_hit_kind = hit_name[0]
  g.hurt()
  g.update_hud()
  assert(g.running and not g.shield and g.hearts == 3)
  var defense := "BLOCKED" if hit_name[0] == "beam" else "STOPPED"
  assert(g.status_label.text == "%s %s · SHIELD USED" % [hit_name[1], defense])

 # A fatal hit states why Chase ended and is distinct from being caught.
 for chase_hit in [["low", true, "Low block: JUMP or Space as it nears."], ["low", false, "Low block: swipe up or Space as it nears."], ["beam", true, "Arch: SLIDE or Down as it nears."], ["beam", false, "Arch: swipe down or Down as it nears."], ["tall", true, "Tall block: use LEFT/RIGHT, don't jump."], ["tall", false, "Tall: swipe sideways or Left/Right. No jump."], ["bridge", true, "All-lane gap: JUMP/Space as bridge falls."], ["bridge", false, "All-lane gap: swipe up/Space as bridge falls."]]:
  g.options.buttons = chase_hit[1]
  g.start_level()
  g.guard = 0.0
  g.hearts = 1
  if chase_hit[0] == "bridge":
   g.spawn_time = 999.0
   g.lane = 0
   g.player.position.x = g.LANES[0]
   g.height = 0.0
   g.velocity = 0.0
   var gap = g.box(Vector3(5.6, 0.14, 1.6), Vector3(0, 0.07, -0.05), Color.WHITE)
   g.decorate_hazard(gap, "bridge")
   gap.set_meta("kind", "bridge")
   gap.set_meta("lane", 1)
   gap.set_meta("collapsed", true)
   gap.set_meta("warned", true)
   g.entities.append(gap)
   g._process(1.0 / 60.0)
   assert(g.hearts == 0 and g.last_hit_kind == "bridge", "a collapsed bridge catches a grounded Chase runner in a side lane")
  else:
   g.last_hit_kind = chase_hit[0]
   g.hurt()
  var expected_loss: String = {"bridge": "The gap", "low": "A low block", "beam": "An arch", "tall": "A tall block"}[chase_hit[0]] + " took your last heart."
  assert(expected_loss in g.message.text and g.action.text == "RETRY CHASE")
  assert(g.history[0].outcome == expected_loss + " Each hit also pulled Shadow closer. " + chase_hit[2])
  assert(chase_hit[2] in g.message.text, "chase result names the input for the hazard that ended it")
 g.options.buttons = retry_original_buttons
 for chase_catch in [[1, "Shadow caught you: 1 heart left."], [2, "Shadow caught you: 2 hearts left."], [3, "Shadow caught you at full health."]]:
  g.start_level()
  g.hearts = chase_catch[0]
  g.shadow_gap = 2.5
  g._process(1.0 / 60.0)
  assert(not g.running and g.hearts == chase_catch[0] and g.action.text == "RETRY CHASE")
  var advice := "Shadow gains 1.1m a second. Grab treats." if chase_catch[0] == 3 else "Treats repel Shadow. Hits draw it in."
  assert((chase_catch[1] + "\n" + advice) in g.message.text and "Out of hearts" not in g.message.text)
  assert(g.history[0].outcome == chase_catch[1] + " " + advice)
 g.mode = "easy"

 # The deepest compact result leaves the stats button fully on screen.
 root.content_scale_size = Vector2i.ZERO
 root.size = Vector2i(1082, 500)
 await process_frame
 g.set_process(false)
 g.options.motion_system = false
 g.options.motion = true
 g.start_level()
 g.distance = 249.0
 g.collected = 10
 g.score = 1000.0
 g.chain_bonus = 45
 g.jump_bonus = 40
 g.risk_bonus = 30
 g.finish_run("Low block: jump as it gets close.")
 for frame in range(3): await process_frame
 assert(g.stats_button.get_global_rect().end.y <= root.get_visible_rect().size.y - 8.0)
 assert(g.stats_button.size.y >= 44 and g.action.size.y >= 56)
 root.size = Vector2i(390, 660)
 await process_frame
 g.adapt_layout()
 for frame in range(3): await process_frame
 assert(g.stats_button.get_global_rect().end.y <= root.get_visible_rect().size.y - 8.0)
 assert(g.story_back.get_global_rect().end.y <= g.action.get_global_rect().position.y - 8.0)
 assert(not g.panel.has_theme_constant_override("separation"))
 root.size = Vector2i(390, 844)
 await process_frame
 g.adapt_layout()
 assert(g.panel.position.y == 365 and g.message.position.y == 145)
 g.mode = "chase"
 g.start_level()
 g.score = 254123.0
 g.distance = 54321.0
 g.elapsed = 15100.0
 g.collected = 1432
 g.chain_bonus = 25525
 g.jump_bonus = 25520
 g.risk_bonus = 15735
 g.toggle_pause()
 assert("254,123 pts · 54,321m · 1,432 treats" in g.message.text)
 g.toggle_pause()
 g.hearts = 1
 g.guard = 0.0
 g.hurt()
 for frame in range(3): await process_frame
 assert(g.panel.position.y > 365, "a wrapped portrait result moves Retry out of the way")
 assert("4h\u00a011m\u00a040s" in g.message.text, "the duration is an unbroken unit in the result row")
 assert("254,123\u00a0pts / 54,321m / 1,432\u00a0treats" in g.message.text)
 assert("Best 254,123" in g.message.text)
 assert("CHASE · best 254,123 pts" == g.mode_select.get_item_text(4), g.mode_select.get_item_text(4))
 assert("115,743 pts distance · 71,600 pts treats" in g.message.text) # C2399at: the breakdown names its source
 assert("+15,735\u00a0near\u00a0miss" in g.message.text)
 assert(g.format_result_number(12345678) == "12,345,678")
 assert(g.story_back.get_global_rect().end.y <= g.action.get_global_rect().position.y - 8.0)
 assert(g.stats_button.get_global_rect().end.y < root.get_visible_rect().size.y)
 root.size = Vector2i(1082, 500)
 await process_frame
 g.mode = "mission"
 g.start_level()
 g.score = 1070.0
 g.distance = 315.0
 g.elapsed = 74.0
 g.collected = 6
 g.chain_bonus = 25
 g.jump_bonus = 20
 g.risk_bonus = 15
 g.finale_stars = 7
 g.boss_hp = 0
 g.end_finale()
 for frame in range(3): await process_frame
 assert(g.message.size.x > 354.0 and g.message.size.x <= 470.0)
 assert(g.stats_button.get_global_rect().end.y <= root.get_visible_rect().size.y - 8.0)
 root.size = Vector2i(390, 844)
 await process_frame
 g.adapt_layout()
 assert(g.message.size.x == 354.0)

 # The fatal hit can still be on screen when the player hits Retry.
 g.options.light = false
 g.options.motion_system = false
 g.options.motion = false
 g.mode = "chase"
 g.start_level()
 g.guard = 0.0
 g.hearts = 1
 g.last_hit_kind = "tall"
 g.hurt()
 assert(g.action.text == "RETRY CHASE" and g.score_pops.any(func(pop): return pop.node.text == "-1 HEART"))
 g.on_action()
 assert(g.running and g.hearts == 3 and g.score_pops.map(func(pop): return pop.node.text) == ["GO!"], "retry only shows the fresh run cue")
 g.options.motion = true
 g.start_level()
 assert(g.score_pops.is_empty() and g.pickup_feedback == "GO!", "reduced motion retry keeps text only")

 # C2027: a mode whose record is a distance still names it on the picker.
 g.stats["chase"] = {"best": 0, "distance": 820, "treats": 12, "runs": 4, "seconds": 200}
 g.refresh_mode_bests()
 assert("CHASE · best 820m" == g.mode_select.get_item_text(4), g.mode_select.get_item_text(4))
 g.stats["chase"] = {"best": 0, "distance": 0}
 g.refresh_mode_bests()
 assert("CHASE · outrun the Shadow" == g.mode_select.get_item_text(4), g.mode_select.get_item_text(4))
 # C2030: a mode with no record names its pace instead.
 g.stats.erase("normal")
 g.refresh_mode_bests()
 assert("CLASSIC · standard" == g.mode_select.get_item_text(2), g.mode_select.get_item_text(2))
 g.stats["normal"] = {"best": 4200, "distance": 640}
 g.refresh_mode_bests()
 assert("CLASSIC · best 4,200 pts" == g.mode_select.get_item_text(2), g.mode_select.get_item_text(2))
 # C2032: the story entry names the bridge pieces already held.
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.refresh_mode_bests()
 assert(g.mode_select.get_item_text(0) == "STORY · Lv 4/6 Storm Sea · 3/5 pieces", g.mode_select.get_item_text(0))
 # Narrow menu caption can be shorter without changing the expanded item.
 g.mode = "story"
 g.level = 5
 g.pieces = g.PIECES.duplicate()
 g.mode_select.select(0)
 g.refresh_mode_bests()
 g.return_menu()
 root.size = Vector2i(390, 844)
 for i in range(4): await process_frame
 assert(g.mode_select.get_item_text(0) == "STORY · Lv 6/6 Guanghan Palace · 5/5 pieces")
 assert(g.mode_select.text == "STORY · Lv 6/6 · 5/5 pieces", g.mode_select.text)
 g.level = 3
 g.pieces = g.PIECES.slice(0, 3)
 g.refresh_mode_bests()
 assert(g.mode_select.text == "STORY · Lv 4/6 Storm Sea · 3/5 pieces", g.mode_select.text)

 # C2033: an unplayed Daily names its goal instead of a bare name.
 g.stats.erase("daily")
 g.stats["daily_last_date"] = ""
 g.stats["daily_streak"] = 0
 g.refresh_mode_bests()
 assert(g.mode_select.get_item_text(6) == "DAILY · 300m goal", g.mode_select.get_item_text(6))
 # C2034: an unplayed Chase and Mission name their premise.
 g.stats.erase("chase")
 g.stats.erase("mission")
 g.refresh_mode_bests()
 assert(g.mode_select.get_item_text(4) == "CHASE · outrun the Shadow", g.mode_select.get_item_text(4))
 assert(g.mode_select.get_item_text(5) == "MISSION · 3 phases", g.mode_select.get_item_text(5))
 # C2035: a journey never started names its length.
 g.level = 0
 g.pieces = []
 g.stats.erase("story")
 g.refresh_mode_bests()
 assert(g.mode_select.get_item_text(0) == "STORY · Moon Bridge · 6 chapters", g.mode_select.get_item_text(0))
 print("PASS test_stats_in_play")
 quit()
