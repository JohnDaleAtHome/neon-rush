extends Node3D

const MoonDewLight = preload("res://scripts/visuals/moon_dew_light.gd")

const MEADOW_BALE_MESH = preload("res://assets/models/meadow_bale/hay_bale.obj")
const MEADOW_BALE_TEXTURE = preload("res://assets/models/meadow_bale/textures/hay.jpg")
var meadow_bale_material: StandardMaterial3D

const LANES = [-2.2, 0.0, 2.2]
const DAILY_GOAL = 300
const DAILY_CLEAR_OUTCOME = "Daily ritual cleared - a new seeded run arrives tomorrow"
const DAILY_PRIOR_CLEAR_OUTCOME = "Daily ritual cleared on the prior route"
const DAILY_REPLAY_HIT_PREFIX = "Daily replay · "
const DAILY_REPLAY_FINISH_OUTCOME = "Daily replay finished - today's clear was already saved"
const BEST_TAPE_REVEAL_M = 90.0
const FROST_CROSSING_SECONDS = 18.0
# C2043: the run history keeps a fixed window; name the cap where a player sees it.
const HISTORY_LIMIT = 20
const STARTING_HEARTS = 3
const TOUCH_SIDE_WIDTH = 360.0
const TOUCH_EDGE = 8.0
const TAP_DRIFT_SQUARED = 18.0 * 18.0
# C2400dm: how long a held finger has to be still before the gesture passes to
# a second finger. Short enough that a resting thumb never blocks a swipe,
# long enough that two thumbs landing together still mean one gesture.
const RESTING_HANDOVER_MS = 200
const RUNNER_TINTS = {"pink": Color("e7a3ba"), "mint": Color("9ed6af"), "violet": Color("ba9cdd")}
const LEVEL_NAMES = ["Neon Meadow", "Silver Dunes", "Cinnamon Grove", "Storm Sea", "Shadow Comet", "Guanghan Palace"]
const STORY_DURATIONS = [24, 25, 26, 27, 28]
const MEADOW_DEW_GOAL := 6
const PIECES = ["Moon Dew Vial", "Silver Lantern", "Cinnamon Blossom", "Tide Pearl", "Eclipse Key"]
const CROSSING_PIECE_CUES = ["MOON DEW", "LANTERN", "BLOSSOM", "PEARL", "KEY"]
# Story voice lines shown in the HUD, quoted from STORYLINE.md: the level
# taglines open each story level, the spoken lines close it.
const STORY_INTRO_LINES = ["Where the journey begins.", "A desert of moonlight.", "A forest that grows upside down.", "Where the sky meets the water.", "No time to stop and look around.", "Home, at last."]
const STORY_OUTRO_LINES = ["\"Bell's ringing louder. That way \u2014 toward the Moon.\"", "\"Her footprints. I'm on the right path.\"", "\"Kindness opens more doors than axes. Take the blossom.\"", "\"A kind word wakes a friend. A kind word calms a sea.\"", "\"You don't have to be dark alone. Have a mochi.\"", "\"You came all this way. Sit. Share this mooncake with me.\""]
const COLORS = [Color("194b36"), Color("a49db7"), Color("745032"), Color("184b68"), Color("38253f"), Color("b18c67")]
var mode = "story"
var discard_pending = ""
var daily_discard_context_shown: Array = []
var fresh_button: Button
var guardian_feedback = ""
var guardian_feedback_time = 0.0
var mode_select: OptionButton
var mode_names = ["story", "easy", "normal", "hard", "chase", "mission", "daily"]
var score = 0.0
var distance = 0.0
var collected = 0
var treats_this_frame = 0
var chain = 0
# W26 cycle 26: 100m distance milestones in the endless modes - a small pop
# so long runs feel their progress (display only, no tuning change).
var dist_mark = 0
var chain_time = 0.0
var chain_bonus = 0
var chain_reward_time := 0.0
var jump_bonus = 0
var jump_buffer = 0.0
# C2319: jump has carried a 0.12s buffer since the start; a slide tapped just
# before landing was dropped outright. The slide now buffers the same way.
var slide_buffer = 0.0
var risk_bonus = 0
var pickup_feedback = ""
# W26 cycle 94: the endless death advice names the remedy for the hazard
# that actually killed the run (beam deaths said "Jump low blocks" before).
var last_hit_kind = ""
var pickup_feedback_time = 0.0
# W20 stats in play: the mode best captured when the run starts, so a run can
# celebrate crossing it once (in-run flash + completion marker) without
# re-reading stats after record_endless_attempt has already raised it.
var run_best_at_start = -1
var new_best_announced = false
# W26 cycle 66: personal-best finish tape - a gold strip across the track at
# the stored best distance in endless modes; crossing it earns a celebration.
var best_tape: Node3D = null
var best_tape_dist = -1
# C2076: the Daily ends at a fixed distance, so its finish line gets its own
# mint tape instead of leaving the goal invisible on the track.
var goal_tape: Node3D = null
var goal_tape_dist = -1
var shield = false
var shield_time = 12.0
var magnet_time = 0.0
var stats: Dictionary = {}
var totals: Dictionary = {"runs":0,"distance":0,"treats":0,"seconds":0}
var totals_loaded = false
var totals_scope = "Tracked from this engine update"
var options: Dictionary = {"sound": false, "volume": "full", "light": false, "cbsafe": false, "motion": false, "buttons": true, "large": false, "contrast": false, "tap": true, "swipe": 45, "stars": true, "guides": true, "compact": false, "banners": true, "bigcues": false, "softercreep": false, "nomusic": false, "hand": "center", "color": "pink", "gold": false, "last_mode": "story", "motion_system": true, "shape": "rabbit"}
var audio_players: Array[AudioStreamPlayer] = []
var music_player: AudioStreamPlayer
# W26 cycle 216: world music used to slam in at full volume on a track swap.
# New tracks fade in from -40 dB to the -16 dB base over ~1s.
var music_fade_t = 0.0
var saved_music_position := 0.0
var status_label: Label
var story_back: ColorRect
var status_back: ColorRect
var pause_button: Button
var menu_button: Button
const SOUND_MUTED_ICON = preload("res://assets/visuals/ui/sound_muted.svg")
const SOUND_ON_ICON = preload("res://assets/visuals/ui/sound_on.svg")
var sound_button: Button
var stats_button: Button
var options_button: Button
var popup_stack: Array[PanelContainer] = []
var unlock = false
var unlock_time = 0.0
# W26 cycle 78: gold motes rise along the bridge during the unlock crossing -
# the 5s walk is the story payoff and was visually plain (feel-gated via
# spawn_burst; global randf only, never the gameplay rng).
var unlock_mote_t = 0.0
var gate: Node3D
var footprints: Array[Node3D] = []
var mission_phase = 0
var mission_cores = 0
var mission_time = 0.0
# C2288: last second the frost crossing rang, so it rings once per second.
var frost_tick_second := 99
var touch_origin = Vector2.ZERO
var touch_active = false
var touch_index = -1
var touch_moved = false
# C2399bg: a swipe that crossed the threshold and moved a lane still ended
# with a short residual drag, and the release branch read that residual as a
# gesture that never reached the swipe - so a successful swipe was followed
# by "SWIPE FURTHER FOR LANES". Track whether this gesture already acted.
var touch_acted = false
# C2400dm: when the held finger last actually moved. A thumb left resting on the
# screen owned the gesture until it lifted, so the other thumb's swipe did
# nothing; the owner now hands the gesture over once it has been still a moment.
var touch_still_ms := 0
# C2403: the mouse tap the desktop browser needs, kept separate from the touch
# state machine so the two can never consume each other's release.
var mouse_tap_active := false
var mouse_tap_origin := Vector2.ZERO
# C2308: a lane swipe that stops short of the threshold used to do nothing and
# say nothing, so a player with a short thumb travel had no idea why the lane
# never changed. Hint once per run; the Settings lane-swipe step is the fix.
var short_swipe_hinted := false
var held_lane_sticks: Dictionary = {}
var scenery: Node3D
var bridge_rail: Node3D
const RAIL_SPAN := 14.5
var side_planes: Array[MeshInstance3D] = []
var env_world: WorldEnvironment
var moons: Array[MeshInstance3D] = []
var moon_glows: Array[Sprite3D] = []
var story_props: Array[Node3D] = []
var settings_panel: PanelContainer
var stats_panel: PanelContainer
var history: Array = []
var gold_unlocked = false
var run_goal = false
# C2200: when this run met the gold goal, for the mode's fastest-gold record.
var gold_at = -1.0
# W26 cycle 71: one-time callout when the 10-treat leg of the endless gold
# goal lands - the 250m leg already pops distance milestones, this was silent.
var treat_goal_announced = false
# W26 cycle 86: the 250m distance leg of the gold goal announces itself once
# per run (treat leg already pops TREAT GOAL!).
var dist_goal_announced = false
var campaign_run_recorded = false
var storage_warning = ""
var storage_failed: Dictionary = {}
var storage_notice_shown = false
const STORAGE_CAUTION = "Some data could not be saved.\nProgress or settings may reset on exit.\nIn This Browser Stats, use EXPORT JSON for records or EXPORT CSV for recent runs. Neither restores your journey or settings."
var jump_scored: Dictionary = {}
var overlay_root: Control
var progress_label: Label
var dimmer: ColorRect
# C2399cb: the pause and card dimmer used to snap on and off. Fade it over a
# tenth of a second so pausing and resuming read as a transition instead of a
# hard cut, gated by the same feel setting as the other effects.
const DIMMER_ALPHA := 0.78
const DIM_FADE_SECONDS := 0.12
var dim_fade_target := DIMMER_ALPHA
var scene_props: Array[Node3D] = []
# C2399ah: props that draw as one MultiMesh keep their own per-instance scroll.
var batched_props: Array = []
var scenery_batches: Array = []
var sky_stars: MultiMeshInstance3D
# W26 cycle 4: gentle twinkle on 36 hero stars (base transform + phase each).
# Feel-gated: reduced motion and light quality keep the sky perfectly still.
var star_data = []
var star_twinkle = 0.0
# W26 cycle 21: firefly motes - soft glowing specks drifting beside the road
# with a slow bob and twinkle, sharing the prop parallax wrap (feel-gated).
var motes = []
var ground_scroll = 0.0
var lane_guides: Array[MeshInstance3D] = []
var running = false
var paused = false
var lane = 1
var height = 0.0
var velocity = 0.0
var slide_time = 0.0
# W26 cycle 37: the bunny rolls into lane changes, easing back to upright.
var lane_lean = 0.0
var speed = 12.0
# C2271: the speed the run started at, so the run cycle can keep pace with the
# ramp instead of skating under a fixed cadence.
var run_base_speed := 12.0
# C2277: the fastest the run actually got, so the card can report the ramp.
var top_speed_reached := 12.0
# C2278: how many of each power-up the run picked up, so the card can summarise.
var magnets_taken := 0
var shields_taken := 0
# C2282: how many hits a shield absorbed, so the card can credit them.
var shield_saves := 0
# W26 cycle 35: highest FASTER! milestone already announced this run.
var speed_mark = 0
var top_speed_announced = false
var elapsed = 0.0
var spawn_time = 1.5
# Banner timer for the level-hint / gold-unlock line (W26 step 26 fix): the
# old elapsed>7 clear ran later in the same _process frame as the daily-goal
# finish and the gold-unlock message, wiping both before they could display.
var banner_time = 0.0
# W26 cycle 1810: pausing while the run-start banner showed wiped it - the
# pause card takes the message slot and resume cleared the text.
var saved_banner_text = ""
var live_focus_before_pause: Control
# W26 cycle 1815: the live meter hid for the pause card and came back a frame
# late on resume - remember what it showed so it returns with the card.
var saved_bar_visible = false
var saved_bar_x = 0.0
# Opt-in tuning variants (W26 step 15): default = shipped behaviour, only set
# by tooling/debug. l4_ease = wider L4 hazard spacing; l5_intense = denser
# Guardian attacks (shorter bolt warning, rings every 2nd closed window).
var tuning = {"l4_ease": false, "l5_intense": false, "dew_prompt": false, "l0_early_bee": false, "l4_bridge_second": false}
# dew_prompt (default off): one-time L0 nudge the first time a dew orb passes
# uncollected - teaches the lane steering the hint text never explains.
var dew_prompt_shown = false
# l0_early_bee (default off): guarantees one bee (tall) wave early on L0 so
# "dodge the bees" is practiced in the first seconds, not half a minute in.
var early_bee_done = false
# l4_bridge_second (default off): the collapsing star bridge (a mechanic seen
# nowhere else) never opens L4 - the first wave is always a familiar hazard.
var l4_first_wave_done = false
var hearts = STARTING_HEARTS
# C2275: how many times a hazard reached the runner this run, absorbed or not.
# A chapter cleared without one is worth saying so on the card.
var run_hits := 0
var near_miss_streak = 0
var near_miss_last = -99.0
# W26 cycle 1806: the streak is a moment; keep the run's best for the results card.
var best_near_miss_streak = 0
# W26 cycle 1807: how many close dodges the run banked, for the results card.
var near_miss_total = 0
# C2195: the saved per-mode best streak the run is chasing, and whether this
# run already called out passing it.
var best_near_miss_record = 0
var streak_record_announced = false
# C2196: the fastest Mission clear saved for this browser, and whether this run
# set a new one.
var mission_fastest_record = 0
var mission_new_fastest = false
# C2253: the record the new fastest clear replaced, for the results line.
var mission_prior_fastest = 0
# C2197: the closest Shadow gap a Chase run survived, as a record to beat.
var shadow_best_record = 0.0
# C2197: a catch ends the run, so it never counts as a close gap survived.
var shadow_caught_this_run = false
var dew = 0
var path_half_announced = false
var level = 0
var pieces: Array = []
var entities: Array[Node3D] = []
var reunion_card:Control
var opening_card:TextureRect
var illustrated_menu_default := ""
var player: Node3D
var runner_variant: MeshInstance3D
var bunny: Node3D
var animator: AnimationPlayer
var animation_names: Array[StringName] = []
var camera: Camera3D
# W16 game feel: hit-stop, pickup/hurt bursts and camera shake, all gated
# behind the quality setting (options.light) and reduced motion so the phone
# budget holds (plan week 16; acceptance: machine-measured perf budget).
var shake = 0.0
# W26 cycle 19: hurt flash - brief red screen vignette when a hit lands,
# fading over 0.3s; created lazily and fully feel-gated so reduced motion and
# light mode never flash.
var hurt_flash: ColorRect = null
# W26 cycle 204: a brief full-screen tint sells each mission phase shift
# (frost blue into the frost moon, warm orange at the guardian wake).
var phase_flash: ColorRect = null
var phase_flash_t = 0.0
# W26 cycle 69: beat cards ease in - a short fade softens the hard cut from
# run to story card (skipped under light mode / reduced motion).
var beat_fade_t = 1.0
# W26 cycle 84: run-complete score count-up - the points line ticks up from
# zero to the final score over ~1s with an ease-out (feel-gated; the final
# value shows instantly under reduced motion/light mode or for a 0 score).
var beat_countup_target = -1
# C2399s: a jump press still in flight when a beat card appeared activated the
# focused action button on the next frame, so a player mashing jump as they fell
# restarted the run before reading the card. Short guard, card only.
var beat_guard_until_ms = 0
var last_accept_ms = 0
var beat_countup_t = 0.0
var beat_countup_title = ""
var beat_countup_args = []
# W26 cycle 719: the breakdown parts, so the count-up can tick them too.
var beat_countup_parts = []
var beat_countup_dist_target = 0
var beat_countup_treats_target = 0
var beat_countup_time_target = 0
var beat_countup_dur = 1.0
# W26 cycle 88: run-start fade - the world fades in over ~0.35s instead of
# popping in (feel-gated; dedicated overlay so the shared dimmer is untouched).
var run_fade: ColorRect = null
var run_fade_t = 0.0
# W26 cycle 70: UI clock for menu-space animation (elapsed only ticks while
# running, so button pulses need their own time).
var ui_clock = 0.0
# W26 cycle 72: ambient shooting star - a rare streak crosses the top of the
# sky. Dedicated RNG (never the gameplay rng), skipped under light mode /
# reduced motion.
var shoot_star: ColorRect = null
var shoot_star_t = 0.0
var shoot_star_from = Vector2.ZERO
var shoot_star_to = Vector2.ZERO
var shoot_star_next = 5.0
var shoot_star_rng = RandomNumberGenerator.new()
# W26 cycle 58: gold beat-screen flash when a run ends on a new best.
var gold_flash: ColorRect = null
var gold_flash_t = 0.0
# W26 cycle 43: bottom-edge darkness creeps up as the shadow closes in.
var shadow_creep: TextureRect = null
var hurt_flash_t = 0.0
# W26 cycle 79: directional edge flash - a hit from the left/right also flashes
# that screen edge so the side that hurt you reads peripherally (feel-gated).
var hurt_edge: ColorRect = null
var hurt_edge_t = 0.0
var feel_bursts = []
# W26 cycle 1: moon-dust run trail - soft puffs kicked up behind Mochi while
# grounded. Gated by feel_allowed() so light mode and reduced motion stay
# perfectly still. Pure visual polish: no gameplay numbers touched.
var dust_puffs = []
var dust_time = 0.0
# W26 cycle 5: floating score pop where a dew orb is collected.
var score_pops = []
# W26 cycle 67: collect sparks - a gold mote arcs from the pickup to the HUD
# score counter so a collect reads as score flowing in (feel-gated).
var collect_sparks = []
# W26 cycle 49: HUD score pulse - chip pops gold/scales when the score ticks.
var hud_pulse = 0.0
var hud_pulse_score = 0
# W26 cycle 63: progress-label pulse when dew is gathered on story L0.
var progress_pulse = 0.0
var progress_pulse_dew = 0
# W26 cycle 7: squash-and-stretch on jump takeoff and landing (feel-gated).
var squash_t = 0.0
var squash_amp = 0.0
# W26 cycle 717: the landing-spot shadow under Mochi.
var player_shadow: MeshInstance3D = null
var player_shield_ring: MeshInstance3D = null
# W26 cycle 706: brief HitReact flinch on a surviving hit; cycle 708 reuses
# the same one-shot lockout for the guardian Punch. The lockout keeps the
# per-frame locomotion line from stomping either clip (both feel-gated).
var react_t = 0.0
# W26 cycle 709: the takeoff clip on jump start (feel-gated). The lockout
# holds the clip for its beat, then the air pose takes over as before.
var takeoff_t = 0.0
# W26 cycle 710: the shipped landing clip was never played - a hop snapped
# straight from the air pose back to Run. Hold it briefly on touchdown.
var land_t = 0.0
# W26 cycle 710: sticky airborne latch - a small-dt frame can dip height
# below 0.05 before touchdown, which used to skip the landing cluster.
var air_latch = false
# W26 cycle 16: landing ripple - a flat ring that blooms outward on the road
# where Mochi touches down (feel-gated like the dust it complements).
var land_rings = []
# W26 cycle 22: near-miss whoosh - thin speed lines flashing past on the
# hazard's side when a near miss pays (feel-gated).
var whooshes = []
# W26 cycle 28: apex sparkle - a small star flash at the top of each jump
# (feel-gated), a beat of polish at the arc's highest point.
var apex_sparks = []
# W26 cycle 30: occasional shooting star streaking across the sky.
var shooting_stars = []
var shoot_star_clock = 7.0
# Dedicated stream: cosmetic effects must never consume the shared gameplay rng
# (it would shift seeded obstacle spawns; caught by test_difficulty_data).
var shoot_rng = RandomNumberGenerator.new()
# W26 cycle 31: wind streaks stream past the track edges at high speed.
var wind_streaks = []
var wind_clock = 0.0
var apex_done = true
# W26 cycle 8: sideways dust kick on lane changes (feel-gated).
var prev_lane = 1
# W26 cycle 9: soft green bubble while a shield is held (was invisible before).
var shield_bubble: MeshInstance3D = null
# W26 cycle 206: when the shield absorbs a hit the bubble pops - a quick
# expand and fade instead of snapping off. Reduced motion keeps the snap.
var shield_pop_t = 0.0
# W26 cycle 10: cyan aura ring at Mochi's feet while the magnet is active.
var magnet_ring: MeshInstance3D = null
# W26 cycle 205: when the magnet window closes the aura ring shrinks and
# fades over 0.4s instead of snapping off. Reduced motion keeps the snap.
var magnet_fade_t = 0.0
# W26 cycle 11: warm ghost glow during the post-hit guard window (was invisible).
var guard_bubble: MeshInstance3D = null
var hit_stop_active = false
const FEEL_CAMERA_BASE = Vector3(0, 4.0, 8.5)
# W24 portrait framing: at phone-portrait aspects the default 75-degree
# vertical FOV shows under ~3.0m of half-width at player depth, clipping the
# outer lanes (|x| = 2.2 plus the character mesh) at the screen edges. Widen
# the FOV so the visible half-width at player depth always covers the outer
# lane plus margin. Landscape and desktop keep the base 75 degrees.
const PORTRAIT_MIN_HALF_WIDTH = 3.3
const CAMERA_PLAYER_DEPTH = 8.5
var track_edges: Array[MeshInstance3D] = []
var ground: MeshInstance3D
var hud: Label
# W26 cycle 51: chain timer bar under the status line (built in HUD setup).
var chain_bar: ColorRect = null
# C2229: the dim track the fill drains across, so a 24% fill reads as a
# quarter of a meter instead of a stray dash left of the status line.
var chain_track: ColorRect = null
# W26 cycle 77: FIRE button mirrors the guardian shield - dimmed while closed,
# glowing mint while the fire window is open.
var fire_button: Button = null
var message: Label
var message_back: ColorRect
var panel: VBoxContainer
# C1873: a short screen cannot hold a dense card and every action button at
# once, so the summary scrolls inside a fixed window above a whole action
# column instead of pushing the last controls off the screen.
var summary_scroll: ScrollContainer = null
var summary_cue: Button = null
var summary_scroll_last_text := ""
var summary_layout_text := ""
var summary_top_pending := true
var summary_rect := Rect2()
const SUMMARY_TOUCH_SLOP := 12.0
var summary_touch_index := -1
var summary_touch_y := 0.0
var summary_touch_start := 0
var summary_touch_dragging := false
var action: Button
# C2215: on a short landscape card the four secondary actions stacked in one
# column took 176px of a 390px screen, which left the result text a four-line
# window that hid the Gold goal behind "more below". They pair up instead, so
# the text keeps its lines and every button keeps its 44px target.
var secondary_grid: GridContainer = null
var controls: HBoxContainer
var current_action = ""
var guard = 0.0
const SHADOW_INITIAL_GAP := 20.0
var shadow_gap = SHADOW_INITIAL_GAP
# C1819: the closest the Shadow ever got this run - the results card names it.
var closest_shadow_gap = SHADOW_INITIAL_GAP
# C1852: the TOO CLOSE band was colour only - no cue marked the moment the
# Shadow crossed into it. One warning per entry, re-armed when it backs off.
var shadow_close_cue_t = 0.0
var shadow_close_cue_armed = true
# C1824: how many times a treat bought the run breathing room from TOO CLOSE.
var shadow_reliefs = 0
var shadow_warning_active := false
var story_line = ""
var story_line_time = 0.0
var boss_hp = 4
var guardian_waver_announced = false
const GUARDIAN_SHIELD_CYCLE := 4.8
const GUARDIAN_SHIELD_OPEN_AT := 2.4
const GUARDIAN_SHOT_ALIGNMENT := 1.2
var boss_clock = 0.0
var guardian_aim=preload("res://scripts/guardian_aim.gd").new()
var shadow_bolt=preload("res://scripts/visuals/shadow_bolt.gd")
var eclipse_rings=preload("res://scripts/eclipse_rings.gd").new()
var eclipse_ring_visual=preload("res://scripts/visuals/eclipse_ring.gd")
var dunes_serpent=preload("res://scripts/visuals/dunes_serpent.gd")
var dunes_crater=preload("res://scripts/visuals/dunes_crater.gd")
var grove_branch=preload("res://scripts/visuals/grove_branch.gd")
var grove_ice=preload("res://scripts/visuals/grove_ice.gd")
var sea_whirlpool=preload("res://scripts/visuals/sea_whirlpool.gd")
var sea_gate=preload("res://scripts/visuals/sea_gate.gd")
var comet_bridge=preload("res://scripts/visuals/comet_bridge.gd")
var lantern_footprints=preload("res://scripts/visuals/lantern_footprints.gd")
var festival_decor=preload("res://scripts/visuals/festival_decor.gd").new()
var blossom_gate=preload("res://scripts/visuals/blossom_gate.gd")
var star_storm=preload("res://scripts/star_storm.gd").new()
var falling_star=preload("res://scripts/visuals/falling_star.gd")
var shield_pickup_visual=preload("res://scripts/visuals/shield_pickup.gd")
var guardian_aim_event="none"
var eclipse_ring_event="none"
var ring_ghost=null
var finale=false
var finale_stars=0
var starlight_arrival_cue_pending := false
var boss_lane = 1
var boss: MeshInstance3D
var boss_hits = 0
# W26 cycle 711: the guardian's body flashes on a landed hit - the burst,
# shake and text fired, but the guardian itself never reacted. Feel-gated;
# the state art is restored when the flash ends.
var boss_flash_t = 0.0
# W26 cycle 712: the eclipse ring pops when the closed shield absorbs a
# shot - the absorb was sound and text only, with no read on the shield
# itself. Feel-gated.
var boss_ring_pop_t = 0.0
# W26 cycle 41: red lane strip marks the guardian bolt's target lane.
var bolt_warn_strip: MeshInstance3D = null
var last_open = false
var fire_time = 0.0
var pending_advance = false
var rng = RandomNumberGenerator.new()
var meadow_visual
var palace_visual
var grove_visual
var comet_visual
var sea_visual
var dunes_visual
var world_sun: DirectionalLight3D
var visual_world_index := 0
var visual_light_enabled := false
var visual_world_ready := false

func build_tape(accent: Color) -> Node3D:
 # C2076: the personal-best tape (c66/c76) and the Daily goal tape are the same
 # checkered finish line in different colors - one builder keeps them in step.
 var tape := Node3D.new()
 var accent_mat = material(accent)
 accent_mat.emission_enabled = true
 accent_mat.emission = accent
 accent_mat.emission_energy_multiplier = 2.0
 var dark_mat = material(Color("241c30"))
 tape.set_meta("gold_mat", accent_mat)
 for r in range(2):
  for c in range(12):
   var sq = MeshInstance3D.new()
   var smesh = BoxMesh.new()
   smesh.size = Vector3(0.55, 0.06, 1.5)
   sq.mesh = smesh
   sq.material_override = accent_mat if (r + c) % 2 == 0 else dark_mat
   sq.position = Vector3(-3.025 + c * 0.55, 0.05, -0.75 + r * 1.5)
   tape.add_child(sq)
 return tape

func material(color: Color, glow = false) -> StandardMaterial3D:
 var m = StandardMaterial3D.new()
 m.albedo_color = color
 m.roughness = 0.9
 if glow:
  m.emission_enabled = true
  m.emission = color * 0.4
 return m

func box(size: Vector3, pos: Vector3, color: Color) -> MeshInstance3D:
 var m = MeshInstance3D.new()
 var mesh = BoxMesh.new()
 mesh.size = size
 m.mesh = mesh
 m.material_override = material(color)
 m.position = pos
 add_child(m)
 return m

var web_visibility_cb = null
# C2399cu: a browser tab switch is the same "the player looked away" event as
# the window blur that already pauses a run on desktop, but the web build never
# paused for it - a run kept simulating behind a hidden tab. Wire
# document visibilitychange to that same pause, so taking a call or switching
# apps comes back to a frozen run instead of one that played on.
# C2399dk: the decision the tab listener makes, pulled out so a test can cover
# it without a browser. Same rule the desktop focus-out path uses.
func hidden_tab_should_pause(hidden: bool) -> bool:
 return hidden and running and not paused

func install_web_visibility_pause():
 if not OS.has_feature("web"): return
 var doc = JavaScriptBridge.get_interface("document")
 if doc == null: return
 web_visibility_cb = JavaScriptBridge.create_callback(func(_args):
  if hidden_tab_should_pause(bool(doc.hidden)): toggle_pause())
 doc.addEventListener("visibilitychange", web_visibility_cb)

func _ready():
 Input.joy_connection_changed.connect(func(device, _connected): held_lane_sticks.erase(device))
 # Godot's default focus map includes a D-pad but no confirm button here.
 # Keep the keyboard bindings and let the south button activate focused UI.
 var confirm := InputEventJoypadButton.new()
 confirm.device = -1
 confirm.button_index = JOY_BUTTON_A
 if not InputMap.action_has_event("ui_accept", confirm):
  InputMap.action_add_event("ui_accept", confirm)
 preload("res://scripts/web_touch_cancel.gd").install()
 install_web_visibility_pause()
 rng.randomize()
 shoot_star_rng.seed = 917331
 var env = WorldEnvironment.new()
 env_world = env
 var e = Environment.new()
 e.background_mode = Environment.BG_COLOR
 e.background_color = Color("08091c")
 e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
 e.ambient_light_color = Color("b5b4dc")
 e.ambient_light_energy = 0.65
 e.tonemap_mode = Environment.TONE_MAPPER_FILMIC
 env.environment = e
 add_child(env)
 var sun = DirectionalLight3D.new()
 world_sun = sun
 sun.rotation_degrees = Vector3(-40, -25, 0)
 sun.light_energy = 1.7
 add_child(sun)
 camera = Camera3D.new()
 camera.position = Vector3(0, 4.0, 8.5)
 add_child(camera)
 camera.look_at(Vector3(0, 1.0, -10))
 camera.current = true
 _update_camera_framing()
 get_viewport().size_changed.connect(_update_camera_framing)
 ground = MeshInstance3D.new()
 var plane_mesh = PlaneMesh.new()
 plane_mesh.size = Vector2(7.2,150)
 ground.mesh = plane_mesh
 ground.position = Vector3(0,-0.05,-62)
 add_child(ground)
 for lane_x in [-1.1,1.1]:
  var guide = box(Vector3(0.035,0.02,150),Vector3(lane_x,0.025,-62),Color("acc9d3"))
  lane_guides.append(guide)
 for side in [-1, 1]:
  track_edges.append(box(Vector3(0.08, 0.08, 150), Vector3(side * 3.6, 0.02, -62), Color("ef67b9")))
 for i in range(3):
  var moon = MeshInstance3D.new()
  var sphere = SphereMesh.new()
  sphere.radius = 4.0 - i * 0.7
  sphere.height = sphere.radius * 2
  moon.mesh = sphere
  var mm = material(Color("b9b4d1"))
  mm.albedo_texture = load("res://assets/moon.jpg")
  moon.material_override = mm
  moon.position = Vector3(-12 + i * 12, 10 + i * 5, -50 - i * 15)
  add_child(moon)
  moons.append(moon)
  var glow = add_glow(moon,Color("c3b3dd"),sphere.radius*0.05)
  moon_glows.append(glow)
 player = Node3D.new()
 add_child(player)
 bunny = MochiVisual.create()
 assert(bunny != null,"Mochi visual asset is required for review")
 player.add_child(bunny)
 bunny.scale = Vector3.ONE * 0.55
 find_animator(bunny)
 hide_carrot(bunny)
 runner_variant = MeshInstance3D.new()
 runner_variant.position.y = 0.6
 player.add_child(runner_variant)
 # W26 cycle 717: a soft landing-spot shadow under Mochi - it spreads and
 # fades as she rises, so a jump's landing point reads on the road. It is
 # positional information, not juice: it tracks in every motion mode.
 player_shadow = MeshInstance3D.new()
 var shadow_disc = CylinderMesh.new()
 shadow_disc.top_radius = 0.55
 shadow_disc.bottom_radius = 0.55
 shadow_disc.height = 0.01
 shadow_disc.radial_segments = 20
 player_shadow.mesh = shadow_disc
 var shadow_mat = StandardMaterial3D.new()
 shadow_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 shadow_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
 shadow_mat.albedo_color = Color(0.02, 0.02, 0.05, 0.3)
 player_shadow.material_override = shadow_mat
 player_shadow.position = Vector3(0, 0.015, 0)
 add_child(player_shadow)
 # W26 cycle 725: a held shield read only in the HUD text - give Mochi a
 # soft ground ring while the shield is up, so the protection reads on the
 # runner herself. State information, not juice: it shows in every motion
 # mode; the gentle pulse stays feel-gated.
 player_shield_ring = MeshInstance3D.new()
 var ring_torus = TorusMesh.new()
 ring_torus.inner_radius = 0.55
 ring_torus.outer_radius = 0.72
 ring_torus.rings = 24
 ring_torus.ring_segments = 10
 player_shield_ring.mesh = ring_torus
 var ring_mat = StandardMaterial3D.new()
 ring_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 ring_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
 ring_mat.albedo_color = Color(0.45, 1.0, 0.72, 0.4)
 player_shield_ring.material_override = ring_mat
 player_shield_ring.position = Vector3(0, 0.02, 0)
 player_shield_ring.visible = false
 add_child(player_shield_ring)
 build_scenery()
 build_bridge_rail()
 build_stars()
 meadow_visual = load("res://scripts/visuals/meadow_visual.gd").new()
 add_child(meadow_visual)
 add_child(festival_decor)
 meadow_visual.bind(self)
 dunes_visual=load("res://scripts/visuals/dunes_visual.gd").new()
 add_child(dunes_visual)
 dunes_visual.bind(self)
 sea_visual=load("res://scripts/visuals/sea_visual.gd").new()
 add_child(sea_visual)
 sea_visual.bind(self)
 comet_visual=load("res://scripts/visuals/comet_visual.gd").new()
 add_child(comet_visual)
 comet_visual.bind(self)
 grove_visual=load("res://scripts/visuals/grove_visual.gd").new()
 add_child(grove_visual)
 grove_visual.bind(self)
 palace_visual=load("res://scripts/visuals/palace_visual.gd").new()
 add_child(palace_visual)
 palace_visual.bind(self)
 var layer = CanvasLayer.new()
 add_child(layer)
 var root = Control.new()
 root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 layer.add_child(root)
 overlay_root = root
 dimmer = ColorRect.new()
 dimmer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 dimmer.color = Color(0.025,0.03,0.06,0.78)
 dimmer.mouse_filter = Control.MOUSE_FILTER_IGNORE
 root.add_child(dimmer)
 opening_card=preload("res://scripts/visuals/opening_card.gd").new()
 root.add_child(opening_card)
 hud = Label.new()
 hud.position = Vector2(16, 16)
 hud.add_theme_font_size_override("font_size", 17)
 root.add_child(hud)
 story_back = ColorRect.new()
 story_back.color = Color(0, 0, 0, 0.45)
 story_back.mouse_filter = Control.MOUSE_FILTER_IGNORE
 story_back.visible = false
 root.add_child(story_back)
 status_back = ColorRect.new()
 status_back.color = Color(0, 0, 0, 0.45)
 status_back.mouse_filter = Control.MOUSE_FILTER_IGNORE
 status_back.visible = false
 root.add_child(status_back)
 # C2399av: a story clear card draws its words straight on the world. On a
 # bright chapter (Silver Dunes sand, and the pale bridge at desktop width) the
 # lower lines sat on light scenery - measured 3.67:1 on the Dunes clear in
 # C2370 and re-confirmed at 1280x800 in C2399au. Give a multi-line card the
 # same dark backing the in-run hint band already uses, sized to its own text,
 # so short in-run cues ("JUMP", lane calls) stay unplated.
 message_back = ColorRect.new()
 message_back.color = Color(0.02, 0.03, 0.02, 0.42)
 message_back.mouse_filter = Control.MOUSE_FILTER_IGNORE
 message_back.visible = false
 root.add_child(message_back)
 message = Label.new()
 message.position = Vector2(18, 145)
 message.size = Vector2(354, 170)
 message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 message.add_theme_font_size_override("font_size", 16)
 root.add_child(message)
 panel = VBoxContainer.new()
 panel.position = Vector2(25, 365)
 panel.size = Vector2(340, 310)
 root.add_child(panel)
 action = Button.new()
 action.text = "FOLLOW THE SILVER BELL"
 action.custom_minimum_size.y = 56
 action.pressed.connect(on_action)
 panel.add_child(action)
 mode_select = OptionButton.new()
 mode_select.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
 mode_select.add_theme_icon_override("arrow", preload("res://assets/visuals/ui/mode_chevron.svg"))
 mode_select.add_theme_constant_override("arrow_margin", 12)
 mode_select.get_popup().add_theme_constant_override("v_separation", 8)
 # C1880: the mode list is taller than a short landscape screen, so keep the
 # last mode reachable by pulling the popup up inside the viewport.
 mode_select.get_popup().about_to_popup.connect(func(): clamp_popup_on_screen.call_deferred(mode_select.get_popup()))
 for label in ["STORY · Moon Bridge", "CHILL", "CLASSIC", "RUSH", "CHASE", "MISSION", "DAILY"]: mode_select.add_item(label)
 mode_select.item_selected.connect(func(i):
  if running: return
  pending_advance = false
  mode = mode_names[i]
  options.last_mode = mode
  save_options()
  action.text = start_action_label()
  if is_instance_valid(opening_card) and opening_card.visible:
   message.text = illustrated_menu_text()
   adapt_layout()
  # Picking a mode leaves the current Story reset confirmation.
  fresh_button.text = "NEW STORY JOURNEY"
  fresh_button.show()
  fit_story_mode_caption()
 )
 mode_select.resized.connect(fit_story_mode_caption)
 mode_select.visibility_changed.connect(fit_story_mode_caption)
 mode_select.custom_minimum_size.y = 48
 panel.add_child(mode_select)
 secondary_grid = GridContainer.new()
 secondary_grid.columns = 1
 panel.add_child(secondary_grid)
 fresh_button = Button.new()
 var fresh = fresh_button
 fresh.text = "NEW STORY JOURNEY"
 fresh.custom_minimum_size.y = 48
 # C2215: a grid gives each column its widest child unless the child expands,
 # so every secondary action fills its column in one or two columns.
 fresh.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 fresh.pressed.connect(on_fresh_pressed)
 secondary_grid.add_child(fresh)
 sound_button = Button.new()
 sound_button.text = sound_button_label()
 sound_button.icon = SOUND_MUTED_ICON
 sound_button.custom_minimum_size.y = 44
 sound_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 sound_button.pressed.connect(toggle_sound)
 secondary_grid.add_child(sound_button)
 options_button = Button.new()
 options_button.text = "SETTINGS"
 options_button.custom_minimum_size.y = 44
 options_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 options_button.pressed.connect(open_settings)
 secondary_grid.add_child(options_button)
 stats_button = Button.new()
 stats_button.text = "THIS BROWSER STATS"
 stats_button.custom_minimum_size.y = 44
 stats_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 stats_button.pressed.connect(show_stats)
 secondary_grid.add_child(stats_button)
 menu_button = Button.new()
 menu_button.text = "DISCARD RUN & GO TO MENU"
 menu_button.custom_minimum_size.y = 44
 menu_button.pressed.connect(func(): request_discard("menu"))
 panel.add_child(menu_button)
 menu_button.hide()
 controls = HBoxContainer.new()
 controls.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
 controls.offset_top = -88
 controls.offset_bottom = -24
 controls.offset_left = 8
 controls.offset_right = -8
 root.add_child(controls)
 for entry in [["LEFT", -1], ["JUMP", 0], ["SLIDE", 2], ["RIGHT", 1], ["FIRE", 3]]:
  var btn = Button.new()
  btn.text = entry[0]
  btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
  btn.custom_minimum_size = Vector2(68, 56)
  var code: int = entry[1]
  # C2400ax: answer on the press frame. Keyboard (MOVEMENT_KEYS in _input) and
  # gamepad (PAD_ACTIONS) both act the moment the input arrives; the pads waited
  # for the thumb to lift, so a held pad did nothing and every pad lane change
  # carried the player's own hold time before it landed.
  btn.button_down.connect(func(): input_action(code))
  controls.add_child(btn)
  if code == 3: fire_button = btn
 pause_button = Button.new()
 pause_button.text = "PAUSE"
 pause_button.position = Vector2(286, 62)
 pause_button.size = Vector2(88, 44)
 pause_button.pressed.connect(toggle_pause)
 root.add_child(pause_button)
 pause_button.hide()
 status_label = Label.new()
 status_label.position = Vector2(16, 112)
 status_label.size = Vector2(350, 56) # room for two wrapped lines, stays above the progress label
 status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART # story quotes must never clip at the screen edge
 status_label.clip_text = true
 root.add_child(status_label)
 # W26 cycle 51: chain timer bar - a thin gold bar under the status line that
 # drains over the 4s chain window, so third-treat timing is readable at a
 # glance instead of parsing the numeric countdown mid-run.
 chain_track = ColorRect.new()
 chain_track.color = Color(1, 1, 1, 0.16)
 chain_track.position = Vector2(16 + (350 - 180) / 2.0, 140)
 chain_track.size = Vector2(180, 4)
 chain_track.visible = false
 root.add_child(chain_track)
 chain_bar = ColorRect.new()
 chain_bar.color = Color("ffe9a8")
 chain_bar.position = Vector2(16 + (350 - 180) / 2.0, 140)
 chain_bar.size = Vector2(180, 4)
 chain_bar.visible = false
 root.add_child(chain_bar)
 progress_label = Label.new()
 progress_label.position = Vector2(20,200)
 progress_label.size = Vector2(350,34)
 progress_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 root.add_child(progress_label)
 get_window().size_changed.connect(configure_window)
 configure_window()
 get_viewport().size_changed.connect(adapt_layout)
 get_viewport().size_changed.connect(refresh_hazard_cues)
 # C2399fu: the picker panel is sized to its longest row, so a rotation or a
 # narrower window has to re-fit it or the panel runs off the screen.
 get_viewport().size_changed.connect(fit_picker_popup_width)
 adapt_layout()
 NeonHudTheme.apply(root, {"primary": action, "pad": controls, "pause": pause_button, "hud": hud, "title": message, "status": status_label, "progress": progress_label, "dimmer": dimmer})
 # C1901: the progress line sits straight on the sky, and in portrait a bright
 # moon passed behind it, washing out the gold tracker. A dark outline keeps
 # the words readable over the sky without a panel behind them.
 progress_label.add_theme_color_override("font_outline_color", Color(0.02, 0.03, 0.02, 0.85))
 progress_label.add_theme_constant_override("outline_size", 4)
 # C1874: the theme's focus ring is a hairline that the primary button's own
 # border hides, so a keyboard or controller player could not see which card
 # control was focused. Draw a bright ring instead.
 # C1887: wheel turns over card controls scroll the summary; the column
 # itself also listens in the gaps between controls.
 panel.gui_input.connect(handle_card_wheel)
 # C2215: the secondary actions now live in a grid, so the ring and the wheel
 # follow them there, and the grid's own gaps pass the wheel to the summary.
 secondary_grid.gui_input.connect(handle_card_wheel)
 for node in card_buttons():
  node.add_theme_stylebox_override("focus", card_focus_style())
  node.gui_input.connect(handle_card_wheel)
 # C1881: the same ring on the controls a player reaches during a run, so the
 # focused control reads the same in play as it does on a card.
 for holder in [controls, hud]:
  for node in holder.get_children():
   if node is Button: node.add_theme_stylebox_override("focus", card_focus_style())
 if pause_button is Button: pause_button.add_theme_stylebox_override("focus", card_focus_style())
 var had_engine_options = FileAccess.file_exists("user://options.json") or browser_options_exist()
 load_stats()
 refresh_mode_bests()
 load_options()
 setup_audio()
 apply_system_motion()
 import_legacy_shape()
 import_legacy_data()
 import_legacy_preferences(had_engine_options)
 import_totals_once()
 restore_selected_mode()
 load_checkpoint()
 # W26 cycle 158: _ready refreshed the picker before the journey checkpoint
 # loaded - refresh again so launch shows the resume level too.
 refresh_mode_bests()
 apply_options()
 apply_world(level if mode == "story" else -1)
 show_beat("Mochi and the Moon Bridge", opening_words(), start_action_label(), true)
 print("GODOT_READY ", Engine.get_version_info().string, " animations=", animation_names)

func opening_words() -> String:
 # A player who already reunited Mochi with the Moon should not get the first-launch pitch again.
 var reunited := int(stats.get("story", {}).get("reunions", 0)) > 0
 if mode == "story" and level == 0 and reunited: return "The Moon Bridge is whole again.\nBegin another journey whenever you like."
 return NeonHudTheme.INTRO_WORDS

func hide_carrot(node: Node):
 if node is GeometryInstance3D and String(node.name).begins_with("Carrot"): node.hide()
 for child in node.get_children(): hide_carrot(child)

func find_animator(node: Node):
 if node is AnimationPlayer:
  animator = node
  animation_names.assign(animator.get_animation_list())
 for child in node.get_children():
  find_animator(child)

func play_animation(suffix: String, blend := 0.12):
 if animator == null or current_action == suffix: return
 for name in animation_names:
  if String(name).ends_with(suffix):
   if suffix == "Run" or suffix == "Idle": animator.get_animation(name).loop_mode = Animation.LOOP_LINEAR
   animator.play(name, blend)
   current_action = suffix
   return

func input_action(code: int):
 if not running or paused or (unlock and not playable_sea_exit()): return
 if code == -1 or code == 1:
  var prev = lane
  lane = clampi(lane + code, 0, 2)
  if lane != prev:
   if height < 0.05 and velocity <= 0.0 and slide_time <= 0.0 and options.sound:
    # Rapid lane taps share one foot shuffle until it finishes.
    if not audio_players.any(func(clip): return clip.has_meta("lane_shuffle")):
     sound("whoosh", 1.08 if code < 0 else 1.22, -28.0)
     audio_players.back().set_meta("lane_shuffle", true)
   if feel_allowed(): lane_lean = -float(code)
 elif code == 0:
  if height <= 0.01:
   # Several inputs can arrive before the next frame moves Mochi upward.
   if velocity <= 0.0:
    duck_lane_shuffle()
    sound("jump")
   velocity = 9.0
   jump_buffer = 0
   apex_done = false
   if feel_allowed(): squash_t = 0.18; squash_amp = 0.16; spawn_takeoff_dust(player.position)
   # W26 cycle 709: the shipped takeoff clip was never played - jumps went
   # straight to the air pose. Launch with it; the air pose follows.
   land_t = 0.0 # a fresh jump takes over from the landing clip cleanly
   if feel_allowed(): takeoff_t = 0.3; play_animation("Jump")
  else: jump_buffer = 0.12
 elif code == 2 and height > 0.01 and mode in ["story", "mission", "chase"]:
  # C2319: airborne slide input lands on touchdown instead of vanishing.
  slide_buffer = 0.12
 elif code == 2 and height <= 0.01 and mode in ["story", "mission", "chase"]:
  # A renewed input extends the same slide without stacking another cue.
  if slide_time <= 0.0:
   duck_lane_shuffle()
   sound("whoosh", 0.72, -12.0) # Grounded slide, not the run-start rush.
  land_t = 0.0 # a slide takes over from the landing clip cleanly
  slide_time = 0.65
  # W26 cycle 714: takeoff and landing already squashed (c7) - give the
  # slide entry the same weight beat, a quick flatten as Mochi drops low.
  if feel_allowed(): squash_t = 0.18; squash_amp = -0.10
  # W26 cycle 80: low whooshes sell the slide's burst of speed.
  if feel_allowed(): spawn_whoosh(-1, 0.3); spawn_whoosh(1, 0.3)
 elif code == 3 and guardian_combat() and not finale and fire_time <= 0:
  fire_time = 0.3
  # Keep the player's shot distinct from incoming guardian attacks.
  sound("whoosh", 1.45, -8.0 if last_open else -15.0) # Leave room for closed-window attack warnings.
  # W26 cycle 38: mint muzzle flash gives the guardian shot some punch.
  spawn_burst(player.position + Vector3(0, 1.4, -0.8), Color("aaffdd"), 5, 1.4, 1.2)
  # W26 cycle 708: the shipped Punch clip throws each moonlight shot - the
  # fire moment animated nothing on Mochi before. Feel-gated one-shot; the
  # shared lockout hands back to Run, or to a jump or slide, after 0.3s.
  if feel_allowed(): react_t = maxf(react_t, 0.3); play_animation("Punch")
  var shot = box(Vector3(0.1, 0.1, 0.9), Vector3(player.position.x, 1.4, -1), Color("aaffdd"))
  shot.set_meta("kind", "shot")
  entities.append(shot)

func _unhandled_key_input(event):
 if not popup_stack.is_empty():
  if event.is_pressed() and not event.is_echo():
   var top: PanelContainer = popup_stack.back()
   if event.keycode == KEY_ESCAPE: top.queue_free()
   elif popup_page_key(event.keycode) and top.has_meta("keyboard_visible_page_focus"):
    # Page keys must not leave Enter targeting an offscreen Stats action.
    focus_visible_popup_control(top.get_child(0) as ScrollContainer)
  get_viewport().set_input_as_handled()
  return
 if not event.is_pressed() or event.is_echo(): return
 if event.keycode == KEY_ESCAPE and (cancel_pause_discard() or cancel_story_reset()):
  get_viewport().set_input_as_handled()
  return
 match event.keycode:
  KEY_LEFT, KEY_A: input_action(-1)
  KEY_RIGHT, KEY_D: input_action(1)
  KEY_SPACE, KEY_UP, KEY_W: input_action(0)
  KEY_DOWN, KEY_S: input_action(2)
  KEY_F: input_action(3)
  KEY_M: toggle_sound()
  KEY_R:
   # C2284: after a run ends, a keyboard player had to Tab to the card's own
   # button to retry. R runs that button - but only when the card's action is a
   # retry, never the story beat that advances the journey, and never over a
   # discard confirmation.
   if not running and panel.visible and not paused and not pending_advance and discard_pending.is_empty():
    on_action()
  KEY_P:
   # Like controller Start, the Pause shortcut cannot bypass a confirmation.
   if discard_pending.is_empty(): toggle_pause()
  KEY_ESCAPE: toggle_pause()
  KEY_PAGEDOWN, KEY_PAGEUP, KEY_HOME, KEY_END: summary_page_key(event.keycode)

func mission_wake_seconds() -> int:
 return maxi(1, int(ceil(FROST_CROSSING_SECONDS - mission_time)))

func display_shadow_gap() -> float:
 return shadow_gap_readout(shadow_gap)

func shadow_gap_readout(gap: float) -> float:
 # Live and closest-gap readouts stay on the same side of each threshold.
 if gap > 2.5 and gap < 2.6: return 2.6
 return minf(gap, 5.9) if gap < 6.0 else gap

func rest_shadow_creep() -> void:
 # C1921: the creep's gradient covers the lower half of the screen, which is
 # where the pause and result cards put their buttons - paused in the danger
 # band, the bottom row dropped from 208 to 78 luminance, and a caught run
 # left the catch card's bottom buttons at 54. The run is frozen or over, so
 # the live danger tint rests; the shadow block brings it back on resume.
 if shadow_creep != null and is_instance_valid(shadow_creep): shadow_creep.hide()

func pause_shadow_text() -> String:
 # C2020: the live HUD row reads "Shadow 12.5m back"; the pause card said
 # "behind" for the same readout. One word for one fact.
 return "Shadow %.1fm%s" % [display_shadow_gap(), " (too close!)" if shadow_gap < 6.0 else " back"]

func shadow_warning_eta() -> String:
 var seconds: float = (shadow_gap - 6.0) / 1.1
 return "<0.1s" if seconds < 0.1 else "%.1fs" % seconds

func pause_shadow_advice() -> String:
 # C1843: between 6m and the creep's 14m start the card showed the gap and
 # said nothing about the clock behind it - the Shadow closes 1.1m a second
 # (shadow_gap -= dt * 1.1) and a treat buys 1.4m. Name both.
 if shadow_gap >= 14.0: return ""
 if shadow_gap >= 6.0:
  # C1853: the rate told the player how fast the gap closed but not how long
  # they had - the band starts at 6m, so the wait is (gap - 6) / 1.1 seconds.
  return "\nTOO CLOSE in %s · a treat buys 1.4m." % shadow_warning_eta()
 return "\nGrab treats. Shield won't stop Shadow." if shield else "\nGrab treats to push Shadow back."

func starlight_seconds_left() -> int:
 return maxi(1, ceili(star_storm.DURATION - star_storm.age))

func live_starlight_cue() -> String:
 if finale_stars == 0: return "LEFT/RIGHT UNDER STARS · SAFE TO MISS" if options.buttons else "SWIPE/← → UNDER STARS · SAFE TO MISS"
 return "%d %s CAUGHT · +%s PTS" % [finale_stars, "STAR" if finale_stars == 1 else "STARS", format_result_number(starlight_points())]

func guardian_closed_pause_text() -> String:
 if lane == boss_lane:
  return "Shield closed: you're lined up" if guardian_shot_lined_up() else "Shield closed: finish lining up"
 return "Shield closed: line up in the %s lane" % ["left", "center", "right"][boss_lane]

func ring_charge_time_left() -> float:
 return maxi(1, ceili(10.0 * (eclipse_rings.TELEGRAPH_SECONDS - eclipse_rings.telegraph_age))) / 10.0

func pause_guardian_summary() -> String:
 if finale:
  var tally := "%d %s caught" % [finale_stars, "star" if finale_stars == 1 else "stars"]
  if finale_stars > 0: tally += " · +%s bonus pts" % format_result_number(starlight_points())
  var seconds_left := starlight_seconds_left()
  # C2249: the pause card now names the ring cue C2245-C2248 added, since that
  # is the one screen a player reads mid-phase.
  var advice := "LEFT/RIGHT under stars. The bright ring is your lane. Safe to miss." if options.buttons else "Swipe/← → for bonus stars. The bright ring is your lane. Safe to miss."
  var next := "Reunion begins after Starlight." if mode == "story" else "Mission clear · Results after Starlight."
  # C1868: the starlight pause named the stars and the clock but not the
  # run's points, the same gap C1866 and C1867 closed on the other cards.
  return "%s\n%s · %s · %ds left\n%s" % [next, score_pts_text(), tally, seconds_left, advice]
 var shield_text := "Shield closed: wait"
 var bolt_warning: bool = guardian_aim_event == "warning"
 var bolt_lane: int = guardian_aim.target_lane if bolt_warning else approaching_guardian_bolt_lane()
 if eclipse_ring_event == "incoming":
  shield_text = "Ring: all lanes. JUMP/Space at the shadow bar." if options.buttons else "Ring: all lanes.\nSwipe up/Space at the shadow bar."
 elif eclipse_ring_event == "telegraph":
  var jump_input := "JUMP or Space" if options.buttons else "swipe up or Space"
  shield_text = "Ring launches in %.1fs · all lanes.\nAt the shadow bar: %s." % [ring_charge_time_left(), jump_input]
 elif bolt_lane >= 0:
  var dodge := guardian_bolt_dodge_hint(bolt_lane).to_lower()
  if lane != bolt_lane and last_open and boss_hits < 2 and guardian_bolt_blocks_lineup(bolt_lane): dodge = "line up after it passes"
  var bolt_place := "%s %s" % ["Bolt aims" if bolt_warning else "Bolt in", ["left", "center", "right"][bolt_lane]]
  if lane == bolt_lane and options.buttons:
   shield_text = "%s. As it nears:\n%s or JUMP/Space." % [bolt_place, ["RIGHT/→", "LEFT/RIGHT (← →)", "LEFT/←"][bolt_lane]]
  elif lane == bolt_lane:
   shield_text = "%s. As it nears:\n%s or swipe up/Space." % [bolt_place, ["Swipe right/→", "Side swipe/← →", "Swipe left/←"][bolt_lane]]
  else:
   shield_text = "%s: %s" % [bolt_place, dodge]
   if not bolt_warning and last_open and boss_hits < 2 and lane != bolt_lane and not guardian_bolt_blocks_lineup(bolt_lane):
    var opening := "Final hit" if boss_hp == 1 else "Shield open"
    var fire_step := "move %s, then fire" % ["left", "to center", "right"][boss_lane]
    if lane == boss_lane:
     fire_step = "tap FIRE or press F" if guardian_shot_lined_up() else "finish lining up, then fire"
    shield_text += "\n%s: %s" % [opening, fire_step]
   elif not bolt_warning and not last_open:
    var setup := "Shield closed: line up after the bolt" if guardian_bolt_blocks_lineup(bolt_lane) else guardian_closed_pause_text()
    shield_text += "\n" + setup
  if last_open and boss_hits >= 2:
   shield_text += "\n2 hits landed. Wait for next opening."
 elif last_open:
  if boss_hits >= 2:
   # This window is already spent. Read the next opening from the same
   # clock as the shield, and leave hazard advice above in priority order.
   var until_reopen := GUARDIAN_SHIELD_CYCLE + GUARDIAN_SHIELD_OPEN_AT - fmod(boss_clock, GUARDIAN_SHIELD_CYCLE)
   shield_text = "2 hits landed. Next opening in %.1fs." % (ceili(until_reopen * 10.0) / 10.0)
  else:
   var opening := "Final hit" if boss_hp == 1 else "Shield open"
   if lane == boss_lane:
    shield_text = "%s: lined up. Tap FIRE or press F." % opening if guardian_shot_lined_up() else "%s: finish lining up, then fire." % opening
   else:
    shield_text = "%s: move %s.\nThen tap FIRE or press F." % [opening, ["left", "to center", "right"][boss_lane]]
 elif boss_clock > 0.0:
  shield_text = guardian_closed_pause_text()
  var until_open := GUARDIAN_SHIELD_OPEN_AT - fmod(boss_clock, GUARDIAN_SHIELD_CYCLE)
  shield_text += "\nShield opens in %.1fs." % (ceili(until_open * 10.0) / 10.0)
 var health := "Last heart" if hearts == 1 else "Hearts %d" % hearts
 # C1867: the fight summary named the boss, the hearts and the clock but not
 # the run's points, though the HUD beside it does (C1866 did the same for
 # the Shadow Comet card).
 # Keep the clock in one piece when the longer header wraps on a phone.
 var fight_clock := format_hud_elapsed(int(elapsed)).replace(" ", "\u00a0")
 return "Guardian %d / %d · %s · %s · Time\u00a0%s\n%s" % [boss_hp, guardian_max_hp(), health, score_pts_text(), fight_clock, shield_text]

func live_treat_count() -> String:
 return treat_count_text(collected)

func treat_count_text(count: int, separator := " ") -> String:
 return "%s%s%s" % [format_result_number(count), separator, "treat" if count == 1 else "treats"]

func score_pts_text() -> String:
 return "%s %s" % [format_result_number(int(score)), "pt" if int(score) == 1 else "pts"]

func pause_run_totals() -> String:
 # C1965: this line was the last one mixing separators - "28 pts - 14m - 0 treats"
 # then " · Time 1s" on the same row. The middle dot matches every other card
 # (story and mission pause, the results breakdown, the HUD chip).
 return "%s %s · %sm · %s" % [format_result_number(int(score)), "pt" if int(score) == 1 else "pts", format_result_number(int(distance)), live_treat_count()]

func pause_near_miss_line() -> String:
 # The x2/x3 near-miss bonus only shows in the pickup pop, so a paused player
 # cannot tell whether the streak is still alive.
 var left: float = 4.0 - (elapsed - near_miss_last)
 if near_miss_streak < 1 or left <= 0.0: return ""
 # Keep a live sliver distinct from an expired streak, without implying
 # that the player gets a full tenth when they resume.
 var time_left := "<0.1s" if left < 0.1 else "%.1fs" % left
 if near_miss_streak == 1:
  return "\nNear miss · %s to start an x2 streak." % time_left
 return "\nNear-miss streak x%d · %s left." % [near_miss_streak, time_left]

func pause_shadow_escape_line() -> String:
 # C1822: pausing inside TOO CLOSE told the player to grab treats but not how
 # many it takes; each treat buys 1.4m and the danger band ends at 6m.
 if not (mode == "chase" or (mode == "story" and level == 4)): return ""
 if shadow_gap >= 6.0: return ""
 var needed := ceili((6.0 - shadow_gap) / 1.4)
 return "\n%d more treat%s to clear TOO CLOSE." % [needed, "" if needed == 1 else "s"]

func pause_closest_shadow_line() -> String:
 # C1820: treats push the Shadow back, so the current gap can look comfortable
 # after a close call. Name the run's closest gap beside it.
 if not (mode == "chase" or (mode == "story" and level == 4)): return ""
 if closest_shadow_gap > 14.0: return ""
 # Right after a close call the two numbers are the same - say it once.
 if absf(closest_shadow_gap - shadow_gap) < 0.05: return ""
 return "\nClosest Shadow %.1fm." % shadow_gap_readout(closest_shadow_gap)

func pause_shadow_record_line() -> String:
 # C2199: the closest gap a Chase run survived only showed in THIS BROWSER
 # STATS. Name it while paused, now that a long card clears its buttons.
 if mode != "chase" or shadow_best_record <= 0.0: return ""
 if shadow_gap_readout(shadow_gap) <= shadow_gap_readout(shadow_best_record): return ""
 return "\nClosest survived: %.1fm to beat." % shadow_gap_readout(shadow_best_record)

func pause_best_streak_line() -> String:
 # C1804 names a live streak inside its four-second window; once that closes
 # the run's best close dodging had no pause readout (the results card only
 # arrives at the end). Show the run's best when it beats what is on screen.
 if best_near_miss_streak < 2: return ""
 if near_miss_streak >= 2 and elapsed - near_miss_last < 4.0 and near_miss_streak >= best_near_miss_streak: return ""
 return "\nBest near-miss streak x%d." % best_near_miss_streak

func pause_near_miss_total_line() -> String:
 # C1848: close dodges spaced more than four seconds apart never chain, so the
 # pause card said nothing about them even though the results card counts
 # them (c1818). Name the run total when no streak line already does.
 if not mode in ["easy", "normal", "hard", "chase"]: return ""
 if near_miss_total <= 0 or (near_miss_total == 1 and not pause_near_miss_line().is_empty()): return ""
 if near_miss_streak >= 2 and elapsed - near_miss_last < 4.0: return ""
 if best_near_miss_streak >= 2: return ""
 return "\nNear misses %d." % near_miss_total

func pause_tape_line() -> String:
 # The gold tape marks the saved best distance; name where it sits.
 if mode not in ["easy", "normal", "hard", "daily"]: return ""
 var best_m := int(stats.get(mode, {}).get("distance", 0))
 if mode == "daily" and best_m >= DAILY_GOAL: return "\nMint tape marks the %dm finish." % DAILY_GOAL
 if best_m <= 0: return ""
 var meters_to_tape: float = best_m - distance
 if meters_to_tape > 0.0 and meters_to_tape < BEST_TAPE_REVEAL_M:
  return "\nGold tape at %sm · %sm ahead." % [format_result_number(best_m), format_result_number(ceili(meters_to_tape))]
 if int(distance) == best_m:
  return "\nGold tape reached · 1m to beat best."
 return "\nGold tape at %sm%s." % [format_result_number(best_m), " · passed" if int(distance) > best_m else ""]

func pause_best_lead() -> String:
 var saved_best := int(stats.get(mode, {}).get("best", 0))
 if mode not in ["easy", "normal", "hard", "chase", "mission", "story"]: return ""
 var line := ""
 # A saved distance does not depend on having a saved score.
 if saved_best > 0:
  if int(score) < saved_best:
   if (saved_best - int(score)) * 10 <= saved_best: line = "\n%s pts to beat best." % format_result_number(saved_best - int(score) + 1)
   else: line = "\nBest: %s pts." % format_result_number(saved_best)
  elif int(score) == saved_best: line = "\nBest matched · 1 pt to beat it"
  else:
   var lead := int(score) - saved_best
   line = "\n%s %s over best." % [format_result_number(lead), "pt" if lead == 1 else "pts"]
 # C1832: Chase is won by surviving, and the pause card named only the score
 # record. Name the distance record too, with the gap when it is close.
 # C2251: the endless modes keep a distance record as well - the HUD's best line
 # shows it, but a paused player could not see how far off it was.
 if mode in ["chase", "easy", "normal", "hard"]:
  var best_m := int(stats.get(mode, {}).get("distance", 0))
  if best_m > 0:
   var meters_to_match := best_m - int(distance)
   if meters_to_match < 0:
    line += "\nDistance record · best %sm." % format_result_number(best_m)
   elif meters_to_match == 0:
    line += "\nBest distance matched · 1m to beat it."
   elif meters_to_match * 10 <= best_m:
    line += "\n%sm to beat best distance." % format_result_number(meters_to_match + 1)
   else:
    line += "\nBest distance %sm." % format_result_number(best_m)
 return pause_tape_line() + line + (pause_last_run_line() if saved_best > 0 else "")

func last_run_score_for_mode() -> int:
 # C2024: the newest recorded run of this mode, or 0 when there is none.
 for row in history:
  if not row is Dictionary: continue
  if str(row.get("mode", "")) != mode: continue
  return int(row.get("score", 0))
 return 0

func pause_last_run_line() -> String:
 # C2023: the card compared the run to your best, never to the run you played
 # before it - the player's most recent attempt is the one they are chasing
 # tonight. Name the gap to the previous run of this mode, in the same words
 # the best line already uses.
 if mode not in ["easy", "normal", "hard", "chase", "daily"]: return ""
 var previous := last_run_score_for_mode()
 if previous <= 0: return ""
 # C2028: when the last run IS the saved best, the best line above already
 # says the same thing - one comparison, not the same sentence twice.
 if previous == int(stats.get(mode, {}).get("best", 0)): return ""
 var gap := int(score) - previous
 if gap > 0: return "\n%s %s over your last run." % [format_result_number(gap), "pt" if gap == 1 else "pts"]
 if gap < 0: return "\n%s %s under your last run." % [format_result_number(-gap), "pt" if -gap == 1 else "pts"]
 return "\nMatched your last run."

func display_mode_with_pace(mode_key: String) -> String:
 # C2031: the picker now names each endless mode's pace, so the pause card -
 # the screen a player opens to remember which run they are in - says the same
 # thing instead of leaving the three modes indistinguishable.
 var pace := {"easy": "gentle", "normal": "standard", "hard": "fast"}
 if mode_key in pace: return "%s (%s)" % [display_mode(mode_key), pace[mode_key]]
 return display_mode(mode_key)

func pause_shield_status() -> String:
 # Daily and the standard endless modes end on the first unshielded collision.
 # C2085: "Shield ready" never said what it did. Name the single hit.
 return "Shield blocks 1 hit" if shield else "No shield"

func power_up_time(seconds: float) -> String:
 return "<0.1s" if seconds < 0.1 else "%.1fs" % seconds

func pause_magnet_status() -> String:
 return "Magnet %s" % power_up_time(magnet_time)

func pause_active_magnet_bonus() -> String:
 if magnet_time <= 0.0 or chain != 2 or chain_time <= 0.0: return ""
 # The bonus belongs to the chain, even if the magnet runs out first.
 if chain_time < 0.1: return "\nNext treat: +25 pts · %s left." % power_up_time(chain_time)
 return "\nNext treat: +25 pts within %s." % power_up_time(chain_time)

func pause_chain_status() -> String:
 var left: int = 3 - chain
 return "%d %s to magnet (%s)" % [left, "treat" if left == 1 else "treats", power_up_time(chain_time)]

func sound_button_label() -> String:
 # C2082: the pause card is the quick sound control, and it never named the Low
 # sound volume setting - a paused player could not tell which level was live.
 # The Settings SOUND page copies this label, so the two stay in step.
 var label := "TURN SOUND OFF" if options.sound else "TURN SOUND ON"
 if str(options.get("volume", "full")) != "full": label += " · LOW VOLUME"
 return label

func pause_gold_goal() -> String:
 var meters_left := maxi(0, 250 - int(distance))
 var treats_left := maxi(0, 10 - collected)
 if run_goal or (meters_left == 0 and treats_left == 0): return "Gold goal met!"
 return "Gold: %s to go" % gold_remaining_text(meters_left, treats_left)

func gold_remaining_text(meters_left: int, treats_left: int) -> String:
 var remaining := PackedStringArray()
 if meters_left > 0: remaining.append("%dm" % meters_left)
 if treats_left > 0: remaining.append("%d %s" % [treats_left, "treat" if treats_left == 1 else "treats"])
 return " and ".join(remaining)

func story_piece_seconds_left() -> int:
 return maxi(1, ceili(STORY_DURATIONS[level] - elapsed))

func pause_story_piece_goal() -> String:
 # The timer opens a choice; it does not award the piece yet.
 return "%ds to %s" % [story_piece_seconds_left(), story_encounter_goal(level)]

func pause_mission_summary() -> String:
 var text: String
 var health := "Last heart" if hearts == 1 else "Hearts %d" % hearts
 if mission_phase == 1:
  var crossing_controls := frost_crossing_controls()
  var crossing_left := mission_wake_seconds()
  var crossing_goal := ("Guardian wakes %ds after resume." if crossing_left <= 3 else "Dodge until Guardian wakes: %ds") % crossing_left
  text = "PAUSED - your run is frozen.\nPhase 2 / 3: Frost Crossing\n%s\n%s · %s · Elapsed %s\n%s" % [crossing_goal, health, score_pts_text(), format_hud_elapsed(int(elapsed)), crossing_controls]
 elif mission_phase == 2:
  text = "PAUSED - your run is frozen.\n" + pause_guardian_summary()
 elif mission_cores >= 6:
  text = "PAUSED - your run is frozen.\nAll six mochi found.\nFrost crossing starts on resume.\n%s · %s · Time %s" % [health, score_pts_text(), format_hud_elapsed(int(elapsed))]
  text += "\n" + mission_frost_controls()
 else:
  # C1869: the HUD names the count as found / total ("Mochi 4 / 6"); the pause
  # card named only what was left, so a paused player read a different number.
  var mochi_goal := "Mochi 5 / 6 · last one opens Frost Crossing." if mission_cores == 5 else "Mochi %d / 6 · %d left to open the crossing." % [mission_cores, 6 - mission_cores]
  # The gather phase spawns only low blocks; slide advice begins at Frost Crossing.
  text = "PAUSED - your run is frozen.\nPhase 1 / 3: Gather mochi\n%s\n%s · %s · Time %s\n%s" % [mochi_goal, health, score_pts_text(), format_hud_elapsed(int(elapsed)), "Low blocks: JUMP or Space." if options.buttons else "Low blocks: swipe up or Space."]
 # C2196: the fastest clear is the Mission's time to beat - name it while a
 # run is paused, where there is room, instead of growing the results card.
 if mission_fastest_record > 0:
  text += "\nFastest clear: %s to beat." % format_hud_elapsed(mission_fastest_record)
 return text + pause_best_lead()

func story_crossing_pause_summary() -> String:
 var crossing := "Bridge crossing: %ds left" % crossing_seconds_left()
 if playable_sea_exit():
  var safe_lane := "Moving to center" if sea_exit_moving_to_center() else "Center lane clear"
  if lane == 0: safe_lane = "RIGHT/→ to center" if options.buttons else "Swipe right/→ to center"
  elif lane == 2: safe_lane = "LEFT/← to center" if options.buttons else "Swipe left/← to center"
  # C2399o: the pause card is the one place a stopped player can read the
  # crossing's clock, and on the Storm Sea exit - the only crossing the player
  # has to steer through - it showed the percentage and the lane but not the
  # seconds, while the HUD cell behind the card counts them and the auto
  # crossings' cards say "Bridge crossing: Ns left". Name both here.
  crossing = "Crossing %d%% · %ds left · %s" % [mini(100, int(unlock_time / 5 * 100)), maxi(1, crossing_seconds_left()), safe_lane]
 var hearts_note := ""
 if playable_sea_exit(): hearts_note = " · Last heart" if hearts == 1 else " · Hearts %d" % hearts
 var paused_title := "PAUSED - Pearl saves at the exit." if playable_sea_exit() else "PAUSED - your run is frozen."
 var text := "%s\n%s\nNext: %s%s" % [paused_title, crossing, LEVEL_NAMES[level + 1], hearts_note]
 if playable_sea_exit(): return text + "\n" + pause_sea_exit_controls()
 return text + "\nNo moves needed.\n%s saves on arrival." % PIECES[level]

func story_guardian_pause_summary() -> String:
 return "PAUSED - your run is frozen.\n" + pause_guardian_summary() + pause_best_lead()

# C2271: endless runs ramp from their start speed to a cap (easy 10-23, normal
# 14-32, hard 19-38), but the runner's run cycle played at one cadence the whole
# way, so the legs skated once the ramp was a third of the way up. The cycle now
# follows the ground speed, capped so the top of the ramp does not spin.
func anim_speed_scale() -> float:
 if paused or reduced_motion(): return 0.0
 return clampf(speed / maxf(run_base_speed, 0.001), 1.0, 1.6)

func toggle_pause():
 if not running: return
 paused = not paused
 reset_discard_prompt()
 if animator: animator.speed_scale = anim_speed_scale()
 if paused:
  var focused := get_viewport().gui_get_focus_owner()
  live_focus_before_pause = focused if focused != null and (focused == pause_button or controls.is_ancestor_of(focused)) else null
  # A held gameplay touch must not deliver a jump or swipe after Resume.
  reset_touch_gesture()
  saved_banner_text = message.text if banner_time > 0.0 else ""
  progress_label.hide()
  status_label.hide()
  status_back.hide()
  if chain_bar != null:
   saved_bar_visible = chain_bar.visible
   saved_bar_x = chain_bar.size.x
   chain_bar.hide()
   if chain_track != null: chain_track.hide()
  fade_dimmer(DIMMER_ALPHA)
  rest_shadow_creep()
  # Do not let an in-flight ambient streak sweep over the frozen pause card.
  clear_ambient_star()
  # C2015: a pickup spark froze mid-flight over the dimmed world and the
  # pause card's top edge. One-shot pickup feedback clears on pause too.
  clear_pickup_sparks()
  # C2017: update_feel stops on pause, so a score or dew pulse caught in its
  # 0.3s window stayed frozen - the pause screen kept an enlarged, tinted
  # readout. Rest the live readouts instead.
  hud_pulse = 0.0
  hud_pulse_score = score
  hud.scale = Vector2.ONE
  hud.self_modulate = Color.WHITE
  progress_pulse = 0.0
  progress_pulse_dew = dew
  progress_label.scale = Vector2.ONE
  progress_label.self_modulate = Color.WHITE
  # C1922: the hit flash, the side band and the gold/phase flashes decay in
  # update_feel, which stops while paused - pausing within a third of a second
  # of a hit froze a red wash over the pause card (alpha 0.19, screen mean
  # 66/27/25 against a neutral 40/40/45). One-shot feedback clears on pause.
  clear_run_washes()
  # Resume this phrase rather than replaying the track opening.
  if music_player.playing: saved_music_position = music_player.get_playback_position()
  stop_audio()
  controls.hide()
  panel.show()
  action.text = "RESUME RUN"
  mode_select.hide()
  set_pause_exit_labels()
  fresh_button.show()
  menu_button.show()
  refresh_pause_summary()
 else:
  progress_label.show()
  status_label.show()
  fade_dimmer(0.0)
  panel.hide()
  refresh_touch_controls()
  message.text = crossing_message() if mode == "story" and unlock else ""
  if message.text == "" and saved_banner_text != "":
   message.text = saved_banner_text
  saved_banner_text = ""
  if mode == "mission" and mission_phase == 1: message.text = live_frost_crossing_controls()
  elif mode == "mission" and mission_phase == 2 and not finale and banner_time > 0.0: message.text = mission_guardian_intro()
  story_back.hide()
  if chain_bar != null and saved_bar_visible:
   chain_bar.size.x = saved_bar_x
   chain_bar.show()
   if chain_track != null: chain_track.show()
  if options.sound: resume_music()
 for moon in moons: moon.visible = options.stars and running and not paused
 pause_button.text = "RESUME" if paused else "PAUSE"
 # Resume must lay out the restored status strip, banner and objective
 # together now. Do not wait for a gameplay tick to restore their backings.
 adapt_layout()
 # Action words belong to live play. Refresh on both edges without a game tick.
 refresh_hazard_cues()
 # C1874: a card opens with its primary action focused, so a keyboard or
 # controller player can move through the buttons without a mouse first.
 if paused:
  action.grab_focus()
  show_storage_notice.call_deferred()
 elif is_instance_valid(live_focus_before_pause):
  # After the card hides, give keyboard/controller focus back to the live pad.
  # Settings may have hidden the old button; Pause is still available.
  if live_focus_before_pause.is_visible_in_tree(): live_focus_before_pause.grab_focus()
  elif pause_button.is_visible_in_tree(): pause_button.grab_focus()
  live_focus_before_pause = null

func refresh_pause_summary():
 refresh_pause_summary_text()
 # C2400bm: the paused card is the one a stopped player reads closely; on a
 # touch device it names the pad, not a key they do not have.
 message.text = touch_hint_text(message.text, touch_hints())

func refresh_pause_summary_text():
 # W26 cycle 54: pause shows the run so far, not just that it is frozen.
 # W26 cycle 111: the summary named endless pts/m/treats on every mode -
 # story/mission/chase now name their own run state (display only).
 # W26 cycle 116: pausing mid-guardian-fight showed dew/mochi - irrelevant
 # during the boss; the fight's state is guardian HP and hearts.
 if mode == "story" and unlock:
  message.text = story_crossing_pause_summary()
 elif mode == "story" and level == 4:
  # C1866: Shadow Comet was the one story pause that never named the run's
  # points, though its HUD shows them and the other story levels pause with
  # the score on the card.
  message.text = "PAUSED - your run is frozen.\nLevel %d / 6: %s\n%s · %s · Time %s\n%s  /  Hearts %d" % [level + 1, LEVEL_NAMES[level], pause_story_piece_goal(), score_pts_text(), format_hud_elapsed(int(elapsed)), pause_shadow_text(), hearts]
  message.text += pause_closest_shadow_line()
  # C1851: Chase names the treats that clear TOO CLOSE (c1822); Shadow Comet
  # runs the same Shadow and the same 1.4m a treat, and never did.
  message.text += pause_shadow_escape_line()
  message.text += pause_shadow_advice()
  message.text += pause_best_lead()
 elif mode == "story" and level == 5:
  message.text = story_guardian_pause_summary()
 elif mode == "story":
  var goal: String = "Launch pad: %d / 6 dew" % mini(dew, 6) if level == 0 else pause_story_piece_goal()
  if level == 0 and dew == 4: goal = "Launch pad: 2 dew drops left"
  elif level == 0 and dew == 5: goal = "1 dew drop left, then take the vial"
  elif level == 0 and dew >= MEADOW_DEW_GOAL: goal = "Moon Dew Vial ready on resume"
  # C2242: the Meadow's pause card carried the same dead "Bridge 0 of 5" cell
  # and left out the points it earns, while every later chapter shows them.
  var carried := "Bridge %d of 5 · %s" % [pieces.size(), score_pts_text()] if level > 0 else score_pts_text()
  # C2399ay: the last row of this card was the only one still using " / "
  # separators, padded with double spaces, one line under a row that uses
  # " · " - so one card carried two separator styles. The mission pause card
  # and every other results row use the middle dot.
  message.text = "PAUSED - your run is frozen.\nLevel %d / 6: %s\n%s · Time %s\nHearts %d · %s" % [level + 1, LEVEL_NAMES[level], goal, format_hud_elapsed(int(elapsed)), hearts, carried]
  if level > 0: message.text += pause_best_lead()
 elif mode == "mission":
  message.text = pause_mission_summary()
 elif mode == "daily":
  var last_clear := str(stats.get("daily_last_date", ""))
  var retry := last_clear == daily_date()
  var yesterday := date_days_ago(1)
  var streak := int(stats.get("daily_streak", 0))
  var remaining := maxi(0, DAILY_GOAL - int(distance))
  var current_route: bool = rng.seed == daily_seed()
  var ritual := "Daily replay: %dm to finish" % remaining if retry else "Daily Ritual: %dm to clear" % remaining
  if not current_route:
   ritual = "Prior replay: %dm to finish" % remaining if retry else "Prior route: %dm to today's clear" % remaining
  if remaining > 0 and streak > 0 and not last_clear.is_empty() and last_clear < yesterday and current_route:
   ritual = "%dm to streak day 1" % remaining
  elif remaining > 0 and last_clear.is_empty() and streak == 0 and current_route:
   ritual = "%dm to start a streak" % remaining
  elif remaining > 0 and last_clear == yesterday and streak > 0 and current_route:
   ritual = "%dm to streak day %s" % [remaining, format_result_number(streak + 1)]
  var best_pts := int(stats.get("daily", {}).get("best", 0))
  # Daily is the one mode won by distance, yet its pause card was also the
  # only one that never named the distance run so far. Use the same
  # pts - m - treats line as Chill, Classic, Rush and Chase.
  var totals := "%s · Time %s" % [pause_run_totals(), format_hud_elapsed(int(elapsed))]
  var protection := "Shield blocks 1 hit" if shield else "No shield"
  message.text = "PAUSED - your run is frozen.\n%s · %s\n%s" % [ritual, protection, totals]
  if magnet_time > 0.0: message.text += "\n" + pause_magnet_status()
  elif chain > 0 and chain_time > 0.0: message.text += "\n" + pause_chain_status()
  message.text += pause_tape_line()
  if retry:
   var needs_first_score: bool = best_pts <= 0 and int(score) <= 0 and current_route
   if needs_first_score:
    message.text += "\nClear kept · Set your first score."
   elif streak > 1:
    message.text += "\nToday's clear and %s-day streak are kept." % format_result_number(streak)
   else:
    message.text += "\nToday's clear is kept."
  if not retry and best_pts > 0 and int(score) > best_pts:
   var lead := int(score) - best_pts
   message.text += "\n%s %s over Daily best." % [format_result_number(lead), "pt" if lead == 1 else "pts"]
  elif not retry and best_pts > 0 and int(score) == best_pts:
   message.text += "\nDaily best matched · 1 pt to beat it"
  elif not retry and best_pts > 0 and (best_pts - int(score)) * 10 <= best_pts:
   message.text += "\n%s pts to beat Daily best" % format_result_number(best_pts - int(score) + 1)
  elif not retry and best_pts > 0:
   message.text += "\nBest Daily score: %s pts" % format_result_number(best_pts)
  if retry and best_pts > 0:
   var ahead := int(score) - best_pts
   if ahead > 0:
    message.text += "\n%s %s over Daily best." % [format_result_number(ahead), "pt" if ahead == 1 else "pts"]
   elif ahead == 0:
    message.text += "\nDaily best matched · 1 pt to beat it"
   elif -ahead * 10 <= best_pts or (remaining > 0 and remaining <= 25 and current_route):
    message.text += "\n%s pts to beat Daily best" % format_result_number(1 - ahead)
   else:
    message.text += "\nBest Daily score: %s pts" % format_result_number(best_pts)
  message.text += pause_last_run_line()
 elif mode == "chase":
  var danger := "Last heart  /  %s" % pause_shadow_text() if hearts == 1 else "%s  /  Hearts %d" % [pause_shadow_text(), hearts]
  message.text = "PAUSED - your run is frozen.\n%s\n%s\nTime %s · %s" % [danger, pause_run_totals(), format_hud_elapsed(int(elapsed)), pause_gold_goal()]
  message.text += pause_closest_shadow_line()
  message.text += pause_shadow_record_line()
  message.text += pause_shadow_escape_line()
  if guard > 0.0:
   # Never round this short window up; it only blocks hits, not a catch.
   var guard_left := "%.1fs" % (floorf(guard * 10.0) / 10.0) if guard >= 0.1 else "<0.1s"
   message.text += "\nHit protection: %s · Doesn't stop Shadow." % guard_left
  var power_ups := PackedStringArray()
  if shield: power_ups.append(pause_shield_status())
  if magnet_time > 0.0: power_ups.append(pause_magnet_status())
  elif chain > 0 and chain_time > 0.0: power_ups.append(pause_chain_status())
  if not power_ups.is_empty(): message.text += "\n" + " · ".join(power_ups)
  message.text += pause_active_magnet_bonus()
  message.text += pause_shadow_advice()
  message.text += pause_near_miss_line()
  message.text += pause_best_streak_line()
  message.text += pause_near_miss_total_line()
  message.text += pause_best_lead()
 else:
  var power_ups := pause_shield_status()
  if magnet_time > 0.0: power_ups += " · " + pause_magnet_status()
  elif chain > 0 and chain_time > 0.0: power_ups += " · " + pause_chain_status()
  message.text = "PAUSED - your run is frozen.\n%s · %s\n%s\nTime %s · %s" % [display_mode_with_pace(mode), power_ups, pause_run_totals(), format_hud_elapsed(int(elapsed)), pause_gold_goal()]
  message.text += pause_active_magnet_bonus()
  message.text += pause_near_miss_line()
  message.text += pause_best_streak_line()
  message.text += pause_near_miss_total_line()
  message.text += pause_best_lead()
  # C2281: the results card names the top speed the run reached (C2277); the
  # pause card is where a player checks how a run is going while it is still
  # live, so it names the same number.
  if top_speed_reached >= run_base_speed + 2.0:
   message.text += "\nTop speed: %d m/s" % int(round(top_speed_reached))

func reset_discard_prompt():
 discard_pending = ""
 daily_discard_context_shown = []
 fresh_button.text = "NEW STORY JOURNEY"
 menu_button.text = "DISCARD RUN & GO TO MENU"

func set_pause_exit_labels(destination := "") -> void:
 var ending_starlight: bool = finale and (mode == "story" or (mode == "mission" and boss_hp <= 0))
 if ending_starlight:
  fresh_button.text = "END STARLIGHT & RESTART?" if destination == "restart" else "END STARLIGHT & RESTART"
  menu_button.text = "END STARLIGHT & EXIT?" if destination == "menu" else "END STARLIGHT & GO TO MENU"
 else:
  fresh_button.text = "DISCARD & RESTART?" if destination == "restart" else "RESTART RUN"
  menu_button.text = "DISCARD & EXIT TO MENU?" if destination == "menu" else "DISCARD RUN & GO TO MENU"

func cancel_pause_discard() -> bool:
 if not running or not paused or discard_pending.is_empty() or not popup_stack.is_empty(): return false
 reset_discard_prompt()
 action.text = "RESUME RUN"
 pause_button.text = "RESUME"
 set_pause_exit_labels()
 refresh_pause_summary()
 adapt_layout()
 if summary_scrolls(): summary_page_key(KEY_HOME)
 action.grab_focus()
 return true

func cancel_story_reset() -> bool:
 if running or not popup_stack.is_empty() or mode_select.get_popup().visible: return false
 if not fresh_button.is_visible_in_tree() or fresh_button.text != "ERASE STORY SAVE & RESTART?": return false
 fresh_button.text = "NEW STORY JOURNEY"
 if opening_card.visible: message.text = illustrated_menu_text()
 adapt_layout()
 # Return to the safe primary action, not the now disarmed reset button.
 action.grab_focus()
 return true

func on_fresh_pressed():
 if paused:
  request_discard("restart")
  return
 # W26 cycle 190: one tap on NEW JOURNEY used to wipe a saved story
 # checkpoint with no warning - the pause discard flow double-checks, so
 # gate the reset the same way when a journey is in progress.
 if level > 0 and fresh_button.text != "ERASE STORY SAVE & RESTART?":
  fresh_button.text = "ERASE STORY SAVE & RESTART?"
  if is_instance_valid(opening_card) and opening_card.visible and level < LEVEL_NAMES.size():
   var piece_label := "piece" if pieces.size() == 1 else "pieces"
   # C2400bs: a phone has no Esc key and no B button, and this is the one
   # warning that guards a destructive press - name the way out that exists.
   var cancel_line := "Cancel: Esc, B / Circle, or switch modes."
   if touch_hints():
    cancel_line = "Cancel: pick another mode, or leave this menu."
   message.text = "Mochi and the Moon Bridge\n\nErase Story save at %s?\nLose %d %s. Restart in %s.\n%s" % [LEVEL_NAMES[level], pieces.size(), piece_label, LEVEL_NAMES[0], cancel_line]
   adapt_layout()
  return
 mode = "story"
 mode_select.select(0)
 level = 0
 pieces = []
 pending_advance = false
 save_checkpoint()
 stop_audio() # A new journey starts without the previous card sound.
 start_level()

func discard_guardian_goal() -> String:
 return "Keep Run: %d %s to beat the Guardian." % [boss_hp, "hit" if boss_hp == 1 else "hits"]

func daily_discard_context() -> Array:
 return [daily_date(), str(stats.get("daily_last_date", "")), int(stats.get("daily_streak", 0)), rng.seed]

func request_discard(destination: String):
 if not running or not paused: return
 var daily_context := daily_discard_context() if mode == "daily" else []
 # Do not confirm yesterday's wording if the route or clear status changed.
 if discard_pending != destination or daily_context != daily_discard_context_shown:
  discard_pending = destination
  daily_discard_context_shown = daily_context
  action.text = "KEEP RUN"
  pause_button.text = action.text
  set_pause_exit_labels(destination)
  var daily_replay: bool = mode == "daily" and str(stats.get("daily_last_date", "")) == daily_date()
  var prompt := "Return to the main menu?"
  if destination == "menu" and mode == "daily":
   prompt = "Exit Daily replay to menu?" if daily_replay else "Exit Daily run to menu?"
  if destination == "menu" and mode in ["easy", "normal", "hard", "mission", "chase"]:
   prompt = "Exit %s to the main menu?" % display_mode(mode).capitalize()
  if destination == "menu" and mode == "story":
   prompt = "Exit Story Level %d to the main menu?" % (level + 1)
  if destination == "restart":
   prompt = "Restart Level %d: %s?" % [level + 1, LEVEL_NAMES[level]] if mode == "story" else "Restart from the beginning?"
   if mode == "daily":
    var route_note := "Restart at 0m on the same route." if rng.seed == daily_seed() else "Restart at 0m on today's new route."
    var daily_title := "Restart the Daily replay?" if daily_replay else "Restart the Daily run?"
    prompt = daily_title + "\n" + route_note
   if mode in ["easy", "normal", "hard"]: prompt = "Restart %s at 0m?" % display_mode(mode).capitalize()
   if mode == "mission": prompt = "Restart the Mission?"
   if mode == "chase": prompt = "Restart the Chase?"
  var frost_crossing_open: bool = mode == "mission" and mission_phase == 1
  if frost_crossing_open:
   prompt = "Restart Mission from the mochi hunt?" if destination == "restart" else "Exit Frost Crossing to the menu?"
  var cleared_mission: bool = mode == "mission" and finale and boss_hp <= 0
  var ending := "Your current attempt will end."
  if mode == "daily":
   var left := DAILY_GOAL - int(distance)
   if left > 0:
    if rng.seed == daily_seed():
     ending = ("Keep Run: %dm to finish the replay." if daily_replay else "Keep Run: %dm to clear today.") % left
    else:
     ending = ("Prior replay: %dm to finish." if daily_replay else "Prior route: %dm to today's clear.") % left
  if mode in ["easy", "normal", "hard", "chase"] and chain == 2 and chain_time > 0.0 and magnet_time <= 0.0:
   ending = "Keep Run: 1 treat to a magnet."
  if (mode == "chase" or (mode == "story" and level == 4 and not unlock)) and shadow_gap < 6.0:
   ending = "Keep Run: Shadow close. Grab treats."
  if mode in ["easy", "normal", "hard", "chase"] and not run_goal:
   var gold_meters_left := maxi(0, 250 - int(distance))
   var gold_treats_left := maxi(0, 10 - collected)
   var near_gold := gold_meters_left <= 25 and gold_treats_left <= 2
   var made_gold_progress := int(distance) > 0 or collected > 0
   if gold_meters_left + gold_treats_left > 0 and (near_gold or (made_gold_progress and ending == "Your current attempt will end.")):
    ending = "Keep Run: %s to Gold." % gold_remaining_text(gold_meters_left, gold_treats_left)
  if cleared_mission: ending = "Keep Run: results in %ds." % starlight_seconds_left()
  elif frost_crossing_open:
   var crossing_left := mission_wake_seconds()
   ending = "Keep Run: Guardian wakes in %ds." % crossing_left
  elif mode == "mission" and mission_phase == 2 and boss_hp > 0:
   ending = discard_guardian_goal()
  elif mode == "mission" and mission_phase == 0 and mission_cores < 6:
   ending = "Keep Run: %d mochi to Frost Crossing." % (6 - mission_cores)
  elif mode == "story" and finale: ending = "Keep Run: %ds to Reunion." % starlight_seconds_left()
  elif mode == "story" and level == 5 and boss_hp > 0: ending = discard_guardian_goal()
  elif mode == "story" and (level in [1, 2, 3] or (level == 4 and (story_piece_seconds_left() <= 3 or shadow_gap >= 6.0))):
   ending = "Keep Run: %s." % pause_story_piece_goal()
  elif mode == "story" and level == 0:
   var dew_needed: int = 6 - dew
   ending = "Keep Run: Moon Dew Vial ready." if dew_needed <= 0 else "Keep Run: %d dew %s, then take the vial." % [dew_needed, "drop" if dew_needed == 1 else "drops"]
  var crossing_unsaved: bool = mode == "story" and unlock
  message.text = prompt if crossing_unsaved else prompt + "\n" + ending
  if daily_replay:
   var saved_streak := int(stats.get("daily_streak", 0))
   message.text += "\nToday's clear and %s-day streak are kept." % format_result_number(saved_streak) if saved_streak > 0 else "\nToday's clear is kept."
  elif mode == "daily":
   var last_clear := str(stats.get("daily_last_date", ""))
   var yesterday := date_days_ago(1)
   var streak := int(stats.get("daily_streak", 0))
   if last_clear == yesterday:
    if streak == 1: message.text += "\nClear today for a 2-day streak."
    elif streak >= 2: message.text += "\nDay %s is still possible with a clear today." % format_result_number(streak + 1)
   elif streak > 0 and not last_clear.is_empty() and last_clear < yesterday:
    message.text += "\nClear today to restart at day 1."
   elif last_clear.is_empty() and streak == 0:
    message.text += "\nDay 1 is still possible with a clear today."
  if mode == "daily" and elapsed > 0.0:
   var best_daily := int(stats.get("daily", {}).get("best", 0))
   if int(score) > best_daily:
    var daily_record := "First Daily score: %s %s." if best_daily == 0 else "New Daily best: %s %s."
    message.text += "\n" + (daily_record % [format_result_number(int(score)), "pt" if int(score) == 1 else "pts"])
  if mode == "daily" and shield:
   message.text += "\nRestart loses your mint shield." if destination == "restart" else "\nExit loses your mint shield."
  if run_goal and mode in ["easy", "normal", "hard", "chase"]:
   message.text += "\nYour Gold will count in Browser Stats."
  var record_preview: bool = mode in ["easy", "normal", "hard", "chase", "mission"] or (mode == "story" and not finale)
  if record_preview and elapsed > 0.0:
   var saved_best := int(stats.get(mode, {}).get("best", 0))
   if int(score) > saved_best:
    var score_note := "%s %s will set your first record." if saved_best == 0 else "%s %s will count as a new best."
    message.text += "\n" + (score_note % [format_result_number(int(score)), "pt" if int(score) == 1 else "pts"])
   if mode in ["easy", "normal", "hard", "chase"]:
    var saved_distance := int(stats.get(mode, {}).get("distance", 0))
    if saved_distance > 0 and int(distance) > saved_distance:
     message.text += "\nNew distance best of %sm still counts." % format_result_number(int(distance))
  if destination == "restart" and mode == "mission":
   if frost_crossing_open: message.text += "\nGather all 6 mochi again."
   elif mission_phase > 0: message.text += "\nRestart at 0 of 6 mochi."
   elif mission_cores > 0: message.text += "\nLose %d mochi. Restart at 0 of 6." % mission_cores
  var story_starlight: bool = mode == "story" and finale
  if story_starlight: message.text += "\nEnding now skips the Reunion."
  if cleared_mission: message.text += "\nMission clear counts in Browser Stats."
  if (cleared_mission or story_starlight) and finale_stars > 0:
   message.text += "\nScore keeps %d %s (+%s pts)." % [finale_stars, "star" if finale_stars == 1 else "stars", format_result_number(starlight_points())]
  elif (cleared_mission or story_starlight) and finale_stars == 0:
   # C2251: a Starlight that caught nothing said nothing about stars at all,
   # while any catch was named. Say the phase was bonus only, so a player who
   # caught none is not left wondering what they missed.
   message.text += "\nStarlight: no stars this time. Bonus only."
  if not cleared_mission and destination == "menu" and mode == "mission":
   if frost_crossing_open: message.text += "\nNext Mission: gather all 6 mochi again."
   elif mission_phase > 0: message.text += "\nYour next Mission starts at 0 of 6 mochi."
   elif mission_cores > 0: message.text += "\nLose %d mochi. Next Mission starts at 0 of 6." % mission_cores
  var restarting_chase: bool = destination == "restart" and mode == "chase"
  if restarting_chase:
   message.text += "\nShadow: %.1fm now, %dm on restart." % [display_shadow_gap(), int(SHADOW_INITIAL_GAP)]
  if mode in ["easy", "normal", "hard", "chase"]:
   var depart := "Restart" if destination == "restart" else "Exit"
   if shield and magnet_time > 0.0: message.text += "\n%s loses shield and magnet." % depart
   elif shield: message.text += "\n%s loses your shield." % depart
   elif magnet_time > 0.0: message.text += "\n%s loses your magnet." % depart
  if restarting_chase and hearts < STARTING_HEARTS:
   message.text += "\nRestart refills to %d hearts." % STARTING_HEARTS
  if destination == "menu" and mode == "story":
   message.text += ("\nCheckpoint kept: %s.\n%d of %d bridge pieces kept." % [LEVEL_NAMES[level], pieces.size(), PIECES.size()]) if level > 0 else "\nNo Story checkpoint yet."
  if destination == "restart" and mode == "story" and not pieces.is_empty():
   message.text += ("\n%d of %d bridge pieces kept." % [pieces.size(), PIECES.size()])
  if crossing_unsaved:
   var crossing_left := crossing_seconds_left()
   var save_note := "Finish the crossing to save it."
   if playable_sea_exit():
    save_note = ["Keep Run: move right to center.", "Keep Run: stay in the center.", "Keep Run: move left to center."][lane]
    if sea_exit_moving_to_center(): save_note = "Keep Run: finish moving to center."
   elif crossing_left in [1, 2]:
    save_note = "Keep Run: saves in %ds." % crossing_left
   message.text += "\nYou lose the unsaved %s.\n%s" % [PIECES[level], save_note]
  adapt_layout()
  return
 if destination == "restart":
  if elapsed > 0:
   if mode == "story": record_story_attempt(story_discard_outcome(true))
   else: record_endless_attempt(endless_discard_outcome(true))
  start_level()
 else: return_menu()

# Story Starlight can end without reaching the reunion. Keep that distinct
# from a checkpoint discard or a completed journey in the saved attempt.
func story_discard_outcome(restarting: bool) -> String:
 if finale and boss_hp <= 0:
  return "Restarted during Starlight · Reunion skipped" if restarting else "Left during Starlight · Reunion skipped"
 return "discarded for restart" if restarting else "discarded"

# The Mission clear is earned before the optional Starlight round.
func endless_discard_outcome(restarting: bool) -> String:
 if mode == "mission" and finale and boss_hp <= 0:
  if finale_stars == 0:
   return "Mission cleared · Restarted during Starlight" if restarting else "Mission cleared · Left Starlight early"
  var action_note := "Restarted" if restarting else "Left"
  return "Mission cleared · %s with %d bonus %s" % [action_note, finale_stars, "star" if finale_stars == 1 else "stars"]
 return "discarded for restart" if restarting else "discarded"

func return_menu():
 clear_encounter()
 reset_discard_prompt()
 if elapsed > 0 and not campaign_run_recorded:
  if mode == "story": record_story_attempt(story_discard_outcome(false))
  else: record_endless_attempt(endless_discard_outcome(false))
 running = false
 paused = false
 for item in entities: item.queue_free()
 entities.clear()
 if boss: boss.queue_free(); boss = null
 if gate: gate.queue_free(); gate = null
 unlock = false
 pending_advance = false
 for foot in footprints: foot.queue_free()
 footprints.clear()
 stop_audio()
 show_beat("Mochi and the Moon Bridge", "Start in %s.\n%s\nThe vial is your first bridge piece." % [LEVEL_NAMES[0], chapter_goal_text(0)], start_action_label(), true)
 mode_select.show()
 menu_button.hide()
 pause_button.hide()

func checkpoint_pieces_text() -> String:
 return "No bridge pieces to lose yet." if pieces.is_empty() else "%d of 5 bridge pieces safe." % pieces.size()

func show_beat(title: String, words: String, label: String, illustrated_menu: bool = false):
 # C2400bm: every results/clear/retry card passes through here, so the keyboard
 # half of an input hint is dropped once, on a touch device, for all of them.
 words = touch_hint_text(words, touch_hints())
 beat_countup_target = -1
 # a beat screen cancels any run-start fade still in flight
 run_fade_t = 0.0
 if run_fade != null and is_instance_valid(run_fade): run_fade.visible = false
 if is_instance_valid(opening_card): opening_card.visible = illustrated_menu
 if is_instance_valid(reunion_card): reunion_card.hide()
 message.show()
 fade_dimmer(DIMMER_ALPHA)
 running = false
 rest_shadow_creep()
 for moon in moons: moon.hide()
 stop_audio()
 status_label.text = ""
 progress_label.text = ""
 story_back.hide()
 status_back.hide()
 if chain_bar != null:
  chain_bar.hide()
  if chain_track != null: chain_track.hide()
 menu_button.hide()
 mode_select.visible = not pending_advance
 pause_button.hide()
 hud.hide()
 # C2016: a card replaces the live HUD, so a pickup spark still in the air
 # has nowhere to land and would drift across the dimmed world beside it.
 clear_pickup_sparks()
 panel.show()
 controls.hide()
 if illustrated_menu:
  illustrated_menu_default = title + "\n\n" + words
  message.text = illustrated_menu_text()
 else:
  message.text = title + "\n\n" + words
 action.text = label
 fresh_button.visible = label != "NEW JOURNEY" and not pending_advance
 sound_button.visible = not pending_advance
 options_button.visible = not pending_advance
 stats_button.visible = not pending_advance
 adapt_layout()
 if feel_allowed():
  beat_fade_t = 0.0
  panel.modulate.a = 0.0
 else:
  panel.modulate.a = 1.0
 play_animation("Idle")
 # C1874: focus the primary action so the card is usable from a keyboard or
 # controller without clicking first.
 action.grab_focus()
 # C2399s: hold the card's action for a moment so a press already in flight
 # (a jump mashed as the run ended) does not fire it on the next frame.
 beat_guard_until_ms = Time.get_ticks_msec() + 350
 show_storage_notice.call_deferred()

func on_action():
 if paused:
  toggle_pause()
  return
 # C2399s: a card that just appeared ignores the press that was already in
 # flight. Without this, mashing jump through a fall restarted the run on the
 # frame the results card showed and the player never saw their score.
 # The stamp is consumed by the activation it belongs to, so a programmatic
 # call made just after a real press is never mistaken for that press.
 var accept_recent: bool = Time.get_ticks_msec() - last_accept_ms < 120
 last_accept_ms = 0
 if not running and Time.get_ticks_msec() < beat_guard_until_ms and accept_recent: return
 if pending_advance:
  stop_audio() # Clear the card sound without changing the saved music position.
  begin_unlock()
  return
 # An immediate retry should not carry the result cue into the new run.
 stop_audio()
 start_level()

# W14: each story moon plays its own variation of the 46 s loop (plan week 14).
const WORLD_MUSIC=["res://assets/music.wav","res://assets/music_dunes.wav","res://assets/music_grove.wav","res://assets/music_sea.wav","res://assets/music_comet.wav","res://assets/music_palace.wav"]
func apply_music():
 var world_index: int = level if mode == "story" else visual_world_index if mode == "mission" else 0
 var path = WORLD_MUSIC[world_index]
 if music_player.stream==null or music_player.stream.resource_path!=path:
  var was_playing=music_player.playing
  music_player.stream=load_music_loop(path)
  saved_music_position = 0.0
  # A fresh world can start from a silent menu or retry card.
  music_fade_t = 1.0 if options.sound else 0.0
  music_player.volume_db = (-40.0 + volume_offset()) if options.sound else (-16.0 + volume_offset())
  if was_playing and music_allowed(): music_player.play()

# C2285: the Daily card said the route lasts until local midnight without saying
# how long that is; a player deciding whether to start now wants the clock.
func daily_route_eta() -> String:
 var now := Time.get_time_dict_from_system()
 var left: int = 86400 - (int(now.hour) * 3600 + int(now.minute) * 60 + int(now.second))
 var hours: int = left / 3600
 var mins: int = (left % 3600) / 60
 if hours > 0: return "%dh %dm" % [hours, mins]
 return "%dm" % maxi(1, mins)

func daily_date() -> String:
 var d = Time.get_date_dict_from_system()
 return "%04d-%02d-%02d" % [d.year, d.month, d.day]

# W26 cycle 106: the daily ritual tracks a consecutive-day streak.
func date_days_ago(n: int) -> String:
 # Note: get_date_dict_from_system() ignores a passed timestamp (Godot 4), so
 # do calendar math on the local today via the UTC round-trip instead.
 var today = Time.get_date_dict_from_system()
 var unix0 = Time.get_unix_time_from_datetime_dict({"year": today.year, "month": today.month, "day": today.day, "hour": 0, "minute": 0, "second": 0})
 var d = Time.get_date_dict_from_unix_time(unix0 - n * 86400)
 return "%04d-%02d-%02d" % [d.year, d.month, d.day]

func daily_seed() -> int:
 return hash(daily_date()) & 0x7fffffff

func start_level(play_start_cue: bool = true):
 live_focus_before_pause = null
 saved_music_position = 0.0
 if is_instance_valid(opening_card): opening_card.hide()
 if gate: gate.queue_free(); gate = null
 if is_instance_valid(reunion_card): reunion_card.hide()
 message.show()
 sound_button.show()
 options_button.show()
 stats_button.show()
 progress_label.show()
 status_label.show()
 options.last_mode = mode
 save_options()
 mode_select.select(mode_names.find(mode))
 reset_discard_prompt()
 campaign_run_recorded = false
 # W26 cycle 85: RETRY hit during the score count-up (c84) must cancel it,
 # or it keeps overwriting message.text into the fresh run.
 beat_countup_target = -1
 # A quick retry should not carry the previous run's colors or floating feedback.
 clear_run_washes()
 # The new camera starts centered even after a rapid retry from a hit.
 shake = 0.0
 camera.position = FEEL_CAMERA_BASE
 # Lay out the new world's sky and scenery from its normal starting view.
 _update_camera_framing()
 # Restart upright, without blending in a flinch, jump or wriggle from the old run.
 react_t = 0.0
 takeoff_t = 0.0
 land_t = 0.0
 lane_lean = 0.0
 squash_t = 0.0
 squash_amp = 0.0
 player.rotation.z = 0.0
 player.scale = Vector3.ONE
 play_animation("Run", 0.0)
 # A score or dew pulse must belong to this attempt, not the last pickup.
 hud_pulse = 0.0
 hud_pulse_score = 0
 hud.scale = Vector2.ONE
 hud.self_modulate = Color.WHITE
 progress_pulse = 0.0
 progress_pulse_dew = 0
 progress_label.scale = Vector2.ONE
 progress_label.self_modulate = Color.WHITE
 clear_transient_feel()
 if mode == "daily": rng.seed = daily_seed()
 clear_encounter()
 for item in entities: item.queue_free()
 entities.clear()
 fade_dimmer(0.0, true)
 dimmer.hide()
 # W26 cycle 88: fade the world in on run start.
 if feel_allowed():
  if run_fade == null:
   run_fade = ColorRect.new()
   run_fade.color = Color(0.025, 0.03, 0.06, 1.0)
   run_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
   run_fade.set_anchors_preset(Control.PRESET_FULL_RECT)
   overlay_root.add_child(run_fade)
   # The scenery fades in; input labels are readable from the first frame.
   overlay_root.move_child(run_fade, hud.get_index())
  run_fade_t = 0.35
  run_fade.modulate.a = 1.0
  run_fade.visible = true
 running = true
 pending_advance = false
 unlock = false
 run_goal = false
 treat_goal_announced = false
 dist_goal_announced = false
 jump_scored.clear()
 for foot in footprints: foot.queue_free()
 footprints.clear()
 hud.show()
 pause_button.show()
 pause_button.text = "PAUSE"
 paused = false
 panel.hide()
 refresh_touch_controls()
 apply_options()
 adapt_layout()
 elapsed = 0
 score = 0
 distance = 0
 collected = 0
 chain = 0
 dist_mark = 0
 chain_time = 0
 chain_bonus = 0
 chain_reward_time = 0.0
 jump_bonus = 0
 risk_bonus = 0
 pickup_feedback_time = 0
 pickup_feedback = ""
 last_hit_kind = ""
 dew_prompt_shown = false
 early_bee_done = false
 path_half_announced = false
 l4_first_wave_done = false
 run_best_at_start = int(stats.get(mode, {}).get("best", 0))
 new_best_announced = false
 if best_tape != null and is_instance_valid(best_tape): best_tape.queue_free()
 best_tape = null
 best_tape_dist = int(stats.get(mode, {}).get("distance", 0)) if mode in ["easy", "normal", "hard", "daily"] else -1
 if goal_tape != null and is_instance_valid(goal_tape): goal_tape.queue_free()
 goal_tape = null
 # Daily finishes at 300m even if a long frame records 301m or more. Keep
 # one mint finish line, and draw gold only for an earlier reachable record.
 if mode == "daily" and best_tape_dist >= DAILY_GOAL: best_tape_dist = -1
 goal_tape_dist = DAILY_GOAL if mode == "daily" else -1
 shield = false
 shield_time = 12
 magnet_time = 0
 # The old run's fading outlines should not suggest power-ups are active.
 shield_pop_t = 0.0
 magnet_fade_t = 0.0
 if is_instance_valid(shield_bubble):
  shield_bubble.hide()
  shield_bubble.scale = Vector3.ONE
  shield_bubble.material_override.albedo_color.a = 0.22
 if is_instance_valid(magnet_ring):
  magnet_ring.hide()
  magnet_ring.scale = Vector3.ONE
  magnet_ring.material_override.albedo_color.a = 0.55
 mission_phase = 0
 mission_cores = 0
 mission_time = 0
 spawn_time = 1.5
 hearts = STARTING_HEARTS
 run_hits = 0
 frost_tick_second = 99
 near_miss_streak = 0
 near_miss_last = -99.0
 best_near_miss_streak = 0
 near_miss_total = 0
 gold_at = -1.0
 var saved_near: Dictionary = stats.get(mode, {}) if stats.get(mode) is Dictionary else {}
 best_near_miss_record = int(saved_near.get("near_best", 0))
 streak_record_announced = false
 var saved_mission: Dictionary = stats.get("mission", {}) if stats.get("mission") is Dictionary else {}
 mission_fastest_record = int(saved_mission.get("fastest", 0))
 mission_new_fastest = false
 var saved_chase: Dictionary = stats.get("chase", {}) if stats.get("chase") is Dictionary else {}
 shadow_best_record = float(saved_chase.get("closest", 0.0))
 shadow_caught_this_run = false
 dew = 0
 height = 0
 velocity = 0
 jump_buffer = 0
 slide_buffer = 0
 slide_time = 0
 fire_time = 0
 reset_touch_gesture()
 short_swipe_hinted = false
 lane = 1
 prev_lane = lane
 speed = 16 if mode == "story" and level == 4 else 10 if mode == "easy" else 19 if mode == "hard" else 14 if mode != "story" else 12
 run_base_speed = speed
 top_speed_reached = speed
 magnets_taken = 0
 shields_taken = 0
 shield_saves = 0
 speed_mark = 0
 top_speed_announced = false
 guard = 0
 shadow_gap = SHADOW_INITIAL_GAP
 closest_shadow_gap = SHADOW_INITIAL_GAP
 shadow_close_cue_t = 0.0
 shadow_close_cue_armed = true
 shadow_reliefs = 0
 shadow_warning_active = false
 boss_hp = guardian_max_hp()
 guardian_waver_announced = false
 boss_clock = 0
 guardian_aim.reset()
 guardian_aim_event="none"
 guardian_aim.warning_seconds = 0.7 if tuning.get("l5_intense", false) else 1.0
 eclipse_rings.reset()
 eclipse_rings.ring_every = 2 if tuning.get("l5_intense", false) else 3
 eclipse_ring_event="none"
 clear_ring_ghost()
 star_storm.reset()
 starlight_tick_second = 99
 finale=false
 finale_stars=0
 boss_hits = 0
 guardian_feedback = ""
 guardian_feedback_time = 0
 last_open = false
 apply_world(level if mode == "story" else 0 if mode in ["mission","daily"] else -1)
 message.text = NeonHudTheme.story_hint(level, options.buttons, touch_hints())
 if boss: boss.queue_free(); boss = null
 if mode == "story" and level == 5:
  assert(pieces.size() == 5)
  boss = create_guardian()
  # W26 cycle 830: the palace opening line (LEVEL_HINTS[5]) was dead text -
  # this tutorial overwrote it, and its "five lights" count predated the
  # guardian's 3 HP. Show the corrected line ahead of the key tutorial.
  message.text = NeonHudTheme.LEVEL_HINTS[5] + "\nThe Eclipse Key breaks one Guardian light.\nMatch its lane. Shield open: FIRE/F."
 # W26 cycle 112: the daily ritual opened with the generic endless hint
 # ("Three treats build a magnet chain") - name the actual ritual instead.
 if mode == "daily":
  # A replay uses the same seed and still ends at the ritual goal.
  var last_clear := str(stats.get("daily_last_date", ""))
  var streak := int(stats.get("daily_streak", 0))
  var yesterday := date_days_ago(1)
  var daily_open := "New route at local midnight. Goal: %dm." % DAILY_GOAL
  if last_clear == daily_date():
   if run_best_at_start > 0:
    daily_open = "Same route. Beat %s pts." % format_result_number(run_best_at_start)
   else:
    daily_open = "Same route. Set your first score."
  elif last_clear == yesterday:
   if streak > 0: daily_open = "Clear again: %dm for streak day %s." % [DAILY_GOAL, format_result_number(streak + 1)]
  elif streak > 0 and not last_clear.is_empty() and last_clear < yesterday:
   daily_open = "Missed a day. %dm starts a new streak." % DAILY_GOAL
  elif last_clear.is_empty() and streak == 0:
   # W26 cycle 1812: a first-ever Daily run named only the rollover - every
   # other mode's banner states its objective, so name the clear goal here.
   daily_open = "Clear %dm. New route at local midnight." % DAILY_GOAL
  # Daily does not spawn mint shields. Teach the actual first-hit rule.
  message.text = daily_open + "\nOne hit ends the run.\n" + NeonHudTheme.block_input_hint(options.buttons, touch_hints())
 elif mode != "story": message.text = NeonHudTheme.mode_hint(mode, options.buttons, touch_hints())
 banner_time = 7.0 if options.banners else 0.1
 story_line = STORY_INTRO_LINES[level] if mode == "story" else ""
 story_line_time = 6.0 if mode == "story" else 0.0
 apply_options()
 apply_music()
 if options.sound: resume_music()
 update_hud()
 # W26 cycle 48: run-start spark - a gold GO! pop and a small burst at Mochi's
 # feet mark the moment the run comes alive instead of the world silently
 # starting to scroll.
 if feel_allowed():
  spawn_score_pop(player.position + Vector3(0, 2.0, -1.0), "GO!", Color("ffe9a8"))
  spawn_burst(player.position + Vector3(0, 0.5, 0), Color("ffe9a8"), 8, 2.0, 2.4)
 else:
  # W26 cycle 699: text parity for the start moment (c172's rule) - reduced
  # motion and light mode got a silent scroll where full motion reads GO!.
  pickup_feedback = "GO!"
  pickup_feedback_time = 0.9
 # W26 cycle 215: the GO! moment had pop and burst (c48) but no sound -
 # a short whoosh sells the run coming alive.
 if play_start_cue: sound("whoosh")

func spawn_wave():
 var l = rng.randi_range(0, 2)
 var safe = (l + 1 + rng.randi_range(0, 1)) % 3
 var kind = "low"
 if mode == "story" and level == 0 and elapsed >= 4.0: kind = "tall" if rng.randf() > 0.75 else "low"
 if tuning.get("l0_early_bee", false) and mode == "story" and level == 0 and elapsed >= 8.0 and not early_bee_done: kind = "tall"
 if mode == "story" and level == 0 and kind == "tall": early_bee_done = true
 if mode in ["easy", "normal", "hard", "daily"]: kind = "tall" if rng.randf() > 0.45 else "low"
 if mode == "story" and level == 1: kind = "tall" if rng.randf() > 0.5 else "low"
 if (mode == "story" and level in [2,3]) or (mode == "mission" and mission_phase == 1): kind = "beam" if rng.randf() > 0.5 else "low"
 if mode == "chase" or (mode == "story" and level == 4): kind = ["low", "tall", "beam", "bridge"][rng.randi_range(0, 3)]
 if tuning.get("l4_bridge_second", false) and mode == "story" and level == 4 and not l4_first_wave_done:
  l4_first_wave_done = true
  if kind == "bridge": kind = "low"
 var size = Vector3(1.4, 0.8, 1.2) if kind == "low" else Vector3(1.4, 2.5, 1.2)
 if kind == "beam": size.y = 0.4
 if kind == "bridge": size = Vector3(5.6, 0.14, 1.6); l = 1
 if not (mode=="story" and level==5):
  var hazard = box(size, Vector3(LANES[l], 1.65 if kind == "beam" else size.y / 2, -44), hazard_color(kind))
  decorate_hazard(hazard, kind)
  hazard.set_meta("kind", kind)
  hazard.set_meta("lane", l)
  if kind == "bridge": hazard.set_meta("collapsed", false); hazard.set_meta("warned", false)
  if mode == "story" and level in [0,1,3,4] and kind == "tall": hazard.set_meta("sway", true)
  add_cue(hazard, kind)
  entities.append(hazard)
 for z in [-34, -39]:
  var orb = MeshInstance3D.new()
  var shape = SphereMesh.new()
  shape.radius = 0.23
  shape.height = 0.35
  orb.mesh = shape
  orb.position = Vector3(LANES[safe],1.0,z)
  orb.material_override = material(Color("b8ffff") if mode == "story" and level == 0 else Color("ffe4b8"), true)
  add_child(orb)
  add_glow(orb,Color(0.5,0.9,1.0,0.55) if mode == "story" and level == 0 else Color(1.0,0.8,0.4,0.5),0.025)
  orb.set_meta("kind", "orb")
  entities.append(orb)

func story_hit_name() -> String:
 if mode != "story": return ""
 match level:
  0, 1:
   if last_hit_kind == "low": return "HAY BALE" if level == 0 else "CRATER"
   if last_hit_kind == "tall": return "BEE SWARM" if level == 0 else "SERPENT"
  2:
   if last_hit_kind == "low": return "ICE PATCH"
   if last_hit_kind == "beam": return "BRANCH"
  3:
   if last_hit_kind == "low": return "LEFT WAVE" if playable_sea_exit() else "WHIRLPOOL"
   if last_hit_kind == "beam": return "RIGHT ARCH" if playable_sea_exit() else "LIGHTNING GATE"
 return ""

func bridge_retry_tip() -> String:
 return "All-lane gap: JUMP/Space as bridge falls." if options.buttons else "All-lane gap: swipe up/Space as bridge falls."

func hurt(side := 0.0):
 run_hits += 1
 if not running or paused or guard > 0: return
 # Keep the impact clear if a ground shuffle is still playing.
 duck_lane_shuffle()
 if feel_allowed(): shake = 0.5
 hit_stop(0.08)
 if shield:
  shield = false
  shield_saves += 1
  guard = 0.8
  # W26 cycle 95: route the save message through pickup_feedback - a direct
  # status_label write was recomputed by update_hud within a frame, so the
  # save text never actually displayed.
  pickup_feedback = "RING BLOCKED - SHIELD USED" if last_hit_kind == "ring" else "BOLT BLOCKED - SHIELD USED" if last_hit_kind == "bolt" else "SHIELD SAVED YOU"
  var named_hazard := story_hit_name()
  if mode == "chase" or (mode == "story" and level == 4): named_hazard = {"low": "LOW BLOCK", "beam": "ARCH", "tall": "TALL BLOCK"}.get(last_hit_kind, "")
  elif mode in ["easy", "normal", "hard"]: named_hazard = {"low": "LOW BLOCK", "tall": "TALL BLOCK"}.get(last_hit_kind, "")
  if not named_hazard.is_empty(): pickup_feedback = named_hazard + " BLOCKED · SHIELD USED"
  elif last_hit_kind == "bridge": pickup_feedback = "GAP HIT BLOCKED · SHIELD USED"
  pickup_feedback_time = 1.2
  # Distinguish the shield absorbing a hit from a pickup or lost heart.
  sound("shield_absorb", 1.28 if hearts == 1 else 1.0) # A brighter cue for a last-heart save.
  # W26 cycle 25: a save reads green, not hit-red - the red burst and red
  # flash below now fire only when the hit actually costs a heart / ends a
  # run.
  spawn_burst(player.position + Vector3(0, 0.8, 0), Color("6cffb9"), 12, 3.0, 3.4)
  # W26 cycle 703: the save fade runs for everyone - a one-shot alpha fade,
  # no motion. The expanding pop scale stays feel-gated below.
  shield_pop_t = 0.35
  return
 spawn_burst(player.position + Vector3(0, 0.8, 0), Color("ff0028"), 12, 3.0, 3.4)
 if feel_allowed():
  if hurt_flash == null:
   hurt_flash = ColorRect.new()
   hurt_flash.color = Color(1.0, 0.1, 0.15, 0.0)
   hurt_flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
   hurt_flash.set_anchors_preset(Control.PRESET_FULL_RECT)
   overlay_root.add_child(hurt_flash)
   # Keep the impact visible through the dimmer, behind the HUD and cards.
   overlay_root.move_child(hurt_flash, dimmer.get_index() + 1)
  hurt_flash_t = 0.3
  hurt_flash.visible = true
 # W26 cycle 700: the side band that points at the hazard that landed was
 # full-motion only - reduced motion and light mode got the -1 HEART text
 # but not the direction. Give everyone the same one-shot side band: a
 # single 0.35s fade, no pulse, no shake. The full-screen red hurt_flash
 # stays feel-gated.
 if side != 0.0:
  if hurt_edge == null:
   hurt_edge = ColorRect.new()
   hurt_edge.color = Color(1.0, 0.1, 0.15, 0.0)
   hurt_edge.mouse_filter = Control.MOUSE_FILTER_IGNORE
   overlay_root.add_child(hurt_edge)
   var underlay := hurt_flash if is_instance_valid(hurt_flash) else dimmer
   overlay_root.move_child(hurt_edge, underlay.get_index() + 1)
  if side < 0:
   hurt_edge.anchor_left = 0.0
   hurt_edge.anchor_right = 0.38
  else:
   hurt_edge.anchor_left = 0.62
   hurt_edge.anchor_right = 1.0
  hurt_edge.anchor_top = 0.0
  hurt_edge.anchor_bottom = 1.0
  hurt_edge.offset_left = 0
  hurt_edge.offset_right = 0
  hurt_edge.offset_top = 0
  hurt_edge.offset_bottom = 0
  hurt_edge_t = 0.35
  hurt_edge.visible = true
 if mode in ["easy", "normal", "hard", "daily"]:
  # W26 cycle 94: name the remedy for the hazard that ended the run.
  var advice: String = {"beam": "Overhead arch: use SLIDE as it nears.", "low": "Low block: JUMP or Space as it nears.", "tall": "Tall block: use LEFT/RIGHT, don't jump.", "bridge": "Jump the collapsing bridge.", "ring": "Jump the shadow bar."}.get(last_hit_kind, "Jump low blocks. Dodge tall blocks.")
  if last_hit_kind == "beam" and not options.buttons: advice = "Overhead arch: swipe down to slide."
  if last_hit_kind == "low" and not options.buttons: advice = "Low: swipe up or press Space as it nears."
  if last_hit_kind == "tall" and not options.buttons: advice = "Tall: swipe sideways or Left/Right. No jump."
  # C1834: every other mode named what ended the run; these four jumped
  # straight to the remedy, so the card never said what hit you.
  var cause: String = {"beam": "An arch", "low": "A low block", "tall": "A tall block", "bridge": "The gap", "ring": "An eclipse ring"}.get(last_hit_kind, "A hit")
  finish_run(cause + " ended the run.\n" + advice)
  sound("hurt", 0.82) # Match the deeper run-ending impact in other modes.
  return
 hearts -= 1
 # C1856: losing a heart drops the near-miss streak silently - keep what it
 # was so the hit notice can name the loss beside the heart.
 var lost_streak: int = near_miss_streak
 near_miss_streak = 0
 near_miss_last = -99.0
 guard = 1.2
 # W26 cycle 706: Mochi flinches on a surviving hit - the shipped HitReact
 # clip was never played. Run-ending hits hand off to the beat screen, so
 # the flinch only plays while the run continues.
 if feel_allowed() and hearts > 0:
  react_t = 0.55
  play_animation("HitReact")
 # W26 cycle 56: name the cost - a heart lost reads as a red pop, not only a
 # quieter HUD number three lines up.
 # C1903: at 1.6 the red pop sat on the runner's head, hiding the character at
 # the moment it flinches. 2.4 clears the head, matching the distance pop.
 if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 2.4, 0), "-1 HEART", Color("ff6a5e"))
 # W26 cycle 177: losing a heart was a feel-gated pop plus a quieter HUD
 # digit - survival information needs the text channel too (c172-c176
 # parity). Only while the run continues; the death beat owns zero hearts.
 if hearts > 0:
  var heart_loss := "-1 HEART - %d LEFT" % hearts
  var hit_source: String = {"ring": "RING", "bolt": "BOLT", "tall": "TALL BLOCK", "low": "LOW BLOCK", "beam": "ARCH", "bridge": "GAP"}.get(last_hit_kind, "")
  var named_hazard := story_hit_name()
  if not named_hazard.is_empty(): hit_source = named_hazard
  pickup_feedback = "%s HIT: -1 HEART (%d LEFT)" % [hit_source, hearts] if hit_source != "" else heart_loss
  # C1856: name the streak the hit just cost, so a x3 does not vanish unexplained.
  if lost_streak >= 2: pickup_feedback += " · x%d LOST" % lost_streak
  pickup_feedback_time = 1.2
 else:
  pickup_feedback = ""
  pickup_feedback_time = 0
 if mode == "chase" or (mode == "story" and level == 4): shadow_gap -= 4.5
 if hearts <= 0:
  if mode == "story":
   var lost_sea_crossing := playable_sea_exit()
   var near_clear := 0
   if not unlock and level in [1, 2, 3, 4]:
    var seconds_left := story_piece_seconds_left()
    if seconds_left <= 5: near_clear = seconds_left
   var retry_outcome := "Checkpoint retry · %ds short of the encounter." % near_clear if near_clear > 0 else "checkpoint retry"
   record_story_attempt(retry_outcome)
   unlock = false
   # W26 cycle 109: checkpoint advice named standard hazards even on the
   # bridge/shadow/guardian levels - match the advice to the level.
   var level_advice = {0: "Jump the bales. Switch lanes to dodge the bees.", 1: "Jump low blocks. Switch lanes for tall ones.", 2: "Slide under branches. Jump low blocks.", 3: "Jump the waves. Slide under lightning arches.", 4: "Jump low blocks, switch lanes for tall ones, slide under arches. Treats push the shadow back.", 5: "Dodge bolts. Jump rings. Tap FIRE or press F when the shield opens."}.get(level, "Jump low hazards, dodge tall ones, slide under arches.")
   if level == 0 and last_hit_kind == "low":
    level_advice = "Hay bale: JUMP/Space as it nears." if options.buttons else "Hay bale: swipe up/Space as it nears."
   if level == 0 and last_hit_kind == "tall":
    level_advice = "Bee swarm: LEFT/RIGHT. No jump." if options.buttons else "Bee swarm: swipe sideways/← →. No jump."
   if level == 1 and last_hit_kind == "low":
    level_advice = "Crater: JUMP/Space as it nears." if options.buttons else "Crater: swipe up/Space as it nears."
   if level == 1 and last_hit_kind == "tall":
    level_advice = "Serpent: LEFT/RIGHT. No jump." if options.buttons else "Serpent: swipe sideways/← →. No jump."
   if level == 2 and last_hit_kind == "low":
    level_advice = "Ice patch: JUMP/Space as it nears." if options.buttons else "Ice patch: swipe up/Space as it nears."
   if level == 2 and last_hit_kind == "beam":
    level_advice = "Branch: SLIDE or Down as it nears." if options.buttons else "Branch: swipe down/Down as it nears."
   if level == 3 and last_hit_kind == "low":
    level_advice = "Whirlpool: JUMP or Space as it nears." if options.buttons else "Whirlpool: swipe up or Space as it nears."
   if level == 3 and last_hit_kind == "beam":
    level_advice = "Lightning gate: SLIDE/Down as it nears." if options.buttons else "Lightning gate: swipe down/↓ as it nears."
   if level == 4 and last_hit_kind == "low":
    level_advice = "Low block: JUMP or Space as it nears." if options.buttons else "Low block: swipe up/Space as it nears."
   if level == 4 and last_hit_kind == "beam":
    level_advice = "Arch: SLIDE or Down as it nears." if options.buttons else "Arch: swipe down or Down as it nears."
   if level == 4 and last_hit_kind == "tall":
    level_advice = "Tall block: LEFT/RIGHT, not JUMP." if options.buttons else "Tall: swipe sideways or Left/Right. No jump."
   if last_hit_kind == "bridge": level_advice = bridge_retry_tip()
   if last_hit_kind == "ring":
    level_advice = "Eclipse ring: all lanes.\nJUMP/Space at the shadow bar." if options.buttons else "Eclipse ring: all lanes.\nSwipe up/Space at the shadow bar."
   elif last_hit_kind == "bolt":
    level_advice = "Bolt: LEFT/RIGHT at lock-on.\nOr JUMP/Space as it nears." if options.buttons else "Bolt lock-on: swipe sideways/← →.\nOr swipe up/Space as it nears."
   var kept := checkpoint_pieces_text()
   # C1833: level 1 gathers dew, not bridge pieces - "No bridge pieces to lose
   # yet" said nothing about the meadow restarting.
   if level == 0 and pieces.is_empty():
    kept = "Neon Meadow restarts: %d dew to the vial." % MEADOW_DEW_GOAL
    if dew > 0 and dew < MEADOW_DEW_GOAL:
     kept = "Dew drops: %d of %d. Retry starts at 0." % [dew, MEADOW_DEW_GOAL]
   # W26 cycle 1814: the palace fight only opens with all five pieces safe, so
   # the full piece count was noise on a fight retry - name the Guardian's
   # remaining lights, as mission failures already do (c183).
   if level == 5 and not finale and boss_hp > 0:
    kept = "Guardian %d %s left." % [boss_hp, "light" if boss_hp == 1 else "lights"]
   var short_button_hint: bool = options.buttons and ((last_hit_kind == "low" and level in [0, 1, 2, 4]) or (last_hit_kind == "tall" and level in [0, 1, 4]) or (last_hit_kind == "beam" and level == 4))
   var sea_hazard_hint := level == 3 and last_hit_kind in ["low", "beam"]
   var early_story_hazard_hint := level in [0, 1] and last_hit_kind in ["low", "tall"]
   var grove_swipe_hazard_hint: bool = level == 2 and not options.buttons and last_hit_kind in ["low", "beam"]
   var comet_hazard_hint := level == 4 and last_hit_kind in ["low", "beam", "tall"]
   var retry_separator := "\n" if last_hit_kind in ["ring", "bolt", "bridge"] or short_button_hint or sea_hazard_hint or early_story_hazard_hint or grove_swipe_hazard_hint or comet_hazard_hint else " "
   if lost_sea_crossing:
    var sea_retry := "Use the center lane on the crossing."
    if last_hit_kind == "low":
     sea_retry = "Take center to the far end.\nLeft wave: JUMP or Space." if options.buttons else "Take center to the far end.\nLeft wave: swipe up or Space."
    elif last_hit_kind == "beam":
     sea_retry = "Take center to the far end.\nRight arch: SLIDE or Down." if options.buttons else "Take center to the far end.\nRight arch: swipe down or Down key."
    level_advice = "Tide Pearl not saved.\n" + sea_retry
    retry_separator = "\n"
   var retry_cause := "The gap took your last heart.\n" if last_hit_kind == "bridge" else ""
   if comet_hazard_hint:
    var comet_hazard: String = {"low": "A low block", "beam": "An arch", "tall": "A tall block"}[last_hit_kind]
    retry_cause = comet_hazard + " took your last heart.\n"
   if near_clear > 0:
    retry_cause += "%ds short of clearing %s.\n" % [near_clear, LEVEL_NAMES[level]]
   elif not unlock:
    # C2081: the failure card named the hazard but never the chapter it rang in;
    # the near-clear line above already names it when that line fires.
    retry_cause = "Level %d of %d: %s.\n" % [level + 1, LEVEL_NAMES.size(), LEVEL_NAMES[level]] + retry_cause
   # C2400a: the failure card carried the level-opening title and the same
   # level line, so a run that ended on its last heart read as if it had just
   # started - nothing on the card said the run was over. Name the ending.
   var ending := "Out of hearts. " if near_clear > 0 else "Out of hearts.\n"
   show_beat("The silver bell rings", ending + retry_cause + kept + retry_separator + level_advice, "RETRY CHECKPOINT")
   sound("bell")
  # W26 cycle 108: a chase ending on three hits read as a generic journey
  # end - name the mode and teach the hit-shadow coupling it runs on.
  # W26 cycle 115: a mission ending on three hits got the generic journey
  # line - name the mode and teach the shield rhythm like story (c109) and
  # chase (c108) already do.
  elif mode == "mission":
   # W26 cycle 183: the failure reason was the same guardian advice at every
   # phase - name how far the run got and match the advice to the phase's
   # actual hazards (mirrors c109's story-level advice).
   var phase_name = ["gathering mochi", "crossing the frost moon", "facing the guardian"][mission_phase]
   var phase_advice = ["Jump low blocks.", "Slide under blue arches. Jump low blocks.", "Dodge while the shield is closed; fire when it glows green."][mission_phase]
   var reason := "An eclipse ring ended the mission. Jump as the shadow bar reaches you." if last_hit_kind == "ring" else "Three hits ended the mission while %s. %s" % [phase_name, phase_advice]
   if last_hit_kind == "bolt" and mission_phase == 2: reason = "A bolt ended the mission. Switch lanes at lock-on or jump as it reaches you."
   var retry_advice: String = ["Jump low blocks.", "Slide under arches; jump low blocks.", "Fire when the shield opens."][mission_phase]
   if mission_phase == 0:
    var mochi_short := 6 - int(mission_cores)
    var crossing_count := "%d mochi short of opening the crossing." % mochi_short if mochi_short > 0 else "6 found. Gather all 6 again to cross."
    if mission_cores > 0 and mochi_short > 0: crossing_count = "%d of 6 mochi. Retry starts at 0." % mission_cores
    # Only low blocks spawn before Frost Crossing.
    retry_advice = crossing_count + ("\nLow blocks: JUMP or Space." if options.buttons else "\nLow blocks: swipe up or Space.")
    if last_hit_kind == "low":
     retry_advice = crossing_count + ("\nLow block: JUMP/Space as it nears." if options.buttons else "\nLow block: swipe up/Space as it nears.")
   if last_hit_kind == "ring": retry_advice = "Eclipse ring: jump as it reaches you."
   elif mission_phase == 1:
    var impact := ""
    if last_hit_kind == "beam":
     reason = "An arch ended the mission at Frost Crossing. Slide as it nears."
     impact = "Arch hit · "
     retry_advice = "SLIDE or Down as it nears." if options.buttons else "Swipe down or press Down as it nears."
    elif last_hit_kind == "low":
     reason = "A low block ended the mission at Frost Crossing. Jump as it nears."
     impact = "Low block hit · "
     retry_advice = "JUMP or Space as it nears." if options.buttons else "Swipe up or Space as it nears."
    retry_advice = "%s%ds short of the Guardian.\n%s" % [impact, mission_wake_seconds(), retry_advice]
   if mission_phase == 2:
    var hits_left := "Guardian: %d %s left." % [boss_hp, "hit" if boss_hp == 1 else "hits"]
    if last_hit_kind == "ring":
     retry_advice = hits_left + ("\nAll lanes: JUMP/Space at the shadow bar." if options.buttons else "\nAll lanes: swipe up/Space at the shadow bar.")
    elif last_hit_kind == "bolt":
     retry_advice = hits_left + ("\nBolt: LEFT/RIGHT at lock-on." if options.buttons else "\nBolt: swipe to a new lane at lock-on.")
    elif last_hit_kind == "beam":
     retry_advice = hits_left + ("\nArch: SLIDE or Down." if options.buttons else "\nArch: swipe down or Down key.")
    elif last_hit_kind == "low":
     retry_advice = hits_left + ("\nLow block: JUMP or Space." if options.buttons else "\nLow block: swipe up or Space.")
    else:
     retry_advice = hits_left + " " + retry_advice
   finish_run(retry_advice, "", reason)
  elif mode == "chase":
   var chase_fix: String = {"beam": "Arch: SLIDE or Down as it nears.", "low": "Low block: JUMP or Space as it nears.", "tall": "Tall block: use LEFT/RIGHT, don't jump."}.get(last_hit_kind, "")
   if last_hit_kind == "low" and not options.buttons: chase_fix = "Low block: swipe up or Space as it nears."
   if last_hit_kind == "beam" and not options.buttons: chase_fix = "Arch: swipe down or Down as it nears."
   if last_hit_kind == "tall" and not options.buttons: chase_fix = "Tall: swipe sideways or Left/Right. No jump."
   if last_hit_kind == "bridge": chase_fix = bridge_retry_tip()
   var chase_hazard: String = {"bridge": "The gap", "low": "A low block", "beam": "An arch", "tall": "A tall block"}.get(last_hit_kind, "")
   var chase_loss := chase_hazard + " took your last heart." if not chase_hazard.is_empty() else "Out of hearts."
   # W26 cycle 1816: the mode's twist - every hit also draws the Shadow in -
   # only lived in the history row. Say it on the card that ends the run.
   var chase_note := "\nEach hit also pulled Shadow closer."
   var chase_result := chase_loss + chase_note + ("\n" + chase_fix if chase_fix != "" else "")
   finish_run(chase_result, "", chase_result.replace("\n", " "))
  else: finish_run("Three hits ended this journey. Try a new route.")
  # Play after the results card has stopped the run audio. Story keeps its bell.
  if mode != "story": sound("hurt", 0.82) # A run-ending hit sounds heavier than a surviving hit.
 else:
  sound("hurt")
  if hearts == 1: sound("powerdown", 0.95, -17.0) # Quiet secondary cue: one heart remains.

# W19 comfort: one palette source for hazard bodies and their action-word
# cues. Default keeps the launch palette; the colorblind-safe set is derived
# from Okabe-Ito (yellow / sky blue / vermillion) so the three hazard kinds
# stay separable under the common color-vision deficiencies. The action word
# on every hazard remains the primary cue; color is a pre-read redundancy.
func hazard_color(kind: String) -> Color:
 if options.get("cbsafe", false):
  return {"low": Color("f0e442"), "beam": Color("56b4e9"), "tall": Color("d55e00"), "bridge": Color("f0e442")}.get(kind, Color.WHITE)
 return {"low": Color("e4a35b"), "beam": Color("9eccec"), "tall": Color("b84569"), "bridge": Color("e4a35b")}.get(kind, Color.WHITE)

# W26 cycle 204: one-shot full-screen tint for world phase shifts. Peak
# alpha 0.34 over 0.5s - a wash, not a blink. Caller must gate feel_allowed().
func flash_phase(tint: Color):
 if phase_flash == null:
  phase_flash = ColorRect.new()
  phase_flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
  phase_flash.set_anchors_preset(Control.PRESET_FULL_RECT)
  overlay_root.add_child(phase_flash)
  # Color the world without tinting the readouts or controls on top.
  overlay_root.move_child(phase_flash, dimmer.get_index())
 tint.a = 0.0
 phase_flash.color = tint
 phase_flash_t = 0.5
 phase_flash.visible = true

# C2400bm: -1 detects the device, 1 forces touch and 0 forces desktop, so the
# suite can check both wordings on one machine.
var touch_hints_override := -1

func touch_hints() -> bool:
 # C2400bi: hints drop the keyboard half on a device with no keyboard.
 if touch_hints_override >= 0:
  return touch_hints_override == 1
 return DisplayServer.is_touchscreen_available()

func touch_hint_text(text: String, touch: bool = false) -> String:
 # C2400bm: a card read on a device with no keyboard names only the controls the
 # player has, the same rule the in-run hints follow (C2400bi). Longest phrase
 # first, so "swipe up or press Space" does not shrink to "swipe up or press".
 if not touch:
  return text
 var out := text
 for pair in [
  ["Swipe up or press Space", "Swipe up"],
  ["Swipe up or Space", "Swipe up"],
  ["swipe up or press Space", "swipe up"],
  ["swipe up or Space", "swipe up"],
  # C2400dt: the guardian pause card kept "Tap FIRE or press F" on a phone -
  # the fight's own fire advice. Longest first so the " or press F" fallback
  # never leaves "Tap FIRE or" behind.
  ["Tap FIRE or press F", "Tap FIRE"],
  ["tap FIRE or press F", "tap FIRE"],
  [" or press F", ""],
  ["Swipe up/Space", "Swipe up"],
  ["swipe up/Space", "swipe up"],
  ["JUMP or Space", "JUMP"],
  ["JUMP/Space", "JUMP"],
  ["SWIPE UP OR PRESS SPACE", "SWIPE UP"],
  ["SWIPE UP OR SPACE", "SWIPE UP"],
  ["SWIPE UP/SPACE", "SWIPE UP"],
  ["JUMP OR SPACE", "JUMP"],
  ["JUMP/SPACE", "JUMP"],
  ["swipe down or Down key", "swipe down"],
  ["Swipe down or press Down", "Swipe down"],
  ["swipe down/Down", "swipe down"],
  ["swipe sideways or Left/Right", "swipe sideways"],
  ["SLIDE or Down", "SLIDE"],
  [" or Down key", ""],
  [" or Down", ""],
  [" or Left/Right", ""],
  # C2400ds: the arrow glyphs are keyboard hints too. "Swipe right/→ to
  # center", "Side swipe/← → or swipe up", "SWIPE/← → UNDER STARS" and
  # "LEFT/RIGHT (← →)" all kept their keys on a phone. Longest first, so a
  # half-removed pair never leaves a stray glyph.
  [" or ←/→", ""],
  [" (← →)", ""],
  ["/← →", ""],
  ["/→", ""],
  ["/←", ""],
 ]:
  out = out.replace(pair[0], pair[1])
 return out

func feel_allowed() -> bool:
 return not options.light and not reduced_motion()

func ambient_star_allowed() -> bool:
 return options.stars and feel_allowed()

func clear_run_washes():
 for flash in [hurt_flash, hurt_edge, phase_flash, gold_flash]:
  if flash != null and is_instance_valid(flash):
   flash.visible = false
   flash.color.a = 0.0
 hurt_flash_t = 0.0
 hurt_edge_t = 0.0
 phase_flash_t = 0.0
 gold_flash_t = 0.0

func clear_ambient_star():
 if is_instance_valid(shoot_star):
  shoot_star.hide()
  shoot_star.queue_free()
 shoot_star = null

func clear_transient_feel():
 # These effects normally retire in update_feel, below its comfort-mode exit.
 # Clearing them when switching modes prevents motion-only art hanging in place.
 for effects in [score_pops, feel_bursts, dust_puffs, land_rings, apex_sparks, whooshes]:
  for effect in effects:
   if is_instance_valid(effect.node):
    effect.node.hide()
    effect.node.queue_free()
  effects.clear()
 clear_pickup_sparks()

# C2399fn: a run can end at the top of a jump, with an action word still up and
# the hurt tint mid-fade. The card then draws over that frozen frame, so a rabbit
# hung in the air behind the buttons and DODGE stayed on screen through the gaps.
# Settle the world before the card goes up.
func settle_world_on_run_end():
 if is_instance_valid(player):
  height = 0.0
  velocity = 0.0
  player.position.y = 0.0
  play_animation("Idle")
 if hurt_flash != null and is_instance_valid(hurt_flash):
  hurt_flash_t = 0.0
  hurt_flash.color = Color(1.0, 0.1, 0.15, 0.0)
 for e in entities:
  if is_instance_valid(e) and e.has_meta("action_cue"):
   var cue = e.get_meta("action_cue")
   if is_instance_valid(cue): cue.hide()

func clear_pickup_sparks():
 # C2015: a spark in flight is a one-shot effect for the run it was earned in.
 for spark in collect_sparks:
  if is_instance_valid(spark.node):
   spark.node.hide()
   spark.node.queue_free()
 collect_sparks.clear()

func hit_stop(seconds := 0.07):
 if hit_stop_active or not feel_allowed() or not running or paused: return
 hit_stop_active = true
 Engine.time_scale = 0.05
 await get_tree().create_timer(seconds, true, false, true).timeout
 Engine.time_scale = 1.0
 hit_stop_active = false

func spawn_burst(at: Vector3, tint: Color, count := 10, speed := 2.4, up := 3.0):
 if not feel_allowed(): return
 if feel_bursts.size() >= 6: return
 var burst = Node3D.new()
 burst.name = "FeelBurst"
 burst.position = at
 var mat = StandardMaterial3D.new()
 mat.albedo_color = tint
 mat.emission_enabled = true
 mat.emission = tint
 mat.emission_energy_multiplier = 1.5
 for i in range(count):
  var chip = MeshInstance3D.new()
  var mesh = SphereMesh.new()
  mesh.radius = 0.1
  mesh.height = 0.15
  mesh.radial_segments = 6
  mesh.rings = 3
  chip.mesh = mesh
  chip.material_override = mat
  var angle = randf() * TAU
  var vel = Vector3(cos(angle) * speed * randf_range(0.4, 1.0), up * randf_range(0.5, 1.0), sin(angle) * speed * 0.5 * randf_range(0.4, 1.0))
  chip.set_meta("vel", vel)
  chip.position = vel.normalized() * 0.35
  burst.add_child(chip)
 add_child(burst)
 feel_bursts.append({"node": burst, "age": 0.0, "life": 0.65})

func spawn_dust(at: Vector3, streak := false):
 if dust_puffs.size() >= 10: return
 var puff = MeshInstance3D.new()
 var mesh = SphereMesh.new()
 mesh.radius = 0.09
 mesh.height = 0.14
 mesh.radial_segments = 6
 mesh.rings = 3
 puff.mesh = mesh
 var mat = StandardMaterial3D.new()
 mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 var tint = Color("f5e6c8")
 mat.albedo_color = Color(tint, 0.5)
 mat.emission_enabled = true
 mat.emission = tint
 mat.emission_energy_multiplier = 0.4
 puff.material_override = mat
 puff.position = at + Vector3(randf_range(-0.12, 0.12), 0.06, 0.45)
 if streak: puff.set_meta("streak", true)
 add_child(puff)
 dust_puffs.append({"node": puff, "age": 0.0, "life": 0.45})

func spawn_motes():
 # W26 cycle 21: eight lazy motes off both road edges.
 if motes.size() > 0: return
 for i in range(8):
  var mote = MeshInstance3D.new()
  var mesh = SphereMesh.new()
  mesh.radius = 0.09
  mesh.height = 0.14
  mesh.radial_segments = 6
  mesh.rings = 3
  mote.mesh = mesh
  var mat = StandardMaterial3D.new()
  mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
  var tint = Color("d8ffb8") if i % 2 == 0 else Color("ffe9a8")
  mat.albedo_color = Color(tint, 0.85)
  mote.material_override = mat
  var side = -1.0 if i % 2 == 0 else 1.0
  mote.position = Vector3(side * randf_range(1.7, 2.9), randf_range(0.5, 2.0), randf_range(-45, 4))
  add_child(mote)
  motes.append({"node": mote, "phase": randf() * TAU, "base_y": mote.position.y})

func spawn_takeoff_dust(at: Vector3):
 # W26 cycle 17: small dust kick pressed down and out when a jump takes off,
 # the mirror of the landing cluster (puffs sink via the vy puff meta).
 for i in range(3):
  if dust_puffs.size() >= 12: return
  var puff = MeshInstance3D.new()
  var mesh = SphereMesh.new()
  mesh.radius = 0.07
  mesh.height = 0.11
  mesh.radial_segments = 6
  mesh.rings = 3
  puff.mesh = mesh
  var mat = StandardMaterial3D.new()
  mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  var tint = Color("f5e6c8")
  mat.albedo_color = Color(tint, 0.5)
  mat.emission_enabled = true
  mat.emission = tint
  mat.emission_energy_multiplier = 0.4
  puff.material_override = mat
  puff.position = at + Vector3(randf_range(-0.12, 0.12), 0.04, 0.15 + i * 0.1)
  puff.set_meta("vx", randf_range(0.5, 1.1) * (-1 if i % 2 == 0 else 1))
  puff.set_meta("vy", -0.5)
  add_child(puff)
  dust_puffs.append({"node": puff, "age": 0.0, "life": 0.35})

func spawn_land_dust(at: Vector3):
 # W26 cycle 2: small lateral puff cluster when Mochi lands from a jump.
 for i in range(4):
  if dust_puffs.size() >= 12: return
  var puff = MeshInstance3D.new()
  var mesh = SphereMesh.new()
  mesh.radius = 0.08
  mesh.height = 0.12
  mesh.radial_segments = 6
  mesh.rings = 3
  puff.mesh = mesh
  var mat = StandardMaterial3D.new()
  mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  var tint = Color("f5e6c8")
  mat.albedo_color = Color(tint, 0.55)
  mat.emission_enabled = true
  mat.emission = tint
  mat.emission_energy_multiplier = 0.45
  puff.material_override = mat
  puff.position = at + Vector3(randf_range(-0.15, 0.15), 0.05, randf_range(-0.1, 0.4))
  puff.set_meta("vx", randf_range(0.6, 1.4) * (-1 if i % 2 == 0 else 1))
  add_child(puff)
  dust_puffs.append({"node": puff, "age": 0.0, "life": 0.4})

func spawn_land_ring(at: Vector3):
 # W26 cycle 16: flat ripple ring blooming outward at the touchdown point.
 if land_rings.size() >= 4: return
 var ring = MeshInstance3D.new()
 var mesh = TorusMesh.new()
 mesh.inner_radius = 0.28
 mesh.outer_radius = 0.4
 mesh.rings = 24
 mesh.ring_segments = 8
 ring.mesh = mesh
 var mat = StandardMaterial3D.new()
 mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
 var tint = Color("ffe9c8")
 mat.albedo_color = Color(tint, 0.55)
 ring.material_override = mat
 ring.position = at + Vector3(0, 0.06, 0)
 add_child(ring)
 land_rings.append({"node": ring, "age": 0.0, "life": 0.45})

func spawn_lane_dust(dir: int):
 # Puffs kick opposite to the dodge direction.
 for i in range(3):
  if dust_puffs.size() >= 12: return
  var puff = MeshInstance3D.new()
  var mesh = SphereMesh.new()
  mesh.radius = 0.08
  mesh.height = 0.12
  mesh.radial_segments = 6
  mesh.rings = 3
  puff.mesh = mesh
  var mat = StandardMaterial3D.new()
  mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  var tint = Color("f5e6c8")
  mat.albedo_color = Color(tint, 0.5)
  mat.emission_enabled = true
  mat.emission = tint
  mat.emission_energy_multiplier = 0.4
  puff.material_override = mat
  puff.position = player.position + Vector3(randf_range(-0.1, 0.1), 0.08, 0.2 + i * 0.12)
  puff.set_meta("vx", -dir * randf_range(0.9, 1.6))
  add_child(puff)
  dust_puffs.append({"node": puff, "age": 0.0, "life": 0.4})

func spawn_apex_spark(at: Vector3):
 # W26 cycle 28: a camera-facing 4-point star flash at the jump apex - two
 # crossed bright arms read as a sparkle where a plain sphere did not.
 if apex_sparks.size() >= 2: return
 var sp = Node3D.new()
 var mat = StandardMaterial3D.new()
 mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
 mat.albedo_color = Color("fff6d8", 0.95)
 for arm_size in [Vector3(0.07, 0.55, 0.07), Vector3(0.55, 0.07, 0.07)]:
  var arm = MeshInstance3D.new()
  var mesh = BoxMesh.new()
  mesh.size = arm_size
  arm.mesh = mesh
  arm.material_override = mat
  sp.add_child(arm)
 sp.set_meta("mat", mat)
 sp.position = at
 add_child(sp)
 apex_sparks.append({"node": sp, "age": 0.0, "life": 0.35})

func spawn_shooting_star():
 if shooting_stars.size() >= 2: return
 var node = Node3D.new()
 var mat = StandardMaterial3D.new()
 mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
 mat.albedo_color = Color("fff3d0", 1.0)
 var tail = MeshInstance3D.new()
 var tmesh = BoxMesh.new()
 tmesh.size = Vector3(7.0, 0.22, 0.22)
 tail.mesh = tmesh
 tail.material_override = mat
 node.add_child(tail)
 var head = MeshInstance3D.new()
 var hmesh = SphereMesh.new()
 hmesh.radius = 0.32
 hmesh.height = 0.64
 head.mesh = hmesh
 head.material_override = mat
 head.position = Vector3(3.7, 0, 0)
 node.add_child(head)
 shoot_rng.seed = int(elapsed * 1000.0) + 4242
 var from_left = shoot_rng.randf() < 0.5
 node.position = Vector3(-20.0 if from_left else 20.0, shoot_rng.randf_range(12.0, 16.0), -40.0)
 var vel = Vector3(20.0 if from_left else -20.0, shoot_rng.randf_range(-7.0, -4.0), 0.0)
 node.rotation.z = atan2(vel.y, vel.x)
 node.set_meta("mat", mat)
 add_child(node)
 shooting_stars.append({"node": node, "vel": vel, "age": 0.0, "life": 0.9})

func spawn_wind_streak():
 if wind_streaks.size() >= 6: return
 var st = MeshInstance3D.new()
 var mesh = BoxMesh.new()
 mesh.size = Vector3(0.1, 0.1, 4.0)
 st.mesh = mesh
 var mat = StandardMaterial3D.new()
 mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
 mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
 mat.albedo_color = Color("e8f4ff", 0.55)
 st.material_override = mat
 shoot_rng.seed = int(elapsed * 1000.0) + 777
 var side = -1.0 if shoot_rng.randf() < 0.5 else 1.0
 st.position = Vector3(side * shoot_rng.randf_range(3.8, 5.4), shoot_rng.randf_range(0.5, 3.0), -22.0)
 add_child(st)
 wind_streaks.append({"node": st, "age": 0.0, "life": 0.45})

func spawn_whoosh(side: float, y_base := 0.5):
 # W26 cycle 22: three thin streaks racing past on the near-miss side.
 # y_base: cycle 80 - slides call with a low base so the streaks hug the ground.
 for i in range(3):
  if whooshes.size() >= 6: return
  var w = MeshInstance3D.new()
  var mesh = BoxMesh.new()
  mesh.size = Vector3(0.07, 0.07, 1.8)
  w.mesh = mesh
  var mat = StandardMaterial3D.new()
  mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
  var tint = Color("bfe8ff")
  mat.albedo_color = Color(tint, 0.75)
  w.material_override = mat
  w.position = player.position + Vector3(side * randf_range(0.7, 1.0), y_base + i * 0.4, -1.2 - i * 0.6)
  add_child(w)
  whooshes.append({"node": w, "age": 0.0, "life": 0.38})

func hud_text_ceiling() -> float:
 # C1908: screen y a floating callout must stay below - the bottom of the
 # objective line, which also clears the opening banner above it.
 if progress_label == null or not is_instance_valid(progress_label): return 0.0
 if not progress_label.is_visible_in_tree() or progress_label.text.strip_edges() == "": return 0.0
 return progress_label.get_global_rect().end.y + 6.0

# C2380: would a callout of this text at this world position cover a live
# action word? Same em measurement the cue words and the callouts are drawn
# with, so the test tracks what actually reaches the screen.
# C2380: a callout placed while the track was clear can still be sitting there
# when a hazard's action word arrives underneath it - the placement check cannot
# see that coming. The callout gives way instead: the action word is the thing
# the player has to read at that instant, and whatever the callout said is
# already in the HUD (hearts, score, the status strip), so nothing is lost.
func pops_yield_to_cues():
 if score_pops.is_empty(): return
 for i in range(score_pops.size() - 1, -1, -1):
  var pop = score_pops[i]
  if not is_instance_valid(pop.node):
   score_pops.remove_at(i)
   continue
  # C2384: an announcement ("THE SKY SHIFTS", "THE GUARDIAN WAKES") is the only
  # thing that says the phase changed, and it lasts about a second - it keeps
  # its place. Routine points callouts still give way to the action word.
  if bool(pop.get("important", false)): continue
  if pop_covers_cue(pop.node.position, str(pop.node.text), float(pop.node.pixel_size)):
   score_pops.remove_at(i)
   pop.node.queue_free()

func pop_screen_rect(pos: Vector3, text: String, px_size: float) -> Rect2:
 if camera == null: return Rect2()
 var em_world: float = 72.0 * px_size
 var center: Vector2 = camera.unproject_position(pos)
 var top: Vector2 = camera.unproject_position(pos + Vector3.UP * em_world)
 var em_px: float = center.distance_to(top)
 if em_px <= 0.0: return Rect2()
 var w: float = em_px * 0.60 * maxf(float(text.length()), 1.0)
 var h: float = em_px * 1.15
 return Rect2(center - Vector2(w * 0.5, h * 0.5), Vector2(w, h))

func pop_covers_cue(pos: Vector3, text: String, px_size: float) -> bool:
 var rect := pop_screen_rect(pos, text, px_size)
 if rect.size.x <= 0.0: return false
 for hazard in entities:
  if not is_instance_valid(hazard) or not hazard.has_meta("action_cue"): continue
  var cue: Label3D = hazard.get_meta("action_cue")
  if not is_instance_valid(cue) or not cue.visible: continue
  var cue_rect := cue_screen_rect(cue)
  if cue_rect.size.x <= 0.0: continue
  var inter: Rect2 = rect.intersection(cue_rect)
  if inter.size.x <= 0.0 or inter.size.y <= 0.0: continue
  var smaller: float = minf(rect.size.x * rect.size.y, cue_rect.size.x * cue_rect.size.y)
  if smaller > 0.0 and (inter.size.x * inter.size.y) / smaller >= CUE_WORD_OVERLAP: return true
 return false

func spawn_score_pop(at: Vector3, text: String, tint: Color, important := false):
 if score_pops.size() >= 4: return
 # W26 cycle 71: never stack pops - a new pop rises above any live pop
 # crowding its slot so simultaneous callouts both stay readable.
 # C1902: the old rule only ever pushed a new pop straight up in 0.8 steps,
 # which is less than the height of the text, so a busy moment stacked five
 # half-overlapping lines over the runner. The pops now fan out: the first
 # free slot in two short rows, so each callout keeps its own space.
 var pos = at
 var offsets := [Vector3.ZERO, Vector3(0, 1.0, 0), Vector3(0, 2.0, 0), Vector3(0, 3.0, 0), Vector3(2.6, 0.8, 0), Vector3(-2.6, 0.8, 0), Vector3(2.6, 2.0, 0), Vector3(-2.6, 2.0, 0)]
 # C1908: the top of the ladder could reach the objective line and the
 # opening banner, so a busy moment printed a callout over the HUD text.
 # Slots that would land above the HUD stay closed; the oldest pop retires
 # instead, so the newest callout is the one that reads.
 var ceiling := hud_text_ceiling()
 var anchor_capped: bool = ceiling > 0.0 and camera != null and camera.unproject_position(at).y < ceiling
 # C2380: the slot search kept callouts clear of the HUD and of each other but
 # never of the hazard's action word, so "-1 HEART", "SO CLOSE!" and "+50" landed
 # on "DODGE" and "JUMP" - measured on normal runs, 44 to 214 of 1200 frames had
 # a callout covering a quarter or more of the one word the player must read.
 # A slot that would cover a live action word is skipped here, so a clear slot is
 # always preferred; when every slot is blocked the ordinary search below still
 # places the callout, so no feedback is ever dropped.
 var view_size := get_viewport().get_visible_rect().size
 var pop_px: float = 0.0095 if view_size.y > view_size.x else 0.012
 if text.begins_with("+") and text.substr(1).is_valid_int(): pop_px *= 0.68
 # C2384: a long announcement ("THE SKY SHIFTS", "THE GUARDIAN WAKES") ran wider
 # than a phone screen and, being tall as well, forced its way up over the
 # banner that explains the new phase - the announcement covered the words it
 # was announcing. A callout that would not fit keeps its wording and loses
 # size until it does.
 var probe_rect := pop_screen_rect(at, text, pop_px)
 if probe_rect.size.x > view_size.x * 0.88 and probe_rect.size.x > 0.0:
  pop_px *= (view_size.x * 0.88) / probe_rect.size.x
 var placed := false
 for offset in offsets:
  var candidate = at + offset
  var cand_rect := pop_screen_rect(candidate, text, pop_px)
  if cand_rect.size.x > 0.0 and (cand_rect.position.x < 2.0 or cand_rect.position.x + cand_rect.size.x > view_size.x - 2.0): continue
  if ceiling > 0.0 and not anchor_capped and cand_rect.position.y < ceiling: continue
  var busy := false
  for pop in score_pops:
   if is_instance_valid(pop.node) and absf(pop.node.position.y - candidate.y) < 0.95 and absf(pop.node.position.x - candidate.x) < 1.5 and absf(pop.node.position.z - candidate.z) < 1.5:
    busy = true
    break
  if busy: continue
  if pop_covers_cue(candidate, text, pop_px): continue
  pos = candidate
  placed = true
  break
 for attempt in range(2):
  if placed: break
  for offset in offsets:
   pos = at + offset
   var clear := true
   var pos_rect := pop_screen_rect(pos, text, pop_px)
   if pos_rect.size.x > 0.0 and (pos_rect.position.x < 2.0 or pos_rect.position.x + pos_rect.size.x > view_size.x - 2.0):
    clear = false
   if clear and ceiling > 0.0 and not anchor_capped and pos_rect.position.y < ceiling:
    clear = false
   if clear:
    for pop in score_pops:
     if is_instance_valid(pop.node) and absf(pop.node.position.y - pos.y) < 0.95 and absf(pop.node.position.x - pos.x) < 1.5 and absf(pop.node.position.z - pos.z) < 1.5:
      clear = false
      break
   if clear:
    placed = true
    break
  if placed: break
  # Every slot taken: retire a routine pop so the newest still reads.
  # C1912: retiring strictly by age could cut a long announcement short a
  # moment after it appeared because a routine +20 wanted the slot.
  if score_pops.is_empty(): break
  # C1914: routine pops yield first, so a dodge name or a story announcement
  # is not cut short by the points pop that lands beside it.
  var victim = null
  for pop in score_pops:
   if is_instance_valid(pop.node) and not bool(pop.get("important", false)):
    victim = pop
    break
  if victim == null: victim = score_pops[0]
  score_pops.erase(victim)
  if is_instance_valid(victim.node): victim.node.queue_free()
 if not placed: return
 var label = Label3D.new()
 label.text = text
 label.font_size = 72
 # Tall screens are narrow in world units, so the landscape size covered most
 # of the track; points pops are routine and print smaller than announcements.
 label.pixel_size = pop_px
 # The runner model sliced through the low points pop; callouts draw over it.
 label.no_depth_test = true
 label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 label.modulate = tint
 label.outline_size = 10
 label.outline_modulate = Color(0.1, 0.08, 0.05, 0.8)
 label.position = pos
 add_child(label)
 # C1909: the callout rises 1.2 units over its life, so one that spawned
 # just under the ceiling still drifted onto the objective line while it was
 # half visible. Cap the rise where the HUD text starts.
 var cap_y: float = pos.y + 99.0
 if ceiling > 0.0 and camera != null:
  # C2384: the cap used the anchor, so a tall announcement could rise until its
  # text - not its anchor - crossed into the HUD. Hold the text's top edge.
  var sy0 := pop_screen_rect(pos, text, pop_px).position.y + 2.0
  if sy0 > ceiling + 2.0:
   var px_per_unit := maxf(1.0, sy0 - camera.unproject_position(pos + Vector3(0, 1.0, 0)).y)
   cap_y = pos.y + (sy0 - ceiling - 2.0) / px_per_unit
   # C1911: the camera is perspective, so one linear step lands a few pixels
   # high on a tall screen. Correct against the real projection.
   for _pass in range(2):
    var sy := camera.unproject_position(Vector3(pos.x, cap_y, pos.z)).y
    if sy < ceiling + 2.0:
     cap_y -= (ceiling + 2.0 - sy) / px_per_unit
 # C1910: a long announcement needs longer on screen than a two-letter pop.
 # Reading time scales with the words, from 0.7s up to 1.15s.
 var life := clampf(0.7 + 0.035 * float(text.length() - 10), 0.7, 1.15)
 score_pops.append({"node": label, "age": 0.0, "life": life, "cap_y": cap_y, "important": important})

func spawn_collect_spark(world_pos: Vector3):
 if not feel_allowed(): return
 if collect_sparks.size() >= 8: return
 if camera == null or not is_instance_valid(camera): return
 if overlay_root == null or not is_instance_valid(overlay_root): return
 var c = ColorRect.new()
 c.color = Color("ffe9a8")
 c.size = Vector2(8, 8)
 c.mouse_filter = Control.MOUSE_FILTER_IGNORE
 overlay_root.add_child(c)
 # The pickup can fly toward the counter without passing over its words.
 overlay_root.move_child(c, hud.get_index())
 var from = camera.unproject_position(world_pos + Vector3(0, 0.6, 0)) - c.size * 0.5
 c.position = from
 collect_sparks.append({"node": c, "t": 0.0, "from": from})

static func portrait_fov(aspect: float) -> float:
 if aspect <= 0.0: return 75.0
 var base_half = deg_to_rad(75.0) / 2.0
 if CAMERA_PLAYER_DEPTH * tan(base_half) * aspect >= PORTRAIT_MIN_HALF_WIDTH: return 75.0
 return clampf(rad_to_deg(atan(PORTRAIT_MIN_HALF_WIDTH / (CAMERA_PLAYER_DEPTH * aspect))) * 2.0, 75.0, 95.0)
# W26 cycle 219: base portrait FOV - the per-frame speed FOV eases from it.
var base_fov = 75.0
func _update_camera_framing() -> void:
 var vp = get_viewport().get_visible_rect().size
 base_fov = portrait_fov(vp.x / maxf(vp.y, 1.0))
 camera.fov = base_fov
func update_feel(dt: float):
 # Music fades should finish even when motion effects are disabled.
 if music_fade_t > 0.0:
  music_fade_t = maxf(0.0, music_fade_t - dt)
  if is_instance_valid(music_player): music_player.volume_db = -16.0 + volume_offset() - 24.0 * music_fade_t
 # W26 cycle 219: subtle speed FOV - the view widens ~5.5% from cruise to
 # top speed, selling the ramp without touching gameplay numbers. Reduced
 # motion / light mode keep the static frame.
 var fov_target = base_fov
 if running and feel_allowed(): fov_target = base_fov * (1.0 + 0.055 * clampf((speed - 12.0) / 26.0, 0.0, 1.0))
 if absf(camera.fov - fov_target) > 0.01: camera.fov = lerpf(camera.fov, fov_target, minf(1.0, dt * 3.0))
 # W26 cycle 49: HUD score pulse - the counter chip flashes gold and scales
 # up briefly when the score ticks, so gains register on the HUD itself, not
 # only on world pops. self_modulate leaves the low-hearts red tint
 # (hud.modulate) untouched.
 # Distance trickles in continuously (score += speed*dt*2), so pulse only on
 # real pickups/bonuses: a jump of 5+ points in one frame.
 if score - hud_pulse_score >= 5.0: hud_pulse = 0.3
 hud_pulse_score = score
 if hud_pulse > 0.0 and feel_allowed():
  hud_pulse = maxf(0.0, hud_pulse - dt)
  var pulse_k = hud_pulse / 0.3
  hud.scale = Vector2.ONE * (1.0 + 0.12 * pulse_k)
  hud.self_modulate = Color(1, 1, 1).lerp(Color(1.0, 0.9, 0.6), pulse_k)
 else:
  hud_pulse = 0.0
  hud.scale = Vector2.ONE
  hud.self_modulate = Color.WHITE
 # W26 cycle 67: sparks ease toward the HUD score chip and fade out on arrival.
 var spark_target = Vector2(60, 38)
 for spark in collect_sparks.duplicate():
  if not is_instance_valid(spark.node): collect_sparks.erase(spark); continue
  spark.t += dt / 0.45
  var k = clampf(spark.t, 0.0, 1.0)
  var ease = 1.0 - (1.0 - k) * (1.0 - k)
  spark.node.position = spark.from.lerp(spark_target, ease)
  spark.node.modulate.a = 1.0 - k * k
  if spark.t >= 1.0:
   spark.node.queue_free()
   collect_sparks.erase(spark)
 # W26 cycle 63: the DEW n / 6 progress line flashes mint and scales when a
 # dew drop lands, so gathering reads on the HUD, not only in the world.
 if dew > progress_pulse_dew: progress_pulse = 0.3
 progress_pulse_dew = dew
 if progress_pulse > 0.0 and feel_allowed():
  progress_pulse = maxf(0.0, progress_pulse - dt)
  var pp_k = progress_pulse / 0.3
  progress_label.scale = Vector2.ONE * (1.0 + 0.15 * pp_k)
  progress_label.self_modulate = Color(1, 1, 1).lerp(Color(0.65, 1.0, 0.85), pp_k)
 else:
  progress_label.scale = Vector2.ONE
  progress_label.self_modulate = Color(1, 1, 1)
 # W26 cycle 700: the hit-direction band fades for everyone, so its decay
 # runs above the reduced-motion early return below.
 if hurt_edge_t > 0.0:
  hurt_edge_t = maxf(0.0, hurt_edge_t - dt)
  if is_instance_valid(hurt_edge):
   hurt_edge.color.a = 0.3 * (hurt_edge_t / 0.35)
   if hurt_edge_t <= 0.0: hurt_edge.visible = false
 if not feel_allowed():
  shake = 0.0
  if camera.position != FEEL_CAMERA_BASE: camera.position = FEEL_CAMERA_BASE
  return
 if shake > 0.0:
  shake = maxf(0.0, shake - dt * 1.8)
  camera.position = FEEL_CAMERA_BASE + Vector3(randf_range(-1, 1), randf_range(-1, 1), 0) * shake * 0.35
 elif camera.position != FEEL_CAMERA_BASE:
  camera.position = FEEL_CAMERA_BASE
 if hurt_flash_t > 0.0:
  hurt_flash_t = maxf(0.0, hurt_flash_t - dt)
  if is_instance_valid(hurt_flash):
   hurt_flash.color.a = 0.22 * (hurt_flash_t / 0.3)
   if hurt_flash_t <= 0.0: hurt_flash.visible = false
 if phase_flash_t > 0.0:
  phase_flash_t = maxf(0.0, phase_flash_t - dt)
  if is_instance_valid(phase_flash):
   phase_flash.color.a = 0.34 * (phase_flash_t / 0.5)
   if phase_flash_t <= 0.0: phase_flash.visible = false
 if gold_flash_t > 0.0:
  gold_flash_t = maxf(0.0, gold_flash_t - dt)
  if is_instance_valid(gold_flash):
   gold_flash.color.a = 0.3 * (gold_flash_t / 0.6)
   if gold_flash_t <= 0.0: gold_flash.visible = false
 for burst in feel_bursts.duplicate():
  burst.age += dt
  var node = burst.node
  if burst.age >= burst.life or not is_instance_valid(node):
   if is_instance_valid(node): node.queue_free()
   feel_bursts.erase(burst)
   continue
  var fade = 1.0 - burst.age / burst.life
  for chip in node.get_children():
   var vel = chip.get_meta("vel")
   vel.y -= 9.8 * dt * 0.6
   chip.set_meta("vel", vel)
   chip.position += vel * dt
   chip.scale = Vector3.ONE * maxf(0.05, fade)

 for puff in dust_puffs.duplicate():
  puff.age += dt
  var pnode = puff.node
  if puff.age >= puff.life or not is_instance_valid(pnode):
   if is_instance_valid(pnode): pnode.queue_free()
   dust_puffs.erase(puff)
   continue
  var k = 1.0 - puff.age / puff.life
  pnode.position += Vector3(pnode.get_meta("vx", 0.0), pnode.get_meta("vy", 0.35), speed * 0.55) * dt
  var grow = 0.8 + (1.0 - k) * 1.2
  pnode.scale = Vector3(1.25, 0.65, 1.9) * grow if pnode.get_meta("streak", false) else Vector3.ONE * grow
  pnode.material_override.albedo_color.a = 0.5 * k
 for ring in land_rings.duplicate():
  ring.age += dt
  var rnode = ring.node
  if ring.age >= ring.life or not is_instance_valid(rnode):
   if is_instance_valid(rnode): rnode.queue_free()
   land_rings.erase(ring)
   continue
  var rk = 1.0 - ring.age / ring.life
  rnode.position.z += speed * 0.55 * dt
  rnode.scale = Vector3.ONE * (0.5 + (1.0 - rk) * 2.2)
  rnode.material_override.albedo_color.a = 0.55 * rk
 for spk in apex_sparks.duplicate():
  spk.age += dt
  var snode = spk.node
  if spk.age >= spk.life or not is_instance_valid(snode):
   if is_instance_valid(snode): snode.queue_free()
   apex_sparks.erase(spk)
   continue
  var sk = 1.0 - spk.age / spk.life
  snode.scale = Vector3.ONE * (0.6 + (1.0 - sk) * 1.6)
  snode.get_meta("mat").albedo_color.a = 0.95 * sk
 for wsh in whooshes.duplicate():
  wsh.age += dt
  var wn = wsh.node
  if wsh.age >= wsh.life or not is_instance_valid(wn):
   if is_instance_valid(wn): wn.queue_free()
   whooshes.erase(wsh)
   continue
  wn.position.z += 42.0 * dt
  wn.material_override.albedo_color.a = 0.75 * (1.0 - wsh.age / wsh.life)
 for pop in score_pops.duplicate():
  pop.age += dt
  var lnode = pop.node
  if pop.age >= pop.life or not is_instance_valid(lnode):
   if is_instance_valid(lnode): lnode.queue_free()
   score_pops.erase(pop)
   continue
  lnode.position.y = minf(lnode.position.y + dt * 1.2, float(pop.get("cap_y", 1.0e9)))
  # C1913: hold the callout at full strength for the first part of its life
  # and fade only at the end, so the words are crisp when they appear instead
  # of already a third transparent.
  var t: float = pop.age / pop.life
  lnode.modulate.a = 1.0 if t < 0.45 else 1.0 - (t - 0.45) / 0.55

# C2402: a hidden browser tab stops the frame loop, and the first frame after
# it comes back carries the whole absence as one delta. Everything downstream
# is dt-scaled, so a measured 30-second absence advanced a live run 451m with
# no hazard ever landing - a free Daily clear for anyone who switches tabs.
# Cap that one step on the web only, so a normal frame is never altered and the
# desktop tests that step the clock by hand keep working.
var last_frame_ms := 0

func step_after_gap(dt: float, gap_ms: int, web: bool) -> float:
 if web and gap_ms > 1000: return minf(dt, 0.1)
 return dt

func fade_dimmer(target_alpha: float, instant: bool = false) -> void:
 dim_fade_target = target_alpha
 if instant or not feel_allowed():
  dimmer.color.a = target_alpha
  dimmer.visible = target_alpha > 0.001
  return
 if target_alpha > 0.001 and not dimmer.visible:
  dimmer.color.a = 0.0
  dimmer.show()

func update_dimmer_fade(dt: float) -> void:
 if not is_instance_valid(dimmer): return
 var a := dimmer.color.a
 if absf(a - dim_fade_target) <= 0.001:
  dimmer.color.a = dim_fade_target
  dimmer.visible = dim_fade_target > 0.001
  return
 var step: float = maxf(dt, 0.0) / DIM_FADE_SECONDS * DIMMER_ALPHA
 dimmer.color.a = move_toward(a, dim_fade_target, step)
 dimmer.visible = true
 if absf(dimmer.color.a - dim_fade_target) <= 0.001:
  dimmer.color.a = dim_fade_target
  dimmer.visible = dim_fade_target > 0.001

func sync_message_back() -> void:
 if not is_instance_valid(message_back) or not is_instance_valid(message):
  return
 # Only cards, never the one-line cues that flash during a run.
 var row_list := String(message.text).split("\n")
 var rows := 0
 for row in row_list:
  if row.strip_edges() != "":
   rows += 1
 if not message.visible or rows < 3:
  message_back.visible = false
  return
 var line_h := message.get_line_height()
 # C2399ci: count every row, blank ones included. A card lays out its blank line
 # between the title and the body, and get_line_count() can still be a frame
 # behind on the frame a card appears, so counting only the non-empty rows left
 # the plate one line short and the last line sat straight on the world.
 var lines := maxi(message.get_line_count(), row_list.size())
 # C2399ci: the plate was capped at the label's fixed height, so a card whose
 # text runs taller than that height (the mission clear card gains a starlight
 # line) had its last line drawn straight on the world. Back the text the label
 # actually draws, not the height it was pinned to.
 var height: float = float(lines) * line_h + 14.0
 message_back.position = Vector2(message.position.x - 8.0, message.position.y - 7.0)
 message_back.size = Vector2(message.size.x + 16.0, height)
 message_back.visible = true

func _process(dt):
 sync_message_back()
 if OS.has_feature("web"):
  var now_ms := Time.get_ticks_msec()
  dt = step_after_gap(dt, now_ms - last_frame_ms if last_frame_ms > 0 else 0, true)
  last_frame_ms = now_ms
 if OS.has_feature("web") and OS.has_feature("debug"):
  var debug_entities = []
  for item in entities: debug_entities.append({"kind":item.get_meta("kind"),"x":item.position.x,"z":item.position.z,"lane":item.get_meta("lane",-1)})
  JavaScriptBridge.eval("window.neonQA="+JSON.stringify({"mode":mode,"level":level,"lane":lane,"height":height,"running":running,"paused":paused,"unlock":unlock,"pending":pending_advance,"action":action.text,"entities":debug_entities,"boss_lane":boss_lane,"boss_open":last_open,"boss_hp":boss_hp,"message":message.text,"pieces":pieces,"hearts":hearts,"dew":dew,"stats":stats,"options":options})+";",true)
 ui_clock += dt
 update_dimmer_fade(dt)
 # W26 cycle 72: shoot the star across the top of the sky, then fade it out.
 if ambient_star_allowed() and not paused:
  shoot_star_next -= dt
  if shoot_star_next <= 0 and shoot_star == null and is_instance_valid(overlay_root):
   shoot_star = ColorRect.new()
   shoot_star.color = Color("fff6d8")
   shoot_star.size = Vector2(46, 6)
   shoot_star.pivot_offset = Vector2(0, 3)
   var tail := ShaderMaterial.new()
   tail.shader = preload("res://scripts/visuals/ambient_star.gdshader")
   shoot_star.material = tail
   shoot_star.mouse_filter = Control.MOUSE_FILTER_IGNORE
   var sky_size := get_viewport().get_visible_rect().size
   # Scale the landscape arc to keep the streak in the upper part of the view.
   var sky_scale := 1.0
   if sky_size.x > sky_size.y:
    sky_scale = minf(1.0, sky_size.y / 844.0)
   var sy = shoot_star_rng.randf_range(30.0, 170.0) * sky_scale
   # Start beyond the actual right edge, not the 390px portrait edge.
   shoot_star_from = Vector2(sky_size.x + 40.0, sy)
   shoot_star_to = Vector2(-80.0, sy + 130.0 * sky_scale)
   # The streak extends back from its leading tip along its actual path.
   shoot_star.rotation = (shoot_star_from - shoot_star_to).angle()
   shoot_star.position = shoot_star_from
   overlay_root.add_child(shoot_star)
   # Scenery belongs behind the dimmer, HUD and buttons, not over their text.
   overlay_root.move_child(shoot_star, dimmer.get_index())
   shoot_star_t = 0.0
   shoot_star_next = shoot_star_rng.randf_range(8.0, 16.0)
 if shoot_star != null:
  if is_instance_valid(shoot_star):
   # Keep the horizontal travel speed of the original portrait streak.
   var travel_time: float = 0.9 * (shoot_star_from.x - shoot_star_to.x) / 510.0
   shoot_star_t += dt / travel_time
   var sk = clampf(shoot_star_t, 0.0, 1.0)
   shoot_star.position = shoot_star_from.lerp(shoot_star_to, sk)
   shoot_star.modulate.a = (1.0 - sk) * 0.9
   if shoot_star_t >= 1.0 or not ambient_star_allowed(): clear_ambient_star()
  else:
   shoot_star = null
 if not paused: update_feel(dt)
 # W26 cycle 70: the primary action button breathes while a card is up, so the
 # next step draws the eye (steady under light mode / reduced motion).
 if is_instance_valid(action):
  if action.visible and feel_allowed():
   action.self_modulate = Color(1, 1, 1).lerp(Color(1.0, 0.93, 0.7), 0.5 + 0.5 * sin(ui_clock * 3.0))
  else:
   action.self_modulate = Color(1, 1, 1)
 # W26 cycle 69: advance the beat-card fade even while the run is stopped.
 if beat_fade_t < 1.0:
  beat_fade_t = minf(1.0, beat_fade_t + dt / 0.3)
  if is_instance_valid(panel): panel.modulate.a = 1.0 - (1.0 - beat_fade_t) * (1.0 - beat_fade_t)
 if run_fade_t > 0:
  run_fade_t = maxf(0.0, run_fade_t - dt)
  if run_fade != null and is_instance_valid(run_fade):
   run_fade.modulate.a = run_fade_t / 0.35
   if run_fade_t <= 0: run_fade.visible = false
 if beat_countup_target >= 0:
  beat_countup_t += dt
  var count_frac = clampf(beat_countup_t / beat_countup_dur, 0.0, 1.0)
  var count_ease = 1.0 - (1.0 - count_frac) * (1.0 - count_frac)
  beat_countup_args[1] = int(round(beat_countup_target * count_ease))
  # W26 cycle 98: distance and treats tick up alongside the points
  # instead of sitting at their final values during the count.
  beat_countup_args[2] = int(round(beat_countup_dist_target * count_ease))
  beat_countup_args[3] = int(round(beat_countup_treats_target * count_ease))
  # W26 cycle 720: the run time sat at its final value while the other
  # numbers ticked up - tick it with the same ease so the row climbs together.
  beat_countup_args[4] = format_hud_elapsed(int(round(beat_countup_time_target * count_ease)))
  # W26 cycle 719: the breakdown sat at its final values while the points
  # ticked up, so the lines contradicted each other mid-count. Tick each
  # part and derive travel from the shown points so it always adds up.
  if beat_countup_parts.size() == 6:
   # Round the cumulative bonus total instead of rounding every source up
   # independently. That keeps the visible parts inside the headline total.
   var final_subtotal := 0
   var shown_subtotal := 0
   var shown_parts := [0]
   for i in range(1, beat_countup_parts.size()):
    final_subtotal += int(beat_countup_parts[i])
    var next_subtotal := mini(int(beat_countup_args[1]), roundi(final_subtotal * count_ease))
    shown_parts.append(next_subtotal - shown_subtotal)
    shown_subtotal = next_subtotal
   shown_parts[0] = int(beat_countup_args[1]) - shown_subtotal
   beat_countup_args[6] = format_breakdown_parts(shown_parts)
  var prior_lines := message.get_line_count()
  message.text = beat_countup_title + "\n\n" + format_run_result(beat_countup_args)
  # The animated numbers are still the same card. Reflow a newly wrapped
  # bonus row without sending a player who has paged down back to the top.
  if summary_scrolls(): summary_scroll_last_text = message.text
  # The zeroed first frame can be shorter than the final breakdown.
  # Keep the backing and Retry button clear of newly visible bonus lines.
  if message.get_line_count() != prior_lines: adapt_layout()
  if count_frac >= 1.0:
   beat_countup_target = -1
   # W26 cycle 724: the count-up lands silently. Close it with a single
   # soft settle note - the same star family that pays off the milestones,
   # quieter than the pickup cues so it reads as a period, not a reward.
   sound("star", 1.5, -20.0)
 if not running or paused: return
 elapsed += dt
 if story_line_time > 0: story_line_time -= dt
 ground_scroll = fmod(ground_scroll + speed * dt / 25.0, 1.0)
 ground.material_override.set_shader_parameter("scroll",-ground_scroll)
 if sky_stars and sky_stars.visible and feel_allowed():
  star_twinkle += dt
  for i in range(mini(36, star_data.size())):
   var d = star_data[i]
   var sc = d.base * (1.0 + 0.45 * sin(star_twinkle * 2.4 + d.phase))
   sky_stars.multimesh.set_instance_transform(i, Transform3D(Basis.IDENTITY.scaled(Vector3.ONE * sc), d.pos))
 shoot_star_clock -= dt
 if shoot_star_clock <= 0 and feel_allowed():
  spawn_shooting_star()
  shoot_rng.seed = int(elapsed * 1000.0) + 999
 shoot_star_clock = shoot_rng.randf_range(9.0, 16.0)
 for st in shooting_stars.duplicate():
  st.age += dt
  var sn = st.node
  if st.age >= st.life or not is_instance_valid(sn):
   if is_instance_valid(sn): sn.queue_free()
   shooting_stars.erase(st)
   continue
  sn.position += st.vel * dt
  sn.get_meta("mat").albedo_color.a = 1.0 - st.age / st.life
 wind_clock -= dt
 if speed > 20 and wind_clock <= 0 and feel_allowed():
  spawn_wind_streak()
  wind_clock = 0.16
 for ws2 in wind_streaks.duplicate():
  ws2.age += dt
  var wn2 = ws2.node
  if ws2.age >= ws2.life or not is_instance_valid(wn2):
   if is_instance_valid(wn2): wn2.queue_free()
   wind_streaks.erase(ws2)
   continue
  wn2.position.z += speed * 1.6 * dt
  wn2.material_override.albedo_color.a = 0.55 * (1.0 - ws2.age / ws2.life)
 var motes_on = feel_allowed() and running
 if motes_on and motes.size() == 0: spawn_motes()
 for m in motes:
  var mn = m.node
  if not is_instance_valid(mn): continue
  mn.visible = motes_on
  if motes_on:
   mn.position.z += speed * dt * 0.5
   if mn.position.z > 6:
    mn.position.z = -55
    mn.position.x = (-1.0 if randf() < 0.5 else 1.0) * randf_range(1.7, 2.9)
   mn.position.y = m.base_y + 0.25 * sin(elapsed * 1.6 + m.phase)
   mn.material_override.albedo_color.a = 0.55 + 0.35 * sin(elapsed * 3.0 + m.phase)
 if not reduced_motion():
  for p in scene_props:
   p.position.z += speed * dt
   if p.position.z > 10: p.position.z -= 145
  for b in batched_props:
   if is_instance_valid(b): b.advance(speed * dt)
  if scenery and scenery.visible:
   for p in scenery.get_children():
    p.position.z += speed * dt
    if p.position.z > 10: p.position.z -= 85
   for b in scenery_batches:
    if is_instance_valid(b): b.sync_followers()
  if bridge_rail and bridge_rail.visible:
   bridge_rail.position.z = fposmod(bridge_rail.position.z + speed * dt, RAIL_SPAN)
 distance += speed * dt
 score += speed * dt * 2
 # The Daily ritual ends at a fixed distance; say so at the halfway point.
 if mode == "daily" and not path_half_announced and distance >= DAILY_GOAL / 2.0 and distance < DAILY_GOAL:
  path_half_announced = true
  var last_clear := str(stats.get("daily_last_date", ""))
  var streak := int(stats.get("daily_streak", 0))
  pickup_feedback = "HALFWAY TO %dm" % DAILY_GOAL
  if rng.seed == daily_seed():
   if last_clear.is_empty() and streak == 0:
    pickup_feedback = "HALFWAY TO YOUR FIRST CLEAR"
   elif not last_clear.is_empty() and last_clear < date_days_ago(1) and streak > 0:
    pickup_feedback = "HALFWAY TO A NEW STREAK"
   elif last_clear == date_days_ago(1) and streak > 0:
    pickup_feedback = "HALFWAY TO A %d-DAY STREAK" % (streak + 1)
   elif last_clear == daily_date():
    pickup_feedback = "HALFWAY · BEST: %s PTS" % format_result_number(run_best_at_start) if run_best_at_start > 0 else "HALFWAY THROUGH REPLAY"
  else:
   pickup_feedback = "HALFWAY THROUGH REPLAY" if last_clear == daily_date() else "HALFWAY TO TODAY'S CLEAR"
  pickup_feedback_time = 1.8
 var big_distance_mark := false
 if mode in ["easy","normal","hard","chase","daily"] and int(distance) / 100 > dist_mark:
  dist_mark = int(distance) / 100
  # W26 cycle 40: every fifth milestone pops gold - the big marks earn a beat.
  var big = dist_mark % 5 == 0
  # W26 cycle 207: the 500m marks already pop gold (c40) - chime them too,
  # so the big milestones read in the audio channel like every other payoff.
  big_distance_mark = big
  if feel_allowed():
   # C1900: at 1.4 the pop landed on the runner's head and hid the character
   # at the moment the player is dodging. 2.2 clears the head and stays well
   # under the HUD bars.
   # C2022: past 999m these marks printed "1000m" while the HUD row read
   # "1,000m" - one number, two spellings, one glance apart.
   spawn_score_pop(player.position + Vector3(0, 2.2, 0), "%sm!" % format_result_number(dist_mark * 100) if big else "%sm" % format_result_number(dist_mark * 100), Color("ffe9a8") if big else Color("d8ccff"))
  # W26 cycle 604: text parity for the big marks (c174/c175) - a feel-gated
  # pop and a chime leave reduced-motion players no word on the milestone.
  if big:
   pickup_feedback = "%sm!" % format_result_number(dist_mark * 100)
   pickup_feedback_time = 1.2
  # W26 cycle 833: the 100m marks were a feel-gated pop with no chime and no
  # text - reduced-motion and light-mode players got no word until 500m.
  # Give the small marks the same text parity c604 gave the big ones.
  else:
   pickup_feedback = "%sm" % format_result_number(dist_mark * 100)
   pickup_feedback_time = 1.2
 var best_just_announced := check_new_best()
 var score_best_note: AudioStreamPlayer = audio_players.back() if best_just_announced and options.sound else null
 if is_instance_valid(score_best_note): duck_lane_shuffle()
 # Both milestones use the same chime. Play it only once if they coincide.
 var big_mark_note: AudioStreamPlayer = null
 if big_distance_mark and not best_just_announced:
  sound("star")
  if options.sound: big_mark_note = audio_players.back()
  duck_lane_shuffle()
 if mode == "daily" and running and distance >= DAILY_GOAL:
  var prev_daily = str(stats.get("daily_last_date", ""))
  var today := daily_date()
  var yesterday := date_days_ago(1)
  var extends_streak: bool = prev_daily == yesterday
  var replaying_today: bool = prev_daily == today
  var prior_best_streak := int(stats.get("daily", {}).get("best_streak", 0))
  var restarting_streak: bool = not prev_daily.is_empty() and prev_daily < yesterday and int(stats.get("daily_streak", 0)) > 0
  if not replaying_today:
   stats["daily_streak"] = int(stats.get("daily_streak", 0)) + 1 if extends_streak else 1
   # C2083: keep the longest streak ever reached - the stats block only ever
   # showed the live one, so a personal best streak left no record.
   if stats.get("daily") is Dictionary and int(stats.daily.get("best_streak", 0)) < int(stats["daily_streak"]):
    stats.daily["best_streak"] = int(stats["daily_streak"])
  stats["daily_last_date"] = today
  var daily_title := "DAILY REPLAY COMPLETE" if replaying_today else "DAILY RITUAL CLEARED"
  var current_route: bool = rng.seed == daily_seed()
  var route_caption := "New route at local midnight."
  if not current_route:
   route_caption = "Prior route finished." if replaying_today else "Cleared on the prior route."
  var daily_note := "Today's clear already counted." if replaying_today else "A new seeded run arrives tomorrow"
  if not current_route:
   daily_note = "Today's clear already counted. Prior route finished." if replaying_today else route_caption
  var streak := int(stats.get("daily_streak", 0))
  if replaying_today and streak >= 2:
   daily_note = "Your %d-day streak is safe.\n%s" % [streak, route_caption]
  elif replaying_today and streak == 1:
   daily_note = "Day 1 kept. " + route_caption
  elif not replaying_today and streak == 1:
   var day_one := "Back to day 1!" if restarting_streak else "Day 1!"
   daily_note = "%s %s\nClear again tomorrow for day 2." % [day_one, route_caption]
  elif not replaying_today and streak >= 2:
   daily_note = "%d days in a row! %s" % [streak, route_caption]
   if prior_best_streak > 0 and streak > prior_best_streak:
    daily_note = "%d days in a row · new streak record!\n%s" % [streak, route_caption]
  # C2078: a same-day replay was filed in the run history as a fresh clear.
  var history_note := DAILY_CLEAR_OUTCOME
  if replaying_today: history_note = DAILY_REPLAY_FINISH_OUTCOME
  elif not current_route: history_note = DAILY_PRIOR_CLEAR_OUTCOME
  finish_run(daily_note, daily_title, history_note)
  # W26 cycle 92: the daily ritual is the mode's payoff - give it the same
  # gold beat-screen flash a new best earns (c58).
  if feel_allowed(): flash_gold_beat()
  # W26 cycle 197: the flash is feel-gated and failure beats all have sound -
  # the day's payoff was the only silent beat. Chime at every motion setting.
  sound("star", 0.87 if replaying_today else 1.19 if extends_streak else 1.0, -14.0 if replaying_today else -8.0)
 var gold_unlock_note: AudioStreamPlayer = null
 var gold_just_unlocked: bool = not run_goal and distance >= 250 and collected >= 10 and mode not in ["story","mission","daily"]
 if gold_just_unlocked:
  run_goal = true
  if gold_at < 0.0: gold_at = elapsed
  var first_gold: bool = not gold_unlocked
  if first_gold:
   gold_unlocked = true
   options.gold = true
   save_options()
   apply_options()
  message.text = "GOLD ACCENTS UNLOCKED - 250m + 10 treats" if first_gold else "GOLD EARNED - 250m + 10 treats"
  # W26 cycle 50: the gold unlock is the run's payoff moment - celebrate it
  # with a gold burst and pop, not just a message line (feel-gated).
  if feel_allowed():
   spawn_score_pop(player.position + Vector3(0, 2.0, -1.0), "GOLD!", Color("ffd76a"))
   spawn_burst(player.position + Vector3(0, 1.0, 0), Color("ffd76a"), 14, 3.2, 3.6)
  banner_time = 3.0
  # Score best and big distance marks already use this same chime.
  if not best_just_announced and not big_distance_mark:
   sound("star")
   if options.sound: gold_unlock_note = audio_players.back()
   duck_lane_shuffle()
  spawn_burst(player.position + Vector3(0, 1.0, 0), Color("ffd76a"), 16, 3.0, 3.6)
 # W26 cycle 86: distance milestones land at 100/200/300m, so the 250m goal
 # leg completes silently - call it out when treats are still short (when
 # both legs land together, the gold celebration above owns the moment).
 var distance_goal_note: AudioStreamPlayer = null
 var distance_goal_feedback_due := false
 if not dist_goal_announced and distance >= 250 and mode in ["easy","normal","hard","chase"]:
  dist_goal_announced = true
  if collected < 10 and not run_goal:
   distance_goal_feedback_due = true
   pickup_feedback = "250M DONE - %d %s TO GO" % [10 - collected, "TREAT" if 10 - collected == 1 else "TREATS"]
   # Leave the chime to the personal best if both land on this frame.
   if not best_just_announced and (best_tape_dist <= 0 or distance < best_tape_dist):
    sound("star", 0.84)
    if options.sound: distance_goal_note = audio_players.back()
    duck_lane_shuffle()
   pickup_feedback_time = 2.0
   if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 2.0, 0), "250M DONE!", Color("ffe9a8"))
 var chain_time_before: float = chain_time
 chain_time = maxf(0, chain_time - dt)
 # W26 cycle 99: the magnet window closing was silent - the aura ring
 # just vanished and the pull radius snapped back. Name the fade.
 var magnet_was = magnet_time
 magnet_time = maxf(0, magnet_time - dt)
 var magnet_expired: bool = magnet_was > 0 and magnet_time <= 0
 # Give the audible warning to the same timer as the bar.
 var magnet_warning_due: bool = magnet_was >= 1.0 and magnet_time < 1.0 and magnet_time > 0.0
 var chain_warning_due: bool = magnet_time <= 0.0 and chain == 2 and chain_time_before >= 1.0 and chain_time < 1.0 and chain_time > 0.0
 if magnet_expired:
  pickup_feedback = "MAGNET FADED"
  pickup_feedback_time = 0.9
  # W26 cycle 702: the aura's fade-out runs for everyone - a one-shot alpha
  # dim, no motion. Rotation, pulse and shrink stay feel-gated below.
  magnet_fade_t = 0.4
 # W26 cycle 73: a 2/3 chain expiring earns a soft "SO CLOSE!" - the miss was
 # silent, and the hot-bar warning (c68) needs a beat when it goes unheeded.
 var chain_loss_due: bool = chain_time <= 0 and chain == 2 and not magnet_expired
 if chain_time <= 0:
  if chain == 2:
   if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 2.0, 0), "SO CLOSE!", Color("d8ccff"), true)
   # W26 cycle 176: the 2/3 chain expiring was a feel-gated pop only - the
   # miss teaches the window, so name it in text too (c172-c175 parity).
   pickup_feedback = "SO CLOSE! CHAIN LOST"
   pickup_feedback_time = 1.4
   # The "1 MORE!" callout is as obsolete on a lost chain as on a paid one -
   # clear it the same way the +25 payoff does.
   for pop in score_pops.duplicate():
    if is_instance_valid(pop.node) and pop.node.text == "1 MORE!":
     pop.node.queue_free(); score_pops.erase(pop)
  chain = 0
 var shield_ahead_due := false
 var reached_ramp_cue := false
 var reached_top_speed_cue := false
 var top_speed_note: AudioStreamPlayer = null
 var ramp_note: AudioStreamPlayer = null
 if mode in ["easy", "normal", "hard"]:
  speed = minf(23 if mode == "easy" else 38 if mode == "hard" else 32, speed + dt * (0.2 if mode == "easy" else 0.42 if mode == "hard" else 0.35))
  top_speed_reached = maxf(top_speed_reached, speed)
  if animator: animator.speed_scale = anim_speed_scale()
  # W26 cycle 105: easy (23) and hard (38) reach their speed caps with no
  # callout - only normal's cap (32) coincides with a FASTER! milestone.
  var speed_cap = 23.0 if mode == "easy" else 38.0 if mode == "hard" else 32.0
  if not top_speed_announced and speed >= speed_cap and mode != "normal":
   top_speed_announced = true
   sound("whoosh", 1.28) # A brighter cue marks the final speed.
   reached_top_speed_cue = true
   if options.sound: top_speed_note = audio_players.back()
   if feel_allowed():
    spawn_score_pop(player.position + Vector3(0, 1.8, 0), "TOP SPEED!", Color("ffcf9f"))
    spawn_whoosh(-1)
    spawn_whoosh(1)
   # W26 cycle 174: the pop is feel-gated - reduced-motion players got no
   # word the run hit its cap. Text parity, same as c172's phase shifts.
   # W26 cycle 603: a chain or magnet window closing on the cap frame keeps
   # the text slot, same as the ramps (c601/c602).
   if not chain_loss_due and not magnet_expired and not best_just_announced and not distance_goal_feedback_due and not big_distance_mark:
    pickup_feedback = "TOP SPEED!"
    pickup_feedback_time = 1.2
  for m in [32, 26, 20]:
   if speed >= m and speed_mark < m:
    speed_mark = m
    reached_ramp_cue = m != speed_cap
    if reached_ramp_cue: duck_lane_shuffle()
    # The early and middle ramps build audibly toward top speed.
    # W26 cycle 608: in hard the 32 ramp is not the cap - it played the first
    # ramp's quiet low whoosh, breaking the build. Keep it rising.
    var ramp_gain := -8.0 if m == speed_cap else -11.0 if m >= 26 else -14.0
    sound("whoosh", 1.28 if m == speed_cap or m == 32 else 1.13 if m == 26 else 1.0, ramp_gain)
    if m == speed_cap:
     reached_top_speed_cue = true
     if options.sound: top_speed_note = audio_players.back()
    elif options.sound: ramp_note = audio_players.back()
    # W26 cycle 35: call out speed milestones - the ramp is silent otherwise.
    if feel_allowed():
     spawn_score_pop(player.position + Vector3(0, 1.8, 0), "FASTER!", Color("ffcf9f"))
     # W26 cycle 65: wind rush on both sides sells the speed milestone.
     spawn_whoosh(-1)
     spawn_whoosh(1)
    # W26 cycle 174: same parity for the speed milestones - the ramp is a
    # survival fact, not just juice, so name it in the text channel too.
    # W26 cycle 601: a chain expiring on the ramp frame keeps the text slot -
    # the miss teaches the window, while FASTER! recurs every run. The same
    # holds for the magnet window closing (c602).
    if not chain_loss_due and not magnet_expired and not best_just_announced and not distance_goal_feedback_due and not big_distance_mark:
     pickup_feedback = "FASTER!"
     pickup_feedback_time = 1.2
    break
  shield_time -= dt
  if shield_time <= 0:
   var shield_pickup = box(Vector3(0.6, 0.6, 0.6), Vector3(LANES[rng.randi_range(0,2)], 1.0, -40), Color("6cffb9"))
   # W26 cycle 689: the pickup wears the same mint bubble as the held shield.
   shield_pickup_visual.build(shield_pickup)
   shield_pickup.set_meta("kind", "shield")
   entities.append(shield_pickup)
   shield_ahead_due = not shield
   shield_time = 18
 if unlock and not playable_sea_exit():
  update_unlock(dt)
  return
 var frame_start_x: float = player.position.x
 treats_this_frame = 0
 var stars_this_frame := 0
 var frame_start_height: float = height
 var frame_start_slide: float = slide_time
 var was_guarded: bool = guard > 0.0
 guard = maxf(0, guard - dt)
 # W26 cycle 45: the bunny flickers while the guard window protects it.
 if feel_allowed():
  player.visible = guard <= 0 or int(elapsed * 9.0) % 2 == 0
 elif not player.visible:
  player.visible = true
 if feel_allowed() and height < 0.05:
  dust_time += dt
  # W26 cycle 3: slides kick up a denser, stretched dust streak.
  var interval = 0.08 if slide_time > 0 else 0.14
  if dust_time >= interval:
   dust_time = 0.0
   spawn_dust(player.position, slide_time > 0)
 else: dust_time = 0.0
 var was_sliding: bool = slide_time > 0.0
 var slide_was: float = slide_time
 slide_time = maxf(0, slide_time - dt)
 # W26 cycle 715: the slide entry squashes (c714) - the release springs
 # back with a small stretch as the Duck clip hands back to Run.
 if slide_was > 0.0 and slide_time == 0.0 and feel_allowed(): squash_t = 0.18; squash_amp = 0.08
 var slide_ended: bool = was_sliding and slide_time == 0.0
 if running and not unlock and banner_time > 0:
  banner_time -= dt
  if banner_time <= 0: message.text = ""
 fire_time = maxf(0, fire_time - dt)
 guardian_feedback_time = maxf(0, guardian_feedback_time - dt)
 pickup_feedback_time = maxf(0, pickup_feedback_time - dt)
 chain_reward_time = maxf(0, chain_reward_time - dt)
 if lane != prev_lane:
  if feel_allowed() and height < 0.05: spawn_lane_dust(lane - prev_lane)
  prev_lane = lane
 # W26 cycle 66: the personal-best tape slides toward the player like track
 # geometry; crossing it pops a gold celebration.
 var distance_record_note: AudioStreamPlayer = null
 var crossed_best_tape := false
 if best_tape_dist > 0 and running:
  var tape_left = best_tape_dist - distance
  if tape_left <= 0:
   if best_tape != null and is_instance_valid(best_tape): best_tape.queue_free()
   best_tape = null
   best_tape_dist = -1
   crossed_best_tape = true
   # A solo distance record has a bright finish note; shared marks chime once.
   if not best_just_announced and not big_distance_mark and not gold_just_unlocked:
    sound("star", 1.33)
    if options.sound: distance_record_note = audio_players.back()
    duck_lane_shuffle()
   # W26 cycle 175: crossing your best distance announced itself only in a
   # feel-gated pop - text parity for reduced-motion players (c172/c174).
   pickup_feedback = "BEST DISTANCE!"
   pickup_feedback_time = 1.6
   if feel_allowed():
    spawn_score_pop(player.position + Vector3(0, 1.8, 0), "BEST DISTANCE!", Color("ffd76a"), true)
    spawn_burst(player.position + Vector3(0, 1.1, 0), Color("ffd76a"), 10, 2.6, 3.0)
  elif tape_left < BEST_TAPE_REVEAL_M:
   if best_tape == null:
    # W26 cycle 76: checkered finish-line tape - gold/dark squares read as a
    # finish line up close while the gold band still reads at distance.
    # C2076: the checker builder is shared with the Daily goal tape.
    best_tape = build_tape(Color("ffd76a"))
    add_child(best_tape)
   best_tape.position.z = -tape_left
   if feel_allowed(): best_tape.get_meta("gold_mat").emission_energy_multiplier = 1.2 + 0.8 * sin(elapsed * 6.0)
 # C2076: reveal the Daily finish line the same way the gold tape reveals.
 if goal_tape_dist > 0 and running:
  var goal_left = goal_tape_dist - distance
  if goal_left <= 0:
   if goal_tape != null and is_instance_valid(goal_tape): goal_tape.queue_free()
   goal_tape = null
   goal_tape_dist = -1
  elif goal_left < BEST_TAPE_REVEAL_M:
   if goal_tape == null:
    goal_tape = build_tape(Color("9fffc8"))
    add_child(goal_tape)
   goal_tape.position.z = -goal_left
   if feel_allowed(): goal_tape.get_meta("gold_mat").emission_energy_multiplier = 1.2 + 0.8 * sin(elapsed * 6.0 + 1.6)
 player.position.x = lerpf(player.position.x, LANES[lane], minf(1, dt * 12))
 jump_buffer = maxf(0, jump_buffer - dt)
 slide_buffer = maxf(0, slide_buffer - dt)
 var jump_takeoff_now: bool = height <= 0.01 and velocity > 0.0
 velocity -= (19 if mode == "story" and level == 1 else 26) * dt
 if height > 0.05: air_latch = true
 var was_air = air_latch
 var feet_were_off_track: bool = height > 0.0
 height = maxf(0, height + velocity * dt)
 # When a buffered jump fires on contact, let its takeoff own the sound.
 var landing_speed: float = -velocity if feet_were_off_track and height == 0 and jump_buffer <= 0.0 else 0.0
 if was_air and height == 0 and feel_allowed(): spawn_land_dust(player.position); spawn_land_ring(player.position); squash_t = 0.18; squash_amp = -0.14; land_t = 0.2; play_animation("Jump_Land")
 if height == 0: air_latch = false
 var reached_jump_crest: bool = not apex_done and velocity <= 0 and height > 0.3
 if reached_jump_crest:
  apex_done = true
  if feel_allowed(): spawn_apex_spark(player.position + Vector3(0, 1.7, 0))
 if height == 0:
  velocity = 0
  if jump_buffer > 0:
   input_action(0)
   jump_takeoff_now = velocity > 0.0
  elif slide_buffer > 0:
   # C2319: the slide the player asked for a moment before touchdown.
   slide_buffer = 0
   input_action(2)
 player.position.y = height
 var grounded_slide_end: bool = slide_ended and height == 0.0 and velocity <= 0.0
 if guard > 0 and guard_bubble == null and is_instance_valid(player):
  guard_bubble = MeshInstance3D.new()
  var gmesh = SphereMesh.new()
  gmesh.radius = 0.9
  gmesh.height = 1.5
  gmesh.radial_segments = 12
  gmesh.rings = 7
  guard_bubble.mesh = gmesh
  var gmat = StandardMaterial3D.new()
  gmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  gmat.albedo_color = Color("ffb27a", 0.3)
  gmat.emission_enabled = true
  gmat.emission = Color("ff8a4d")
  gmat.emission_energy_multiplier = 1.4
  gmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
  guard_bubble.material_override = gmat
  guard_bubble.position = Vector3(0, 0.85, 0)
  player.add_child(guard_bubble)
 if guard_bubble != null and is_instance_valid(guard_bubble):
  guard_bubble.visible = guard > 0
  if guard_bubble.visible and feel_allowed():
   guard_bubble.material_override.albedo_color.a = 0.26 + 0.1 * sin(elapsed * 9.0)
 if magnet_time > 0 and magnet_ring == null and is_instance_valid(player):
  magnet_ring = MeshInstance3D.new()
  var rmesh = TorusMesh.new()
  rmesh.inner_radius = 1.15
  rmesh.outer_radius = 1.35
  rmesh.rings = 24
  rmesh.ring_segments = 10
  magnet_ring.mesh = rmesh
  var rmat = StandardMaterial3D.new()
  rmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  rmat.albedo_color = Color("6cd8ff", 0.55)
  rmat.emission_enabled = true
  rmat.emission = Color("6cd8ff")
  rmat.emission_energy_multiplier = 0.8
  magnet_ring.material_override = rmat
  magnet_ring.position = Vector3(0, 0.12, 0)
  player.add_child(magnet_ring)
 if magnet_ring != null and is_instance_valid(magnet_ring):
  if magnet_time > 0: magnet_fade_t = 0.0
  elif magnet_fade_t > 0.0:
   magnet_fade_t = maxf(0.0, magnet_fade_t - dt)
   if magnet_fade_t <= 0.0: magnet_ring.material_override.albedo_color.a = 0.55
  magnet_ring.visible = magnet_time > 0 or magnet_fade_t > 0.0
  if magnet_ring.visible and feel_allowed():
   magnet_ring.rotation.y += dt * 1.6
   var mr = 1.0 + 0.08 * sin(elapsed * 4.0)
   var ma = 0.55
   if magnet_fade_t > 0.0:
    var k = magnet_fade_t / 0.4
    mr *= 0.35 + 0.65 * k
    ma *= k
   magnet_ring.scale = Vector3(mr, 1.0, mr)
   magnet_ring.material_override.albedo_color.a = ma
  elif magnet_ring.visible and magnet_fade_t > 0.0:
   # W26 cycle 702: reduced motion and light mode see the same 0.4s dim-out
   # instead of the ring popping away on the expiry frame.
   magnet_ring.material_override.albedo_color.a = 0.55 * (magnet_fade_t / 0.4)
 if shield and shield_bubble == null and is_instance_valid(player):
  shield_bubble = MeshInstance3D.new()
  var bmesh = SphereMesh.new()
  bmesh.radius = 0.95
  bmesh.height = 1.6
  bmesh.radial_segments = 14
  bmesh.rings = 8
  shield_bubble.mesh = bmesh
  var bmat = StandardMaterial3D.new()
  bmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  bmat.albedo_color = Color("6cffb9", 0.22)
  bmat.emission_enabled = true
  bmat.emission = Color("6cffb9")
  bmat.emission_energy_multiplier = 0.5
  shield_bubble.material_override = bmat
  shield_bubble.position = Vector3(0, 0.85, 0)
  player.add_child(shield_bubble)
 if shield_bubble != null and is_instance_valid(shield_bubble):
  if shield_pop_t > 0.0:
   shield_pop_t = maxf(0.0, shield_pop_t - dt)
   if shield_pop_t <= 0.0: shield_bubble.scale = Vector3.ONE
  shield_bubble.visible = shield or shield_pop_t > 0.0
  if shield and feel_allowed():
   shield_bubble.material_override.albedo_color.a = 0.22 + 0.08 * sin(elapsed * 3.0)
   shield_bubble.scale = Vector3.ONE
  elif shield_pop_t > 0.0:
   var pk = shield_pop_t / 0.35
   # W26 cycle 703: reduced motion and light mode get the same dim-out
   # without the expanding pop, so a save never vanishes mid-frame.
   if feel_allowed(): shield_bubble.scale = Vector3.ONE * (1.45 - 0.45 * pk)
   shield_bubble.material_override.albedo_color.a = 0.30 * pk
 if squash_t > 0.0 and feel_allowed():
  squash_t = maxf(0.0, squash_t - dt)
  var d = squash_amp * sin(PI * (1.0 - squash_t / 0.18))
  player.scale = Vector3(1.0 - 0.5 * d, 1.0 + d, 1.0 - 0.5 * d)
 elif player.scale != Vector3.ONE:
  player.scale = Vector3.ONE
 update_landing_shadow()
 if is_instance_valid(player_shield_ring):
  player_shield_ring.position = Vector3(player.position.x, 0.02, player.position.z)
  player_shield_ring.visible = player.visible and shield
  if feel_allowed():
   var ring_pulse: float = 1.0 + 0.06 * sin(elapsed * 4.0)
   player_shield_ring.scale = Vector3(ring_pulse, 1.0, ring_pulse)
  elif player_shield_ring.scale != Vector3.ONE:
   player_shield_ring.scale = Vector3.ONE
 if feel_allowed():
  lane_lean = move_toward(lane_lean, 0.0, dt * 5.0)
  player.rotation.z = lane_lean * 0.28
 elif player.rotation.z != 0.0:
  player.rotation.z = 0.0
 # W26 cycle 706: the hit flinch owns the character briefly; a jump or
 # slide takes over cleanly instead of waiting out the lockout.
 if react_t > 0.0:
  react_t = maxf(0.0, react_t - dt)
  if height > 0.05 or slide_time > 0: react_t = 0.0
 if takeoff_t > 0.0:
  takeoff_t = maxf(0.0, takeoff_t - dt)
  if height <= 0.05: takeoff_t = 0.0 # a cut-short hop hands locomotion back
 if land_t > 0.0:
  land_t = maxf(0.0, land_t - dt)
  if height > 0.05 or slide_time > 0: land_t = 0.0 # airborne or sliding hands locomotion back
 if boss_flash_t > 0.0:
  boss_flash_t = maxf(0.0, boss_flash_t - dt)
  # W26 cycle 716: repaint directly - the fight loop's art pass does not
  # run once the finale starts, which used to leave the flash stuck on.
  if boss_flash_t == 0.0 and is_instance_valid(boss): boss.set_meta("visual_state",""); update_guardian_art(last_open)
 if boss_ring_pop_t > 0.0:
  boss_ring_pop_t = maxf(0.0, boss_ring_pop_t - dt)
  if is_instance_valid(boss): boss.get_node("EclipseRing").scale = Vector3.ONE * (1.0 + 0.15 * boss_ring_pop_t / 0.18)
 if react_t <= 0.0 and takeoff_t <= 0.0 and land_t <= 0.0: play_animation("Duck" if slide_time > 0 else "Jump_Idle" if height > 0.05 else "Run")
 if animator and current_action == "Run" and not animator.is_playing(): current_action = ""; play_animation("Run")
 var shadow_mode: bool = mode == "chase" or (mode == "story" and level == 4)
 if shadow_mode:
  shadow_gap -= dt * 1.1
  if running and shadow_gap < closest_shadow_gap: closest_shadow_gap = shadow_gap
  # C1852: crossing into the TOO CLOSE band played nothing - the HUD row and
  # the red creep were the only signs. Sound the entry once, then re-arm when
  # the Shadow backs off (a treat buys 1.4m), with a short cooldown so a gap
  # hovering on 6.0m cannot machine-gun the cue.
  shadow_close_cue_t = maxf(0.0, shadow_close_cue_t - dt)
  if shadow_gap >= 6.0:
   shadow_close_cue_armed = true
  elif running and shadow_close_cue_armed and shadow_close_cue_t <= 0.0:
   shadow_close_cue_armed = false
   shadow_close_cue_t = 4.0
   sound("bolt_warning", 0.72, -16.0)
   if options.sound and not audio_players.is_empty(): audio_players.back().set_meta("shadow_warning", true)
  # W26 cycle 43: the shadow was only a HUD number - now it looms on screen.
  # W26 cycle 696: reduced motion gets the same looming vignette, held
  # steady instead of pulsing (c687's lane-paint rule) - the creation gate
  # used to hide it from exactly the players who need the extra channel.
  if shadow_creep == null:
   shadow_creep = TextureRect.new()
   var grad = Gradient.new()
   grad.set_color(0, Color(0.02, 0.0, 0.05, 0.0))
   grad.set_color(1, Color(0.02, 0.0, 0.05, 0.85))
   var gtex = GradientTexture2D.new()
   gtex.gradient = grad
   # C1920: the gradient started at the very top of the screen, so the creep
   # also dimmed the HUD block - at 3.2m the gold objective line lost a third
   # of its brightness (measured 214 -> 143) exactly when the player needs to
   # read it. Start the gradient below the HUD text; the bottom of the screen
   # keeps the same weight.
   gtex.fill_from = Vector2(0.5, 0.44)
   gtex.fill_to = Vector2(0.5, 1.0)
   shadow_creep.texture = gtex
   shadow_creep.mouse_filter = Control.MOUSE_FILTER_IGNORE
   shadow_creep.set_anchors_preset(Control.PRESET_FULL_RECT)
   shadow_creep.modulate.a = 0.0
   overlay_root.add_child(shadow_creep)
  if shadow_creep != null and is_instance_valid(shadow_creep):
   if not shadow_creep.visible: shadow_creep.show()
   var ck = clampf((14.0 - shadow_gap) / 11.5, 0.0, 1.0)
   # C2301: the creep reaches 0.85 alpha, which is the point - but it is also
   # the whole lower screen going dark, and a player who needs the track clear
   # had no way to ask for less. Opt-in only; the default is untouched.
   if options.get("softercreep", false): ck = minf(ck, 0.55)
   shadow_creep.modulate.a = ck * (0.85 + 0.15 * sin(elapsed * 5.0)) if feel_allowed() else ck * 0.85
   # W26 cycle 83: inside the TOO CLOSE! window the creep flushes red and
   # pulses harder - the danger escalation reads before the text is parsed.
   if shadow_gap < 6.0 and running:
    var danger = 0.5 + 0.5 * sin(elapsed * 11.0) if feel_allowed() else 0.6
    shadow_creep.modulate = Color(1.0, 0.55 + 0.25 * (1.0 - danger), 0.6, ck * (0.85 + 0.15 * danger))
   else:
    shadow_creep.modulate = Color(1, 1, 1, shadow_creep.modulate.a)
  if shadow_gap <= 2.5:
   # C2295: Chase already said "at full health" when the Shadow caught a
   # three-heart run (W26 c201), because "3 hearts left" reads as if hearts
   # were the cause. Shadow Comet runs the same Shadow and the same catch, and
   # its checkpoint card still counted hearts, so the two modes described one
   # event two ways. One wording now, for both.
   var catch_result := "Shadow caught you at full health." if hearts == STARTING_HEARTS else "Shadow caught you: %d %s left." % [hearts, "heart" if hearts == 1 else "hearts"]
   var advice := "Treats repel Shadow. Hits draw it in."
   if shield: advice = "Treats push Shadow back. Shields can't."
   elif hearts == STARTING_HEARTS: advice = "Shadow gains 1.1m a second. Grab treats."
   if mode == "story":
    record_story_attempt("shadow checkpoint retry")
    # C1827: the Chase card counts the breathing-room escapes (c1824); the
    # Shadow Comet checkpoint card runs the same Shadow and never said.
    var escape_note := ""
    if shadow_reliefs > 0:
     escape_note = "\nBreathing room earned %d %s" % [shadow_reliefs, "time" if shadow_reliefs == 1 else "times"]
    show_beat("The silver bell rings", catch_result + "\n" + advice + escape_note + "\n" + checkpoint_pieces_text(), "RETRY CHECKPOINT")
    sound("bell")
   else:
    # W26 cycle 201: the story shadow-catch rings the bell; the chase-mode
    # catch ended the run in silence. Sound the defeat like a hazard death.
    catch_result += "\n" + advice
    # W26 cycle 1808: a catch read "CHASE RUN COMPLETE", the same headline as
    # a run that simply ended. Name what ended it.
    shadow_caught_this_run = true
    finish_run(catch_result, "CAUGHT", catch_result.replace("\n", " "))
    sound("hurt", 0.65) # The shadow reaching you sounds lower than a collision.
   return
 var ring_launched_now := false
 var bolt_launched_now := false
 if playable_sea_exit():
  pass # Authored exit only: ordinary movement/contact, no random generation.
 elif not ((mode == "story" and level == 5) or (mode == "mission" and mission_phase == 2)):
  spawn_time -= dt
  if spawn_time <= 0:
   spawn_wave()
   spawn_time = 1.7 if mode == "chase" or (mode == "story" and level == 4) else 1.3 if mode in ["easy", "normal", "hard"] else 2.5
   if tuning.get("l4_ease", false) and mode == "story" and level == 4: spawn_time = 2.2
  # C2394: the frost crossing rings each of its last three seconds (C2288) and
  # its own comment calls it "timed like a Story chapter" - but a Story
  # chapter's last seconds only warmed the bar (C2289) and stayed silent, so
  # the one cue that says the chapter is about to end was missing from the four
  # chapters that work exactly the same way. Ring the same rising bell here.
  if mode == "story" and level in [1, 2, 3, 4]:
   var chapter_left := story_piece_seconds_left()
   if chapter_left <= 3 and chapter_left < frost_tick_second:
    frost_tick_second = chapter_left
    sound("bell", [1.5, 1.35, 1.2][clampi(3 - chapter_left, 0, 2)], -19.0)
  if mode == "mission":
   mission_time += dt
   # C2288: the frost crossing runs on an 18s clock with no sound as it drains;
   # its last three seconds get the same rising bell the Starlight round rings
   # (C2287), so the phase change is heard before it lands.
   if mission_phase == 1:
    var crossing_left := mission_wake_seconds()
    if crossing_left <= 3 and crossing_left < frost_tick_second:
     frost_tick_second = crossing_left
     sound("bell", [1.5, 1.35, 1.2][clampi(3 - crossing_left, 0, 2)], -19.0)
   # The frost crossing is timed like a Story chapter; name its midpoint once.
   if mission_phase == 1 and not path_half_announced and mission_time >= FROST_CROSSING_SECONDS / 2.0:
    path_half_announced = true
    pickup_feedback = "HALFWAY TO THE GUARDIAN"
    pickup_feedback_time = 1.8
   if mission_phase == 0 and mission_cores >= 6:
    mission_phase = 1
    mission_time = 0
    frost_tick_second = 99
    # The countdown takes over as soon as the gather objective is done.
    # The frost route brings overhead arches and low blocks: say what to do, briefly.
    banner_time = 4.0
    message.text = mission_frost_controls()
    apply_world(1)
    apply_music()
    # W26 cycle 32: announce the phase shift - the world palette changes silently otherwise.
    if feel_allowed():
     spawn_score_pop(player.position + Vector3(0, 2.2, 0), "THE SKY SHIFTS", Color("ffe9a8"), true)
     flash_phase(Color(0.55, 0.75, 1.0))
    # Name the completed goal and the open route even without the effects.
    pickup_feedback = "SIX MOCHI FOUND · CROSSING OPEN"
    pickup_feedback_time = 1.8
    sound("star", 1.18) # A light cue before the frost route.
   elif mission_phase == 1 and mission_time >= FROST_CROSSING_SECONDS:
    mission_phase = 2
    apply_world(5)
    apply_music()
    boss = create_guardian()
    apply_options()
    if feel_allowed():
     spawn_score_pop(player.position + Vector3(0, 2.2, 0), "THE GUARDIAN WAKES", Color("ffb27a"), true)
     flash_phase(Color(1.0, 0.65, 0.35))
    # W26 cycle 172: same gap at the guardian wake - text parity with the pop.
    pickup_feedback = "THE GUARDIAN WAKES"
    pickup_feedback_time = 1.8
    # Teach the fight the way the Palace does: where to stand and when to fire.
    message.text = mission_guardian_intro()
    banner_time = 5.0
    # Mark the start of the fight while the Palace music fades in.
    sound("bell", 0.8)
  # Story chapters 2 to 5 end on a timer; say so at the halfway point.
  if mode == "story" and level in [1, 2, 3, 4] and not path_half_announced and elapsed >= STORY_DURATIONS[level] / 2.0:
   path_half_announced = true
   pickup_feedback = "HALFWAY TO THE %s" % PIECES[level].to_upper()
   pickup_feedback_time = 1.8
  if mode == "story" and ((level == 0 and dew >= MEADOW_DEW_GOAL) or (level > 0 and elapsed >= STORY_DURATIONS[level])):
   pending_advance = true
   var choice = ["TAKE MOON DEW VIAL", "LIFT SILVER LANTERN", "HELP THE FIREFLY", "SPEAK KINDLY TO THE TURTLE", "OFFER A MOCHI"][level]
   var words = ["The vial is full. Moon Dew lights the launch pad. Bell's ringing louder. That way, toward the Moon.", "Chang'e's lantern lies in the dunes. Her footprints. I'm on the right path.", "A firefly is caught in crystal vines. Free it before asking Wu Gang for the blossom.", "Center lane is clear. Pearl saves at the exit.", "The shadow corners Mochi. You don't have to be dark alone. Have a mochi."][level]
   # C2047: the clear card named the chapter just finished and nothing after
   # it, so a player closing the card had no idea what came next - the pause
   # card already says "Next: <chapter>".
   # C2206: the clear card named the chapter and what came next, but never the
   # score the player just earned - it left with the HUD. Name it on the card.
   if int(score) > 0:
    words = "%s\n%s this chapter" % [words, score_pts_text()]
   # C2275: the card named the chapter, the score and what comes next, but never
   # that the player got through without a single hazard reaching them.
   if run_hits == 0:
    words += "\nNo hits taken."
   if level + 1 < LEVEL_NAMES.size():
    words += "\nNext: %s · %s" % [LEVEL_NAMES[level + 1], chapter_goal_text(level + 1, true)]
   if music_player.playing: saved_music_position = music_player.get_playback_position()
   # C2336: a score callout still in flight printed over the clear card's own
   # words. A Story clear lands on the pickup that filled the vial, so the "+50"
   # sat on "Next: Silver Dunes" at the moment the result is read. The card
   # carries the score, so retire the callouts here. The retry card keeps its
   # "-1 HEART" callout on purpose: that one explains the death.
   for pop in score_pops:
    if is_instance_valid(pop.node):
     pop.node.hide()
     pop.node.queue_free()
   score_pops.clear()
   # C1837: the clear card's title was just the place name - say the level is
   # cleared, the way Daily, Mission and the endless modes title their beats.
   show_beat("%s CLEARED" % LEVEL_NAMES[level].to_upper(), words, choice)
   show_story_encounter(level)
   # A soft bell marks discovering the silver lantern, after the beat stops run audio.
   if level == 1: sound("bell", 1.52, -18.0)
   else: sound("star", 0.75)
 else:
  if finale:
   update_star_storm(dt)
  else:
   boss_clock += dt
   var opened = fmod(boss_clock, GUARDIAN_SHIELD_CYCLE) >= GUARDIAN_SHIELD_OPEN_AT
   if opened and not last_open:
    boss_hits = 0
    sound("shield_open", 1.24 if boss_hp == 1 else 1.0) # One hit left to open the finale.
   elif not opened and last_open:
    sound("powerdown", 1.35, -19.0) # Leave room for the aimed-bolt warning.
   last_open = opened
   if not opened:
    boss_lane = int(boss_clock / GUARDIAN_SHIELD_OPEN_AT) % 3
   boss.position.x = lerpf(boss.position.x, LANES[boss_lane], minf(1, dt * 4))
   update_guardian_art(opened)
   spawn_time -= dt
   # Mission ring windows replace the ordinary wave, matching the Story rule.
   if spawn_time <= 0 and not opened and not (mode=="mission" and mission_phase==2 and eclipse_rings.is_ring_window(int(boss_clock / GUARDIAN_SHIELD_CYCLE))): spawn_wave(); spawn_time = 2.3
   if mode=="story" and level==5:
    # Ring windows replace the aimed bolt instead of stacking both attacks.
    if eclipse_rings.is_ring_window(int(boss_clock / GUARDIAN_SHIELD_CYCLE)):
     guardian_aim_event="none"
     guardian_aim.reset()
    else:
     var bolt_was_released: bool = guardian_aim_event == "released"
     update_guardian_aim(dt)
     bolt_launched_now = not bolt_was_released and guardian_aim_event == "released"
   if (mode=="story" and level==5) or (mode=="mission" and mission_phase==2):
    var ring_was_incoming: bool = eclipse_ring_event == "incoming"
    update_eclipse_rings(dt)
    ring_launched_now = not ring_was_incoming and eclipse_ring_event == "incoming"
 var jump_bonus_before_contacts: int = jump_bonus
 var hearts_before_contacts: int = hearts
 var guard_before_contacts: float = guard
 var dodge_pitch := 0.0
 var clear_pitch := 0.0
 var slide_cleared := false
 var treat_note: AudioStreamPlayer = null
 var chain_pickup_cue := false
 var treat_goal_note: AudioStreamPlayer = null
 var magnet_note: AudioStreamPlayer = null
 var shield_pickup_gain := 0.0
 var shadow_relief_due := false
 for item in entities.duplicate():
  if not running: break
  var kind: String = item.get_meta("kind")
  if kind == "orb" and not reduced_motion(): item.rotation.y += dt * 2
  # W26 cycle 20: magnet glint - orbs pulse gently while the magnet is up so
  # the attraction window is readable from the track, not just the aura ring.
  if kind == "orb" and not reduced_motion():
   item.scale = Vector3.ONE * (1.0 + 0.18 * sin(elapsed * 9.0)) if magnet_time > 0 else Vector3.ONE
  if tuning.get("dew_prompt", false) and kind == "orb" and not dew_prompt_shown and mode == "story" and level == 0 and item.position.z > 0.5:
   dew_prompt_shown = true
   pickup_feedback = "DEW GLOWS OFF THE PATH - STEER TO GATHER"
   pickup_feedback_time = 3.0
  var item_start: Vector3 = item.position
  if item.has_meta("sway"):
   item.position.x = LANES[int(item.get_meta("lane"))] + sin(elapsed * 2 + float(item.get_instance_id() % 9)) * 0.8
  item.position.z += (12.5 if kind == "star" else -65 if kind == "shot" else speed) * dt
  # W26 cycle 64: mint trail behind the guardian shot - the bolt reads as a
  # streak, not a darting cube (feel-gated, lazy meta-child like c55).
  if kind == "shot" and feel_allowed():
   var strail = item.get_meta("trail") if item.has_meta("trail") else null
   if strail == null:
    strail = MeshInstance3D.new()
    var sbox = BoxMesh.new()
    sbox.size = Vector3(0.06, 0.06, 1.4)
    strail.mesh = sbox
    var smat = StandardMaterial3D.new()
    smat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    smat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    smat.albedo_color = Color("aaffdd", 0.35)
    strail.material_override = smat
    strail.position = Vector3(0, 0, 1.0)
    item.add_child(strail)
    item.set_meta("trail", strail)
  # W26 cycle 47: magnet drift - while the magnet is up, approaching orbs
  # visibly slide toward Mochi instead of popping into her from a lane away.
  # Drift is limited to the existing magnet pickup x-range, so the set of
  # collectable orbs (and pickup timing) is unchanged: pure visual pull.
  if kind == "orb" and magnet_time > 0 and feel_allowed() and item.position.z < 0:
   if absf(item.position.x - player.position.x) <= 3.4:
    item.position.x = lerpf(item.position.x, player.position.x, minf(1.0, dt * 3.0))
  if kind == "star":
   item.position.y -= 4.0 * dt
   # Keep ground position readable in reduced motion without the pulse.
   var mk = item.get_meta("marker") if item.has_meta("marker") else null
   if mk == null:
    mk = MeshInstance3D.new()
    var cyl = CylinderMesh.new()
    cyl.top_radius = 0.55
    cyl.bottom_radius = 0.55
    cyl.height = 0.02
    mk.mesh = cyl
    var mmat = StandardMaterial3D.new()
    mmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    mmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    mmat.albedo_color = Color("ffce6a", 0.5)
    mk.material_override = mmat
    item.add_child(mk)
    item.set_meta("marker", mk)
   # C2248: light mode hid the landing ring outright, so a light-mode player had
   # no read at all on where a star comes down. It draws in both themes now: the
   # dark theme keeps its gold, the light theme uses a dark ochre that holds up
   # against the pale track.
   mk.visible = true
   mk.position = Vector3(0, 0.06 - item.position.y, 0)
   # C2245: the ring under a falling star is the only read on whether that
   # star is in your lane, and every ring looked the same. The one you can
   # still catch brightens and warms; the others stay as they were. Display
   # only - the catch window itself is untouched.
   var mine: bool = absf(item.position.x - player.position.x) < 1.3
   var ring_a: float = 0.35 + 0.2 * sin(elapsed * 4.0) if feel_allowed() else 0.5
   var ring_plain := Color("8a6a2a") if options.light else Color("ffce6a")
   var ring_mine := Color("4a3208") if options.light else Color("ffeeb0")
   # C2274: the catchable ring was already at full brightness, so the only way
   # to widen the read at the moment it matters is to let the other lanes recede:
   # as a star closes, the rings you cannot catch fade, so the one that is yours
   # stands out against them instead of against the track alone. Display only.
   var near: float = clampf(1.0 - absf(item.position.z) / 11.0, 0.0, 1.0)
   mk.material_override.albedo_color = Color(ring_mine, minf(0.95, ring_a + 0.42)) if mine else Color(ring_plain, ring_a * (1.0 - 0.45 * near))
   # C2246: brightness alone is a colour cue. The ring you can catch is also a
   # third wider, so the read survives the colourblind palette and a dim phone.
   mk.scale = Vector3(1.3, 1.0, 1.3) if mine else Vector3.ONE
   if feel_allowed():
    # W26 cycle 55: a short light streak above the falling star sells the
    # drop instead of a cube hovering down the sky.
    var tr = item.get_meta("trail") if item.has_meta("trail") else null
    if tr == null:
     tr = MeshInstance3D.new()
     var tbox = BoxMesh.new()
     tbox.size = Vector3(0.1, 1.6, 0.1)
     tr.mesh = tbox
     var tmat = StandardMaterial3D.new()
     tmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
     tmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
     tmat.albedo_color = Color("ffb347", 0.3)
     tr.material_override = tmat
     tr.position = Vector3(0, 1.1, 0)
     item.add_child(tr)
     item.set_meta("trail", tr)
     # C2260: the ground ring alone is a small mark at phone size - measured at
     # 320x568 the whole lane cue changes about 200 pixels around the ring. The
     # star you can catch also gets a wider, brighter streak, so the lane read is
     # there at a glance and not only in a still crop. Display only.
     if mine:
      tr.material_override.albedo_color = Color("ffd98a", 0.55)
      tr.scale = Vector3(2.4, 1.15, 2.4)
  if kind == "bridge" and not item.get_meta("collapsed", false):
   # The star bridge cracks as it nears, then drops away just ahead of
   # the runner, leaving a full-width gap that only a timed jump clears.
   # Thresholds scale with speed so the warning (1.1s) and post-drop
   # reaction window (0.45s) stay constant at any chase speed.
   if item.position.z >= -(1.1 + 0.45*speed):
    item.set_meta("collapsed", true)
    # The whole bridge falling has a deeper sound than movement whooshes.
    sound("whoosh", 0.57)
    comet_bridge.collapse(item)
   elif item.position.z >= -(1.1 + 1.1*speed) and not item.get_meta("warned", false):
    item.set_meta("warned", true)
    sound("shield_absorb", 1.25) # A short crack before the drop.
    comet_bridge.warn(item)
  if kind == "shot":
   if item.position.z <= -18:
    if (not finale) and ((mode == "story" and level == 5) or (mode == "mission" and mission_phase == 2)) and last_open and boss_hits < 2 and absf(item.position.x - boss.position.x) < GUARDIAN_SHOT_ALIGNMENT:
     boss_hp -= 1
     boss_hits += 1
     # W26 cycle 100: a mid-fight beat once the guardian starts to waver.
     var wavering = boss_hp > 0 and not guardian_waver_announced and boss_hp <= guardian_max_hp() / 2.0
     if wavering: guardian_waver_announced = true
     guardian_feedback = "HIT! Guardian %d / %d - WAVERING!" % [boss_hp,guardian_max_hp()] if wavering else "HIT! Guardian %d / %d" % [boss_hp,guardian_max_hp()]
     guardian_feedback_time = 0.9
     # The last hit hands off to the finale cue rather than talking over it.
     if boss_hp > 0: sound("guardian_hit", 0.74 if wavering else 1.0)
     # W26 cycle 39: the impact burst belongs on the guardian, not the bunny.
     spawn_burst(boss.position + Vector3(0, 1.2, 0), Color("ffaa00"), 12, 3.2, 3.4)
     if feel_allowed(): boss_flash_t = 0.18; boss.material_override = material(Color("ffd9a0"),true)
     if feel_allowed(): shake = 0.35
     hit_stop(0.06)
     if boss_hp <= 0:
      entities.erase(item); item.queue_free()
      begin_finale()
      return
    elif not finale:
     if is_instance_valid(boss) and (not last_open or boss_hits >= 2) and absf(item.position.x - boss.position.x) < GUARDIAN_SHOT_ALIGNMENT:
      # A spent green window thuds lower than hitting the closed shield.
      sound("shield_absorb", 1.41 if last_open else 1.65, -17.0 if bolt_launched_now or ring_launched_now or eclipse_ring_event == "telegraph" or guardian_aim_event == "warning" else -8.0)
      if feel_allowed(): boss_ring_pop_t = 0.18
     elif last_open and boss_hits < 2 and is_instance_valid(boss):
      sound("whoosh", 0.58, -23.0) # A quiet fly-by when the shot misses the open shield.
     # Do not compete with live attack warnings with feedback from a late shot.
     if eclipse_ring_event != "telegraph" and guardian_aim_event != "warning":
      if not last_open:
       guardian_feedback = "Shield closed - wait"
      elif boss_hits >= 2:
       guardian_feedback = "Two hits landed - wait for next opening"
      else:
       if guardian_bolt_blocks_lineup(approaching_guardian_bolt_lane()):
        guardian_feedback = "Missed - wait for bolt"
       else:
        guardian_feedback = "Missed - lined up now" if lane == boss_lane else "Missed - line up %s" % ["left", "center", "right"][boss_lane]
      guardian_feedback_time = 0.9
    entities.erase(item); item.queue_free()
   continue
  var swept: Dictionary = {}
  var radius: float = 2.2 if magnet_time > 0 and kind == "orb" else 1.1
  if preload("res://scripts/skipped_contact.gd").skipped(item_start.z,item.position.z,radius):
   swept=preload("res://scripts/skipped_contact.gd").evaluate(kind,item_start.z,item.position.z,item_start.x-frame_start_x,item.position.x-player.position.x,frame_start_height,height,frame_start_slide,dt,magnet_time>0)
   if swept.jump:item.set_meta("jump_clear",true)
   if swept.near:item.set_meta("near_seen",true)
  if kind == "tall" and mode in ["easy","normal","hard","chase"]:
   var dx = absf(item.position.x - player.position.x)
   if absf(item.position.z) < 2.2 and dx >= 1.0 and dx < 1.8: item.set_meta("near_seen",true)
   if item.position.z >= 1.1 and not item.get_meta("near_paid",false):
    item.set_meta("near_paid",true)
    if item.get_meta("near_seen",false) and dx >= 1.0 and height < 0.65 and guard <= 0:
     score += 15
     risk_bonus += 15
     # W26 cycle 97: consecutive close calls escalate the callout (text
     # only - the +15 stays the same). 4s without one, or a hit, resets it.
     near_miss_streak = near_miss_streak + 1 if elapsed - near_miss_last < 4.0 else 1
     near_miss_last = elapsed
     best_near_miss_streak = maxi(best_near_miss_streak, near_miss_streak)
     near_miss_total += 1
     # C2195: passing the saved record is the one moment worth its own callout -
     # until now a streak had no reward beat beyond the multiplier itself.
     var beat_streak_record := false
     if near_miss_streak >= 3 and near_miss_streak > best_near_miss_record and not streak_record_announced:
      streak_record_announced = true
      beat_streak_record = true
     # W26 cycle 202: the +15 near-miss was the only reward beat with no
     # chime - every pickup, shield and save chimes. Sound the dodge too.
     # A deeper starting note separates a close dodge from a collected treat.
     dodge_pitch = 0.76 + 0.12 * mini(near_miss_streak - 1, 3)
     pickup_feedback = "+15 NEAR MISS" if near_miss_streak < 2 else "+15 NEAR MISS x%d" % near_miss_streak
     # C1821: the streak only lived in the status strip, away from the lane
     # the eye is on - carry the multiplier on the score pop too.
     var dodge_text := "+15" if near_miss_streak < 2 else "+15 x%d" % near_miss_streak
     if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 1.8, 0), dodge_text, Color("9fd8ff"), true); spawn_whoosh(signf(item.position.x - player.position.x))
     # C1828: a multiplier is more to read than a bare callout, so the streak
     # notice stays up longer than the first dodge's.
     pickup_feedback_time = 1.2 if near_miss_streak >= 2 else 0.9
     if beat_streak_record:
      pickup_feedback += " · BEST YET"
      pickup_feedback_time = 1.7
  if kind == "low" and absf(item.position.z) < 1.1 and height > 0.65 and absf(item.position.x - player.position.x) < 1.0:
   item.set_meta("jump_clear",true)
  if not playable_sea_exit() and item.position.z > 1.1 and kind == "low" and item.get_meta("jump_clear",false) and height > 0.65 and absf(item.position.x - player.position.x) < 1.0 and not jump_scored.has(item.get_instance_id()):
   jump_scored[item.get_instance_id()] = true
   jump_bonus += 20
   score += 20
   pickup_feedback = "+20 BOLT CLEAR" if item.get_meta("guardian_aim", false) else "+20 JUMP CLEAR"
   # The brighter chime distinguishes clearing a block from collecting a treat.
   clear_pitch = maxf(clear_pitch, 1.08 if item.get_meta("guardian_aim",false) else 1.24)
   if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 1.8, 0), "+20", Color("a8ffc9"))
   # W26 cycle 81: a small mint burst matches the juice of every other clear cue.
   spawn_burst(player.position + Vector3(0, 0.9, 0), Color("a8ffc9"), 6, 1.7, 2.0)
   pickup_feedback_time = 0.9
  # W26 cycle 34: call out a clean slide under a beam (feedback only, no score).
  if kind == "beam" and absf(item.position.z) < 1.1 and slide_time > 0 and height < 0.1 and absf(item.position.x - player.position.x) < 1.0:
   item.set_meta("limbo_clear",true)
  if kind == "beam" and item.position.z > 1.1 and item.get_meta("limbo_clear",false) and not jump_scored.has(item.get_instance_id()):
   jump_scored[item.get_instance_id()] = true
   if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 1.8, 0), "LIMBO!", Color("9eccec"))
   # Keep the slide-clear cue lower than the jump-clear and pickup chimes.
   clear_pitch = maxf(clear_pitch, 0.86)
   slide_cleared = true
   # W26 cycle 81: a small blue burst matches the juice of every other clear cue.
   spawn_burst(player.position + Vector3(0, 0.6, 0), Color("9eccec"), 6, 1.7, 1.6)
  if kind == "ring" and not item.get_meta("ring_judged",false) and item.position.z >= -1.1:
   item.set_meta("ring_judged",true)
   if eclipse_ring_event=="incoming":eclipse_ring_event="none"
   if height < 0.65:
    last_hit_kind = "ring"
    hurt()
    entities.erase(item);item.queue_free();continue
   jump_bonus += 20
   score += 20
   pickup_feedback = "+20 RING CLEAR"
   # A bright cue confirms the ring jump without sounding like a pickup.
   clear_pitch = 1.42
   if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 1.8, 0), "+20", Color("d5a8ff"))
   # W26 cycle 82: ring clears get the same burst juice as jump/limbo clears (c81).
   spawn_burst(player.position + Vector3(0, 1.2, 0), Color("d5a8ff"), 6, 1.7, 2.0)
   pickup_feedback_time = 0.9
  if kind == "star" and not item.get_meta("miss_cue", false) and item.position.z >= -2.6 and absf(item.position.x - player.position.x) > 1.3:
   item.set_meta("miss_cue", true)
   if feel_allowed(): spawn_dust(Vector3(item.position.x, 0.12, item.position.z))
  if kind == "star" and absf(item.position.z) < 1.4 and absf(item.position.x - player.position.x) < 1.3 and item.position.y < 2.0:
   score += 10
   finale_stars += 1
   var batch := stars_this_frame + 1
   if batch == 1: pickup_feedback = "+10 STARLIGHT"
   elif batch == 2: pickup_feedback = "DOUBLE CATCH! +20"
   elif batch == 3: pickup_feedback = "TRIPLE CATCH! +30"
   else: pickup_feedback = "%d STARS AT ONCE! +%d" % [batch, batch * 10]
   if feel_allowed(): spawn_score_pop(item.position + Vector3(0, 0.5, 0), "+10", Color("ffb347"))
   pickup_feedback_time = 0.9
   # The finale pickups play a repeating four-note climb.
   if stars_this_frame == 0: duck_lane_shuffle()
   # Keep simultaneous catches musical without stacking full-volume notes.
   sound("star", [1.0, 1.122, 1.26, 1.498][(finale_stars - 1) % 4], -17.0 if stars_this_frame > 0 else -14.0 if jump_takeoff_now else -8.0)
   stars_this_frame += 1
   spawn_burst(player.position + Vector3(0, 1.0, 0), Color("ffb347"), 9, 2.2, 2.6)
   entities.erase(item); item.queue_free(); continue
  if item.position.z > 10 or (kind == "star" and item.position.y < 0.15):
   # C2241: a star that reached the ground just vanished, the same silent pop as
   # a despawn. A short dust puff where it lands reads it as a star that came
   # down, not one that failed - the cue already says safe to miss. Reduced
   # motion keeps the plain fade.
   entities.erase(item); jump_scored.erase(item.get_instance_id()); item.queue_free(); continue
  if kind == "bridge":
   # Full-width collapsed bridge: any lane, grounded runner is caught.
   if item.get_meta("collapsed", false) and absf(item.position.z) < 1.1 and height < 0.65:
    last_hit_kind = "bridge"
    hurt(); entities.erase(item); item.queue_free()
  elif swept.get("contact",false) or (absf(item.position.z) < (2.2 if magnet_time > 0 and kind == "orb" else 1.1) and absf(item.position.x - player.position.x) < (3.4 if magnet_time > 0 and kind == "orb" else 1.0)):
   if kind == "orb" and (swept.get("contact",false) or height < 1.8):
    dew += 1
    collected += 1
    score += 50
    # A magnet shower can collect multiple treats on the same frame.
    if treats_this_frame == 0:
     var chains_enabled: bool = mode in ["easy", "normal", "hard", "chase"]
     var repeat_chain: bool = chains_enabled and chain == 2 and magnet_time > 0.0
     var one_more: bool = chains_enabled and chain == 1
     chain_pickup_cue = one_more or repeat_chain
     # Let the new magnet chime replace the plain pickup sound when possible.
     var activates_magnet: bool = chains_enabled and chain == 2 and magnet_time <= 0.0
     if not activates_magnet:
      var last_mission_mochi: bool = mode == "mission" and mission_phase == 0 and mission_cores == 5
      var vial_filled: bool = mode == "story" and level == 0 and dew == 6
      sound("coin", 1.34 if last_mission_mochi else 1.31 if vial_filled else 1.28 if repeat_chain else 1.16 if height > 1.0 else 1.12 if one_more else 1.0)
      if options.sound: treat_note = audio_players.back()
      if chain_pickup_cue: duck_lane_shuffle()
    spawn_burst(player.position + Vector3(0, 0.9, 0), Color("9fd8ff"), 7, 1.8, 2.2)
    if feel_allowed(): spawn_score_pop(item.position + Vector3(0, 0.7, 0), "+50", Color("ffe9a8"))
    spawn_collect_spark(item.position)
    treats_this_frame += 1
    # W26 cycle 101: a magnet-pulled burst of treats reads as separate +50
    # pops; name the shower when three land in the same frame.
    if treats_this_frame == 3:
     if is_instance_valid(treat_note):
      treat_note.pitch_scale = 1.4
      duck_lane_shuffle()
     pickup_feedback = "TREAT SHOWER!"
     pickup_feedback_time = 1.2
    if height > 1.0 and feel_allowed():
     # W26 cycle 33: call out treats caught mid-jump.
     spawn_score_pop(item.position + Vector3(0, 2.0, 0), "SKY TREAT!", Color("b8ffff"))
    if mode == "mission" and mission_phase == 0: mission_cores += 1
    # W26 cycle 824: the frost crossing calls its midpoint (c819) - name the
    # third of six mochi the same way, after the frost-moon destination.
    if mode == "mission" and mission_phase == 0 and mission_cores == 3 and treats_this_frame < 3:
     pickup_feedback = "3 MORE MOCHI TO OPEN THE CROSSING"
     pickup_feedback_time = 1.8
    elif mode == "mission" and mission_phase == 0 and mission_cores == 4 and pickup_feedback == "3 MORE MOCHI TO OPEN THE CROSSING" and pickup_feedback_time > 0.0:
     # Keep a visible halfway reminder accurate without extending its timer.
     pickup_feedback = "4 OF 6 MOCHI FOUND"
    if mode == "mission" and mission_phase == 0 and mission_cores == 5 and treats_this_frame < 3:
     pickup_feedback = "ONE MORE MOCHI!"
     pickup_feedback_time = 1.6
    # W26 cycle 823: the timed chapters, Daily and the frost crossing all
    # call out their halfway point - name the third of six dew drops too.
    if mode == "story" and level == 0 and dew == 3 and treats_this_frame < 3:
     pickup_feedback = "HALFWAY TO THE MOON DEW VIAL"
     pickup_feedback_time = 1.8
    elif mode == "story" and level == 0 and dew == 4 and pickup_feedback == "HALFWAY TO THE MOON DEW VIAL" and pickup_feedback_time > 0.0:
     # Keep a visible halfway cue accurate without restarting its clock.
     pickup_feedback = "MOON DEW VIAL: 4 / 6 FULL"
    if mode == "story" and level == 0 and dew == 5 and treats_this_frame < 3:
     pickup_feedback = "ONE MORE DEW!"
     pickup_feedback_time = 1.6
    # W26 cycle 71: name the treat leg of the gold goal when it lands.
    if not treat_goal_announced and collected >= 10 and mode in ["easy", "normal", "hard", "chase"]:
     treat_goal_announced = true
     # If this pickup finishes both halves, let the full goal chime on the next frame.
     if distance < 250.0 and not best_just_announced and not big_distance_mark and not crossed_best_tape:
      sound("star", 0.84)
      if options.sound: treat_goal_note = audio_players.back()
      duck_lane_shuffle()
      if is_instance_valid(treat_note): treat_note.volume_db = -18.0
     if feel_allowed():
      spawn_score_pop(player.position + Vector3(0, 2.4, 0), "TREAT GOAL!", Color("ffd76a"))
      spawn_burst(player.position + Vector3(0, 1.0, 0), Color("ffd76a"), 9, 2.4, 2.8)
     # W26 cycle 171: the distance leg names what's left ("250M DONE - N
     # TREATS TO GO") but the treat leg landing first was silent about the
     # meters remaining - mirror it.
     if distance < 250 and not run_goal:
      pickup_feedback = "10 TREATS DONE - %dM TO GO" % [250 - int(distance)]
      pickup_feedback_time = 2.0
    if mode in ["easy", "normal", "hard", "chase"]:
     chain += 1
     chain_time = 4
     # A rebuilt chain supersedes the old loss notice; otherwise let the
     # one-treat-left window take over routine speed text without a power-up.
     if chain == 2 and (pickup_feedback == "SO CLOSE! CHAIN LOST" or (not shield and magnet_time <= 0.0 and pickup_feedback in ["FASTER!", "TOP SPEED!"])):
      pickup_feedback = ""
      pickup_feedback_time = 0.0
     if chain == 2 and feel_allowed():
      # W26 cycle 29: telegraph the chain payoff - one pickup left.
      spawn_score_pop(player.position + Vector3(0, 1.8, 0), "1 MORE!", Color("ffe9a8"))
     if chain >= 3:
      chain = 0
      score += 25
      chain_bonus += 25
      chain_reward_time = 1.2
      # The "1 MORE!" callout is obsolete the instant the payoff fires - clear
      # it so it never fights "+25 CHAIN" for the same anchor at fast pickups.
      for pop in score_pops.duplicate():
       if is_instance_valid(pop.node) and pop.node.text == "1 MORE!":
        pop.node.queue_free(); score_pops.erase(pop)
      if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 1.8, 0), "+25 CHAIN", Color("ffe9a8"))
      # W26 cycle 46: gold burst punctuates the chain payoff.
      spawn_burst(player.position + Vector3(0, 1.0, 0), Color("ffd76a"), 10, 2.6, 3.0)
      if magnet_time <= 0:
       magnet_time = 3
       magnets_taken += 1
       # A new magnet makes any still-visible fade notice obsolete.
       if pickup_feedback == "MAGNET FADED" or (not shield and pickup_feedback in ["FASTER!", "TOP SPEED!"]):
        pickup_feedback = ""
        pickup_feedback_time = 0.0
       # Distinguish starting the magnet from an ordinary treat pickup.
       duck_lane_shuffle()
       sound("piece")
       if options.sound: magnet_note = audio_players.back()
       if is_instance_valid(treat_goal_note) and is_instance_valid(magnet_note): magnet_note.volume_db = -18.0
       # W26 cycle 24: name the reward - the cyan aura ring appears with no
       # explanation otherwise.
       if feel_allowed(): spawn_score_pop(player.position + Vector3(0, 2.0, 0), "MAGNET!", Color("9fe8ff"))
    if mode == "chase" or (mode == "story" and level == 4):
     var gap_before = shadow_gap
     shadow_gap = minf(28, shadow_gap + 1.4)
     # W26 cycle 96: a treat that pushes the shadow back out of the TOO
     # CLOSE! window earns a relief beat - the escape was only inferable
     # from the HUD number before.
     if gap_before < 6.0 and shadow_gap >= 6.0:
      shadow_reliefs += 1
      pickup_feedback = "BREATHING ROOM"
      pickup_feedback_time = 1.4
      shadow_relief_due = true
      if feel_allowed(): spawn_burst(player.position + Vector3(0, 1.0, 0), Color("8affd8"), 7, 1.8, 2.2)
     elif gap_before < 6.0:
      # C2291: a treat taken while still inside TOO CLOSE pushed the Shadow
      # back 1.4m and said nothing - only the HUD number moved, by an amount
      # too small to catch mid-dodge. Name the push and what clears the band,
      # using the same 1.4m-per-treat maths the pause card already states.
      var more := maxi(1, ceili((6.0 - shadow_gap) / 1.4))
      pickup_feedback = "SHADOW PUSHED · %d %s CLEARS IT" % [more, "TREAT" if more == 1 else "TREATS"]
      pickup_feedback_time = 1.4
    entities.erase(item); item.queue_free()
   elif kind == "shield" and (swept.get("contact",false) or height < 1.8):
    # W26 cycle 102: picking a second shield with one already held popped
    # "SHIELD UP" as if it changed something - name the no-op honestly.
    var already_shielded = shield
    shield = true
    if not already_shielded: shields_taken += 1
    # A spare shield keeps the shield tone, but it should not sound like new protection.
    if shield_pickup_gain == 0.0 or not already_shielded:
     shield_pickup_gain = -20.0 if already_shielded else -8.0
    spawn_burst(player.position + Vector3(0, 0.9, 0), Color("9fffc8"), 7, 1.8, 2.2)
    if feel_allowed(): spawn_score_pop(item.position + Vector3(0, 0.7, 0), "SHIELD HELD" if already_shielded else "SHIELD UP", Color("b8ffd0"))
    # W26 cycle 834: the pop is feel-gated, so reduced-motion and light-mode
    # players got no word that a shield was picked up (or held as a spare).
    # Same text parity c604/c833 gave the distance marks.
    pickup_feedback = "SHIELD HELD" if already_shielded else "SHIELD UP"
    pickup_feedback_time = 1.2
    entities.erase(item); item.queue_free()
   elif kind not in ["orb","ring","star"]:
    var collision = not (slide_time > 0 and height < 0.1) if kind == "beam" else height < (0.65 if kind == "low" else 2.3)
    if swept.get("contact",false) or collision:
     last_hit_kind = "bolt" if item.get_meta("guardian_aim", false) else kind
     hurt(signf(item.position.x - player.position.x))
     entities.erase(item); item.queue_free()
 # The treat-goal message counts down to 250m without restarting its timer.
 if running and pickup_feedback_time > 0.0 and pickup_feedback.begins_with("10 TREATS DONE - "):
  if distance < 250.0:
   pickup_feedback = "10 TREATS DONE - %dM TO GO" % [250 - int(distance)]
  else:
   pickup_feedback = ""
   pickup_feedback_time = 0.0
 # Keep the visible distance-goal count accurate after this frame's pickups.
 if running and treats_this_frame > 0 and pickup_feedback_time > 0.0 and pickup_feedback.begins_with("250M DONE - "):
  if collected < 10:
   pickup_feedback = "250M DONE - %d %s TO GO" % [10 - collected, "TREAT" if 10 - collected == 1 else "TREATS"]
  else:
   pickup_feedback = ""
   pickup_feedback_time = 0.0
 # The full gold chime follows on the next frame if this pickup closes both legs.
 if running and collected >= 10 and is_instance_valid(distance_goal_note):
  distance_goal_note.stop()
  audio_players.erase(distance_goal_note)
  distance_goal_note.queue_free()
  distance_goal_note = null
 # Confirm the relief after all contacts, since a hit can close the gap again.
 if shadow_relief_due and running and shadow_gap >= 6.0:
  duck_lane_shuffle()
  sound("star", 0.8, -15.0)
 # Do not announce protection ending if another hit immediately renews it.
 # A hit can put the shadow into danger range on this frame, too.
 var warn_shadow_now: bool = shadow_mode and running and not shadow_warning_active and shadow_gap > 2.5 and shadow_gap < 6.0
 if shadow_mode: shadow_warning_active = shadow_gap < 6.0
 var equipped_shield: bool = running and shield and shield_pickup_gain == -8.0
 var guard_ended: bool = running and was_guarded and guard <= 0.0
 if guard_ended and not warn_shadow_now and not equipped_shield:
  duck_lane_shuffle()
  sound("powerdown", 1.52, -28.0)
 # Prioritize a hit or shield save over routine movement feedback and close calls.
 var contact_impact: bool = hearts != hearts_before_contacts or guard > guard_before_contacts
 # Play the missed-chain note only after checking for more important feedback.
 var cue_chain_loss: bool = chain_loss_due and not contact_impact and not warn_shadow_now and not guard_ended and not equipped_shield
 # A new shield or impact takes priority over treat and magnet audio.
 var cue_magnet_expiry: bool = magnet_expired and running and magnet_time <= 0.0 and not guard_ended and not contact_impact and not equipped_shield
 var cue_magnet_warning: bool = running and magnet_warning_due and not contact_impact and not equipped_shield and not guard_ended and not cue_chain_loss
 var cue_chain_warning: bool = running and chain_warning_due and chain == 2 and chain_time < 1.0 and not contact_impact and not equipped_shield and not guard_ended
 # If the new shield was spent on this frame, the absorption owns the sound.
 if running and shield and shield_pickup_gain < 0.0:
  if equipped_shield:
   duck_lane_shuffle()
   # A newly equipped shield should show SHIELD READY over older save or speed text.
   if pickup_feedback in ["FASTER!", "TOP SPEED!"] or (not contact_impact and (pickup_feedback == "SHIELD SAVED YOU" or pickup_feedback.ends_with("BLOCKED · SHIELD USED") or pickup_feedback.ends_with("BLOCKED - SHIELD USED"))):
    pickup_feedback = ""
    pickup_feedback_time = 0.0
  var equip_gain: float = minf(shield_pickup_gain, -17.0) if warn_shadow_now else shield_pickup_gain
  if contact_impact or jump_takeoff_now: equip_gain = minf(equip_gain, -17.0)
  if warn_shadow_now and not equipped_shield: equip_gain = minf(equip_gain, -28.0)
  if guard_ended and not warn_shadow_now and not equipped_shield: equip_gain = minf(equip_gain, -34.0)
  if not warn_shadow_now and cue_magnet_warning: equip_gain = minf(equip_gain, -32.0)
  if not warn_shadow_now and cue_magnet_expiry: equip_gain = minf(equip_gain, -28.0)
  if cue_chain_loss: equip_gain = minf(equip_gain, -28.0)
  if not equipped_shield and is_instance_valid(magnet_note): equip_gain = minf(equip_gain, -28.0)
  if not equipped_shield and (is_instance_valid(treat_goal_note) or is_instance_valid(distance_goal_note) or is_instance_valid(big_mark_note) or is_instance_valid(score_best_note) or is_instance_valid(distance_record_note) or is_instance_valid(gold_unlock_note)): equip_gain = minf(equip_gain, -28.0)
  if not equipped_shield and (reached_top_speed_cue or reached_ramp_cue): equip_gain = minf(equip_gain, -28.0)
  if not warn_shadow_now and not cue_magnet_expiry and not cue_magnet_warning and cue_chain_warning: equip_gain = minf(equip_gain, -32.0)
  sound("coin", 0.72, equip_gain)
 # A steady slide confirmation replaces the pop-up when comfort settings hide it.
 if slide_cleared and running and not feel_allowed() and not unlock and not guardian_combat() and not contact_impact and not shield and magnet_time <= 0.0 and chain == 0 and pickup_feedback_time <= 0.0 and not (shadow_mode and shadow_gap < 6.0):
  pickup_feedback = "CLEAN SLIDE"
  pickup_feedback_time = 0.9
 if cue_chain_loss:
  duck_lane_shuffle()
  sound("powerdown", 1.0, -18.0)
 var featured_treat_cue: bool = is_instance_valid(treat_note) and (chain_pickup_cue or height > 1.0 or treats_this_frame >= 3)
 if is_instance_valid(top_speed_note):
  duck_lane_shuffle()
  if contact_impact: top_speed_note.volume_db = -20.0
  elif equipped_shield or cue_magnet_expiry: top_speed_note.volume_db = -17.0
  elif guard_ended: top_speed_note.volume_db = -32.0
  elif cue_chain_loss: top_speed_note.volume_db = -24.0
  elif cue_magnet_warning: top_speed_note.volume_db = -30.0
  elif is_instance_valid(magnet_note): top_speed_note.volume_db = -18.0
  elif jump_takeoff_now: top_speed_note.volume_db = -17.0
  elif featured_treat_cue: top_speed_note.volume_db = -17.0
 # A rare milestone chime outranks the recurring speed-ramp whoosh.
 if is_instance_valid(ramp_note):
  if contact_impact or is_instance_valid(big_mark_note) or is_instance_valid(score_best_note) or is_instance_valid(distance_record_note) or is_instance_valid(gold_unlock_note) or is_instance_valid(distance_goal_note) or is_instance_valid(treat_goal_note): ramp_note.volume_db = minf(ramp_note.volume_db, -20.0)
  elif equipped_shield or cue_magnet_expiry: ramp_note.volume_db = minf(ramp_note.volume_db, -17.0)
  elif cue_chain_loss: ramp_note.volume_db = minf(ramp_note.volume_db, -24.0)
  elif cue_magnet_warning: ramp_note.volume_db = minf(ramp_note.volume_db, -30.0)
  elif guard_ended: ramp_note.volume_db = minf(ramp_note.volume_db, -32.0)
  elif is_instance_valid(magnet_note): ramp_note.volume_db = minf(ramp_note.volume_db, -18.0)
  elif clear_pitch > 0.0 or dodge_pitch > 0.0: ramp_note.volume_db = minf(ramp_note.volume_db, -17.0)
  elif jump_takeoff_now: ramp_note.volume_db = minf(ramp_note.volume_db, -17.0)
  elif is_instance_valid(treat_note): ramp_note.volume_db = minf(ramp_note.volume_db, -17.0)
 if is_instance_valid(gold_unlock_note):
  if contact_impact: gold_unlock_note.volume_db = -20.0
  elif equipped_shield or warn_shadow_now or cue_magnet_expiry: gold_unlock_note.volume_db = -17.0
  elif guard_ended: gold_unlock_note.volume_db = -32.0
  elif cue_chain_loss: gold_unlock_note.volume_db = -24.0
  elif cue_magnet_warning: gold_unlock_note.volume_db = -30.0
  elif is_instance_valid(magnet_note): gold_unlock_note.volume_db = -18.0
  elif reached_top_speed_cue: gold_unlock_note.volume_db = -17.0
  elif is_instance_valid(treat_note): treat_note.volume_db = minf(treat_note.volume_db, -18.0)
 if is_instance_valid(distance_record_note):
  if contact_impact: distance_record_note.volume_db = -20.0
  elif equipped_shield or warn_shadow_now or cue_magnet_expiry: distance_record_note.volume_db = -17.0
  elif guard_ended: distance_record_note.volume_db = -32.0
  elif cue_chain_loss: distance_record_note.volume_db = -24.0
  elif cue_magnet_warning: distance_record_note.volume_db = -30.0
  elif is_instance_valid(magnet_note): distance_record_note.volume_db = -18.0
  elif reached_top_speed_cue: distance_record_note.volume_db = -17.0
  elif is_instance_valid(treat_note): treat_note.volume_db = minf(treat_note.volume_db, -18.0)
 if is_instance_valid(score_best_note):
  if contact_impact: score_best_note.volume_db = -20.0
  elif equipped_shield or warn_shadow_now or cue_magnet_expiry: score_best_note.volume_db = -17.0
  elif guard_ended: score_best_note.volume_db = -32.0
  elif cue_chain_loss: score_best_note.volume_db = -24.0
  elif cue_magnet_warning: score_best_note.volume_db = -30.0
  elif is_instance_valid(magnet_note): score_best_note.volume_db = -18.0
  elif reached_top_speed_cue: score_best_note.volume_db = -17.0
  elif is_instance_valid(treat_note): treat_note.volume_db = minf(treat_note.volume_db, -18.0)
 if is_instance_valid(big_mark_note):
  if contact_impact: big_mark_note.volume_db = -20.0
  elif equipped_shield or warn_shadow_now or cue_magnet_expiry: big_mark_note.volume_db = -17.0
  elif guard_ended: big_mark_note.volume_db = -32.0
  elif cue_chain_loss: big_mark_note.volume_db = -24.0
  elif cue_magnet_warning: big_mark_note.volume_db = -30.0
  elif is_instance_valid(magnet_note): big_mark_note.volume_db = -18.0
  elif reached_top_speed_cue: big_mark_note.volume_db = -17.0
  elif is_instance_valid(treat_note): treat_note.volume_db = minf(treat_note.volume_db, -18.0)
 if is_instance_valid(distance_goal_note):
  if contact_impact: distance_goal_note.volume_db = -20.0
  elif equipped_shield or warn_shadow_now or cue_magnet_expiry: distance_goal_note.volume_db = -17.0
  elif guard_ended: distance_goal_note.volume_db = -32.0
  elif cue_chain_loss: distance_goal_note.volume_db = -24.0
  elif cue_magnet_warning: distance_goal_note.volume_db = -30.0
  elif is_instance_valid(magnet_note): distance_goal_note.volume_db = -18.0
  elif reached_top_speed_cue: distance_goal_note.volume_db = -17.0
  elif is_instance_valid(treat_note): treat_note.volume_db = minf(treat_note.volume_db, -18.0)
 var reward_gain: float = -8.0
 if contact_impact: reward_gain = -20.0
 elif equipped_shield or warn_shadow_now or cue_magnet_expiry: reward_gain = -17.0
 elif guard_ended: reward_gain = -32.0
 elif cue_chain_loss: reward_gain = -24.0
 elif cue_magnet_warning: reward_gain = -30.0
 if reward_gain < -8.0:
  if is_instance_valid(magnet_note): magnet_note.volume_db = minf(magnet_note.volume_db, reward_gain)
  if is_instance_valid(treat_note): treat_note.volume_db = minf(treat_note.volume_db, reward_gain)
  if (contact_impact or warn_shadow_now or equipped_shield or cue_magnet_expiry or cue_chain_loss or cue_magnet_warning or guard_ended) and is_instance_valid(treat_goal_note):
   treat_goal_note.volume_db = reward_gain
 if reached_top_speed_cue and is_instance_valid(treat_goal_note): treat_goal_note.volume_db = minf(treat_goal_note.volume_db, -17.0)
 # Let takeoff read clearly over an ordinary pickup, too.
 if jump_takeoff_now and not featured_treat_cue and is_instance_valid(treat_note): treat_note.volume_db = minf(treat_note.volume_db, -17.0)
 # Keep distinct chain, airborne and shower pickups clear at the speed cap.
 if reached_top_speed_cue and not featured_treat_cue and is_instance_valid(treat_note): treat_note.volume_db = minf(treat_note.volume_db, -18.0)
 # Time-sensitive cues and clearer progress feedback take priority over the shield-ahead bell.
 var cue_shield_ahead: bool = shield_ahead_due and running and not shield and shield_pickup_gain == 0.0 and not cue_magnet_warning and not cue_magnet_expiry and not cue_chain_warning and not cue_chain_loss and not guard_ended and not is_instance_valid(magnet_note) and not is_instance_valid(treat_goal_note) and not is_instance_valid(distance_goal_note) and not is_instance_valid(big_mark_note) and not is_instance_valid(score_best_note) and not is_instance_valid(distance_record_note) and not is_instance_valid(gold_unlock_note) and not reached_top_speed_cue and not reached_ramp_cue and (dodge_pitch <= 0.0 or contact_impact) and clear_pitch <= 0.0 and treats_this_frame < 3 and not (treats_this_frame > 0 and height > 1.0) and not chain_pickup_cue and not jump_takeoff_now
 if cue_shield_ahead:
  duck_lane_shuffle()
  sound("bell", 1.72, -26.0)
 # Separate a clear from pickups and impacts in the same frame.
 if clear_pitch > 0.0:
  var clear_gain: float = -8.0
  if contact_impact: clear_gain = -20.0
  elif cue_magnet_expiry or warn_shadow_now or equipped_shield: clear_gain = -17.0
  elif guard_ended: clear_gain = -32.0
  elif cue_chain_loss: clear_gain = -24.0
  elif cue_magnet_warning or cue_chain_warning: clear_gain = -30.0
  elif treats_this_frame > 0 or is_instance_valid(distance_goal_note) or is_instance_valid(big_mark_note) or is_instance_valid(score_best_note) or is_instance_valid(distance_record_note) or is_instance_valid(gold_unlock_note) or reached_top_speed_cue: clear_gain = -17.0
  duck_lane_shuffle()
  sound("coin", clear_pitch, clear_gain)
 # Simultaneous close calls share the note for the resulting streak.
 if running and not contact_impact and dodge_pitch > 0.0:
  var dodge_gain: float = -8.0
  if equipped_shield or warn_shadow_now or cue_magnet_expiry: dodge_gain = -19.0
  elif guard_ended: dodge_gain = -32.0
  elif cue_chain_loss: dodge_gain = -24.0
  elif cue_magnet_warning or cue_chain_warning: dodge_gain = -30.0
  elif jump_takeoff_now or treats_this_frame > 0 or is_instance_valid(distance_goal_note) or is_instance_valid(big_mark_note) or is_instance_valid(score_best_note) or is_instance_valid(distance_record_note) or is_instance_valid(gold_unlock_note) or reached_top_speed_cue: dodge_gain = -17.0
  duck_lane_shuffle()
  sound("coin", dodge_pitch, dodge_gain)
 # Let a pickup or clear take priority over the slide release.
 if grounded_slide_end and running and not cue_shield_ahead and not is_instance_valid(distance_goal_note) and not is_instance_valid(big_mark_note) and not is_instance_valid(score_best_note) and not is_instance_valid(distance_record_note) and not is_instance_valid(gold_unlock_note) and not reached_top_speed_cue and not contact_impact and clear_pitch == 0.0 and dodge_pitch <= 0.0 and treats_this_frame == 0 and stars_this_frame == 0 and not equipped_shield and not warn_shadow_now and not cue_magnet_expiry and not cue_chain_loss and not guard_ended and not cue_magnet_warning and not cue_chain_warning:
  sound("whoosh", 1.32, -30.0) # A quiet rise back to running, not a jump.
 if landing_speed > 0.0 and running and not cue_shield_ahead and not is_instance_valid(distance_goal_note) and not is_instance_valid(big_mark_note) and not is_instance_valid(score_best_note) and not is_instance_valid(distance_record_note) and not is_instance_valid(gold_unlock_note) and not reached_top_speed_cue and not reached_ramp_cue and dodge_pitch <= 0.0 and not contact_impact and treats_this_frame == 0 and stars_this_frame == 0 and not equipped_shield and not warn_shadow_now and not cue_magnet_expiry and not cue_chain_loss and not guard_ended and not cue_magnet_warning and not cue_chain_warning:
  duck_lane_shuffle()
  play_landing_cue(landing_speed)
 # A pickup or hazard clear already confirms the jump more clearly.
 if reached_jump_crest and running and not cue_shield_ahead and not is_instance_valid(distance_goal_note) and not is_instance_valid(big_mark_note) and not is_instance_valid(score_best_note) and not is_instance_valid(distance_record_note) and not is_instance_valid(gold_unlock_note) and not reached_top_speed_cue and not reached_ramp_cue and not contact_impact and not equipped_shield and treats_this_frame == 0 and stars_this_frame == 0 and jump_bonus == jump_bonus_before_contacts and not warn_shadow_now and not cue_magnet_expiry and not cue_chain_loss and not guard_ended and not cue_magnet_warning and not cue_chain_warning:
  sound("star", 1.75, -30.0)
 # Let the approaching shadow take priority over the expiring magnet.
 if warn_shadow_now:
  # Do not show relief alongside the live shadow danger warning.
  if pickup_feedback == "BREATHING ROOM":
   pickup_feedback = ""
   pickup_feedback_time = 0.0
  duck_lane_shuffle()
  sound("powerdown", 0.68, -17.0 if contact_impact else -8.0)
 elif cue_magnet_expiry:
  duck_lane_shuffle()
  sound("powerdown", 0.8)
 elif cue_magnet_warning:
  duck_lane_shuffle()
  sound("star", 0.93, -25.0)
 elif cue_chain_warning:
  if is_instance_valid(distance_goal_note): distance_goal_note.volume_db = -30.0
  if is_instance_valid(top_speed_note): top_speed_note.volume_db = -30.0
  if is_instance_valid(big_mark_note): big_mark_note.volume_db = -30.0
  if is_instance_valid(score_best_note): score_best_note.volume_db = -30.0
  if is_instance_valid(distance_record_note): distance_record_note.volume_db = -30.0
  if is_instance_valid(gold_unlock_note): gold_unlock_note.volume_db = -30.0
  if is_instance_valid(ramp_note): ramp_note.volume_db = minf(ramp_note.volume_db, -30.0)
  duck_lane_shuffle()
  sound("coin", 1.62, -26.0)
 refresh_hazard_cues()
 if playable_sea_exit() and running: update_unlock(dt)
 # A run can finish inside this frame. Let its result card own the HUD layout.
 if running: update_hud()

func update_guardian_aim(dt:float):
 var event=guardian_aim.step(dt,not last_open,int(boss_clock / GUARDIAN_SHIELD_CYCLE),lane)
 if event.event=="warn":
  guardian_aim_event="warning"
  sound("bolt_warning")
  # W26 cycle 41: paint the target lane for the 1s warning window.
  # W26 cycle 687: reduced motion and light mode get the same lane paint,
  # held steady instead of pulsing, so the aimed lane has a track position
  # for every player, not only in full motion.
  if bolt_warn_strip == null:
   bolt_warn_strip = MeshInstance3D.new()
   var wmesh = BoxMesh.new()
   wmesh.size = Vector3(1.8, 0.02, 16.0)
   bolt_warn_strip.mesh = wmesh
   var wmat = StandardMaterial3D.new()
   wmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
   wmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
   # W26 cycle 695: the strip's danger red joins the safe palette under
   # cbsafe - plain red blurs into the yellow low-hazard paint for the
   # players the option serves; Okabe-Ito vermillion keeps the warm danger
   # read and stays separable.
   wmat.albedo_color = Color("d55e00", 0.28) if options.get("cbsafe", false) else Color("ff5a4a", 0.28)
   bolt_warn_strip.material_override = wmat
   bolt_warn_strip.position = Vector3(LANES[event.lane], 0.05, -7.0)
   # C2222: the fill alone is a soft band that blends into the ice paving, so
   # the aimed lane had no readable edges. Two bright rails sit on the lane
   # boundaries: the fill still says "this lane", the rails say exactly where
   # it starts and ends, which is what a player steering out of it needs.
   # A pale warm edge, not another red: against the red fill it reads as the
   # lane's outline instead of a wider smear of the same colour.
   var rail_tint: Color = Color("ffe9c9", 0.88) if options.get("cbsafe", false) else Color("ffc27a", 0.88)
   for side in [-0.855, 0.855]:
    var rail = MeshInstance3D.new()
    var rmesh = BoxMesh.new()
    rmesh.size = Vector3(0.16, 0.03, 16.0)
    rail.mesh = rmesh
    var rmat = StandardMaterial3D.new()
    rmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    rmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    rmat.albedo_color = rail_tint
    rail.material_override = rmat
    rail.position = Vector3(side, 0.012, 0.0)
    bolt_warn_strip.add_child(rail)
   add_child(bolt_warn_strip)
 if bolt_warn_strip != null and is_instance_valid(bolt_warn_strip):
  # The pulse itself stays feel-gated; the steady strip does not flash.
  var warn_pulse: float = 0.18 + 0.14 * sin(elapsed * 10.0) if feel_allowed() else 0.28
  # C2222: the edge rails carry the same beat as the fill, a little brighter so
  # the lane boundary stays the strongest line of the three.
  var rail_alpha: float = clampf(warn_pulse * 2.6, 0.66, 0.95)
  # C2223: the paint answers the question the player is actually asking during
  # the warning - "am I standing in it?". While Mochi is inside the aimed lane
  # the fill thickens and the rails go to full strength, so stepping out of the
  # lane cools the whole strip immediately. Static intensity, no new motion, so
  # reduced motion and light mode keep their steady strip.
  var in_aim: bool = guardian_aim.target_lane >= 0 and abs(player.position.x - LANES[guardian_aim.target_lane]) < 0.9
  if in_aim:
   warn_pulse = minf(warn_pulse + 0.34, 0.62)
   rail_alpha = 1.0
  bolt_warn_strip.material_override.albedo_color.a = warn_pulse
  for rail in bolt_warn_strip.get_children():
   if rail is MeshInstance3D and rail.material_override != null:
    rail.material_override.albedo_color.a = rail_alpha
 if (event.event=="launch" or last_open) and bolt_warn_strip != null:
  if is_instance_valid(bolt_warn_strip): bolt_warn_strip.queue_free()
  bolt_warn_strip = null
 if event.event=="launch":
  guardian_aim_event="released"
  # A sharper release separates the quick aimed bolt from the low eclipse ring.
  sound("whoosh", 1.25)
  var hazard=box(Vector3(1.4,0.8,1.2),Vector3(LANES[event.lane],0.4,-18),hazard_color("low"))
  shadow_bolt.build(hazard)
  hazard.set_meta("kind","low")
  hazard.set_meta("lane",event.lane)
  hazard.set_meta("guardian_aim",true)
  add_cue(hazard,"low")
  entities.append(hazard)
 if last_open:guardian_aim_event="none"

func clear_ring_ghost():
 if ring_ghost and is_instance_valid(ring_ghost): ring_ghost.queue_free()
 ring_ghost=null

func update_eclipse_rings(dt:float):
 var event=eclipse_rings.step(dt,not last_open,int(boss_clock / GUARDIAN_SHIELD_CYCLE))
 if event.event=="telegraph":
  eclipse_ring_event="telegraph"
  # Show where the ring will appear while it charges: a dim silhouette at the
  # spawn point, so the warning has a place on the track, not only text.
  clear_ring_ghost()
  ring_ghost=eclipse_ring_visual.build_ghost()
  ring_ghost.position=Vector3(0,0.4,-18)
  add_child(ring_ghost)
  sound("ring_telegraph")
 if event.event=="launch":
  eclipse_ring_event="incoming"
  clear_ring_ghost()
  # The lower launch cue distinguishes the jump-only ring from the aimed bolt.
  sound("whoosh", 0.78)
  var hazard=box(Vector3(6.8,0.8,0.9),Vector3(0,0.4,-18),Color("171029"))
  # W26 cycle 691: the bar's jump amber follows the colorblind-safe palette,
  # so the bar stays paired with the JUMP cue's color for every player.
  eclipse_ring_visual.build(hazard, Color("f0e442") if options.get("cbsafe", false) else Color("ffbd63"))
  hazard.set_meta("kind","ring")
  hazard.set_meta("lane",1)
  hazard.set_meta("eclipse_ring",true)
  add_cue(hazard,"low")
  entities.append(hazard)
 if last_open and eclipse_ring_event=="telegraph":
  eclipse_ring_event="none"
  clear_ring_ghost()
 # W26 cycle 688: in full motion the charging silhouette brightens as launch
 # nears, a spatial countdown on the track. Reduced motion holds it steady.
 if eclipse_ring_event=="telegraph" and ring_ghost and is_instance_valid(ring_ghost) and feel_allowed():
  var charge = clampf(eclipse_rings.telegraph_age / eclipse_rings.TELEGRAPH_SECONDS, 0.0, 1.0)
  ring_ghost.get_node("GhostTorus").material_override.emission_energy_multiplier = 0.4 + 0.9 * charge
  ring_ghost.get_node("GhostBar").material_override.emission_energy_multiplier = 0.35 + 0.55 * charge

func begin_finale():
 finale=true
 # The shield ring is a combat cue, not part of the calmed Guardian.
 if is_instance_valid(boss): boss.get_node("EclipseRing").hide()
 refresh_touch_controls()
 finale_stars=0
 star_storm.reset()
 starlight_tick_second = 99
 starlight_arrival_cue_pending = true
 guardian_aim_event="none"
 eclipse_ring_event="none"
 clear_ring_ghost()
 # W14: no guardian_feedback flash here - the finale banner already shows
 # message "THE SKY CLEARS" plus the "CATCH THE STARLIGHT" progress line,
 # and a third status line read as duplicated text in review frames.
 guardian_feedback=""
 guardian_feedback_time=0.0
 # Drop the encounter's damage notice, but keep a score-record cue if it just fired.
 if pickup_feedback.begins_with("-1 HEART") or "HIT: -1 HEART" in pickup_feedback or (pickup_feedback == "SHIELD SAVED YOU" or pickup_feedback.ends_with("BLOCKED · SHIELD USED") or pickup_feedback.ends_with("BLOCKED - SHIELD USED")):
  pickup_feedback = ""
  pickup_feedback_time = 0.0
 sound("finale_start")
 for entry in entities.duplicate():
  entities.erase(entry)
  entry.queue_free()
 jump_scored.clear()
 # W13: the reunion diorama waits ahead of the runner through the star-storm -
 # Chang'e, Wu Gang and the moon-turtle as 3D scene characters (plan week 13).
 # story_props membership lets finish_story's clear_encounter retire it.
 var reunion=load("res://scripts/visuals/reunion_scene.gd").build(self)
 reunion.position=Vector3(2.8,0.9,-21)
 reunion.rotation_degrees.y=-30
 reunion.scale=Vector3.ONE*2.0
 story_props.append(reunion)

# C2287: the banner switches to STARLIGHT for the last three seconds but the
# round made no sound at all, so a player watching the track had nothing to hear
# as it ran out. One soft bell per second, rising, in those three seconds only.
var starlight_tick_second := 99
func update_star_storm(dt:float):
 var event=star_storm.step(dt)
 var left := starlight_seconds_left()
 if left <= 3 and left < starlight_tick_second:
  starlight_tick_second = left
  sound("bell", [1.5, 1.35, 1.2][clampi(3 - left, 0, 2)], -19.0)
 if event.event=="spawn":
  var l=rng.randi_range(0,2)
  if starlight_arrival_cue_pending:
   starlight_arrival_cue_pending = false
   sound("star", 0.67, -20.0) # Mark the first falling star, not every spawn.
  var star=box(Vector3(0.5,0.5,0.5),Vector3(LANES[l]+rng.randf_range(-0.8,0.8),9.0,-25.0),Color("ffb347"))
  falling_star.build(star)
  star.set_meta("kind","star")
  star.set_meta("lane",l)
  entities.append(star)
 if event.get("done",false):end_finale()

func end_finale():
 finale=false
 if mode=="story":finish_story()
 else:
  # W26 cycle 692: the finale counts the catches - carry the tally onto the
  # results screen so the celebration closes its own loop.
  var mission_outcome := "Mission complete! Mochi gathered, frost crossed, guardian calmed. %d starlight caught." % finale_stars
  var bonus_note := "Bonus stars are optional."
  if finale_stars > 0:
   bonus_note = "%d bonus %s caught." % [finale_stars, "star" if finale_stars == 1 else "stars"]
  finish_run("Guardian calmed. " + bonus_note, "", mission_outcome)
  # C2253: the Mission keeps a fastest clear (C2196), and the flag for a new one
  # was written and never read, so the run that set the record was never told.
  if mission_new_fastest:
   if mission_prior_fastest <= 0:
    message.text += "\nFastest clear: %s." % format_hud_elapsed(int(elapsed))
   else:
    message.text += "\nFastest clear yet: %s (was %s)." % [format_hud_elapsed(int(elapsed)), format_hud_elapsed(mission_prior_fastest)]
  # The mission resolves with a reward chime distinct from individual stars.
  sound("piece", 0.89)
  # W26 cycle 93: calming the guardian is the mission's payoff - give it the
  # same gold beat-screen flash a new best (c58) or daily clear (c92) earns.
  if feel_allowed(): flash_gold_beat()

func guardian_bolt_dodge_hint(target_lane: int) -> String:
 if lane != target_lane: return "STAY CLEAR"
 if lane == 0: return "RIGHT OR JUMP"
 if lane == 2: return "LEFT OR JUMP"
 return "LEFT/RIGHT OR JUMP"

func guardian_bolt_blocks_lineup(bolt_lane: int) -> bool:
 return bolt_lane >= 0 and (boss_lane == bolt_lane or (lane - bolt_lane) * (boss_lane - bolt_lane) < 0)

func guardian_bolt_jump_cue(shield_state: String) -> String:
 # C2400bn: the cue names the control the device has.
 return touch_hint_text(guardian_bolt_jump_cue_text(shield_state), touch_hints())

func guardian_bolt_jump_cue_text(shield_state: String) -> String:
 var input_hint := "JUMP/SPACE NEAR BOLT" if options.buttons else "SWIPE UP/SPACE NEAR BOLT"
 return "SHIELD %s · %s" % [shield_state, input_hint]

func approaching_guardian_bolt_lane() -> int:
 for item in entities:
  if item.get_meta("guardian_aim",false) and item.position.z <= 1.1:
   return int(item.get_meta("lane", -1))
 return -1

func guardian_bolt_approaching() -> bool:
 return approaching_guardian_bolt_lane() >= 0

func guardian_shot_lined_up() -> bool:
 # A lane input changes the target immediately. Shots start from the real
 # runner position while it is still moving, so wait for the existing hit width.
 return lane == boss_lane and (not is_instance_valid(boss) or absf(player.position.x - boss.position.x) < GUARDIAN_SHOT_ALIGNMENT)

# C2230: "(F)" is a keyboard hint. On a phone the FIRE button is on screen and
# there is no F key, so the fight's most urgent line now names the button the
# player actually has. Keyboard and controller layouts keep the key hint.
func guardian_fire_word() -> String:
 return "TAP FIRE" if options.buttons else "FIRE (F)"

func guardian_ready_cue(opening: String) -> String:
 return "%s · %s NOW" % [opening, guardian_fire_word()] if guardian_shot_lined_up() else "%s · FINISH LINING UP" % opening

func guardian_lineup_fire_cue(opening: String) -> String:
 return "%s · MOVE %s, %s" % [opening, ["LEFT", "TO CENTER", "RIGHT"][boss_lane], guardian_fire_word()]

func guardian_shield_cue() -> String:
 if not last_open:
  if guardian_combat() and boss_clock > 0.0:
   if lane == boss_lane:
    return "LINED UP · WAIT TO FIRE" if guardian_shot_lined_up() else "SHIELD CLOSED · FINISH LINING UP"
   return "SHIELD CLOSED - LINE UP %s" % ["LEFT", "CENTER", "RIGHT"][boss_lane]
  return "SHIELD CLOSED - ALIGN AND WAIT"
 if boss_hits >= 2: return "WAIT FOR OPENING - %d HIT%s LEFT" % [boss_hp, "" if boss_hp == 1 else "S"]
 if guardian_combat() and boss_clock > 0.0:
  var opening := "FINAL HIT" if boss_hp == 1 else "SHIELD OPEN"
  if lane == boss_lane: return guardian_ready_cue(opening)
  return guardian_lineup_fire_cue(opening)
 if boss_hp == 1: return "FINAL HIT - ALIGN AND FIRE"
 return "SHIELD OPEN - ALIGN AND FIRE"

func guardian_max_hp() -> int:
 return 3 if mode == "story" and level == 5 else 4

func playable_sea_exit() -> bool:
 return unlock and mode == "story" and level == 3

func sea_exit_moving_to_center() -> bool:
 # The lane target changes immediately. Keep saying that Mochi is moving
 # until she is physically inside the center lane's half-width.
 return lane == 1 and absf(player.position.x - LANES[1]) >= (LANES[2] - LANES[1]) * 0.5

func mission_guardian_intro() -> String:
 # C2232: the fight's opening lesson named the F key on touch layouts too.
 # The button line already branches; the fire line now names the button the
 # player actually has, so the first instruction of the fight is followable.
 # C2400bq: the arrow keys are not on a phone, so the first line of the fight
 # names the pads it does have.
 var lane_hint := "LEFT/RIGHT or ←/→" if options.buttons else "swipe left/right or ←/→"
 if touch_hints():
  lane_hint = "LEFT/RIGHT" if options.buttons else "swipe left/right"
 return "Match its lane: %s.\n%s" % [lane_hint, "Tap FIRE: 2 hits per shield opening." if options.buttons else "FIRE or F: 2 hits per shield opening."]

func pause_sea_exit_controls() -> String:
 # C2400bn: the card names the control the device has.
 return touch_hint_text(pause_sea_exit_controls_text(), touch_hints())

func pause_sea_exit_controls_text() -> String:
 var jump_input := "JUMP or Space." if options.buttons else "swipe up or Space."
 var slide_input := "SLIDE or Down." if options.buttons else "swipe down or Down key."
 # Prioritize the approaching obstacle in the current lane, not one the
 # player has already passed. The center-route hint remains the safe option.
 for hazard in entities:
  if hazard.get_meta("lane", -1) != lane or hazard.position.z < -8.0 or hazard.position.z >= 0.0: continue
  if hazard.get_meta("kind", "") == "low": return "Left wave ahead: %s\nRight arch: %s" % [jump_input, slide_input]
  if hazard.get_meta("kind", "") == "beam": return "Right arch ahead: %s\nLeft wave: %s" % [slide_input, jump_input]
 return "Left wave: %s\nRight arch: %s" % [jump_input, slide_input]

func frost_crossing_controls(live := false) -> String:
 # C2400bn: the crossing banner names the control the device has.
 return touch_hint_text(frost_crossing_controls_text(live), touch_hints())

func frost_crossing_controls_text(live := false) -> String:
 var arch_input := "SLIDE or Down." if options.buttons else "swipe down or Down key."
 var low_input := "JUMP or Space." if options.buttons else "swipe up or Space."
 # Highlight only a nearby obstacle ahead in the current lane. This does not predict a collision.
 var nearest_z := -8.0
 var nearest := ""
 for item in entities:
  var kind: String = item.get_meta("kind", "")
  var z: float = item.position.z
  if kind not in ["beam", "low"] or item.get_meta("lane", -1) != lane or z < nearest_z or z >= 0.0: continue
  # A lane tap changes the target immediately; wait for physical alignment
  # before calling out an obstacle while play is active.
  if live and absf(item.position.x - player.position.x) >= 1.0: continue
  nearest = kind
  nearest_z = z
 if nearest == "low": return "Low block ahead: %s\nArch: %s" % [low_input, arch_input]
 if nearest == "beam": return "Arch ahead: %s\nLow block: %s" % [arch_input, low_input]
 if live: return mission_frost_controls()
 return "Arch: %s\nLow block: %s" % [arch_input, low_input]

func live_frost_crossing_controls() -> String:
 if banner_time > 0.0: return mission_frost_controls()
 return frost_crossing_controls(true)

func mission_frost_controls() -> String:
 # C2400bn: the crossing banner names the control the device has.
 return touch_hint_text(mission_frost_controls_text(), touch_hints())

func mission_frost_controls_text() -> String:
 if not options.buttons: return "Arches: swipe down or Down key.\nLow blocks: swipe up or Space."
 return "Arches: SLIDE or Down.\nLow blocks: JUMP or Space."

func crossing_seconds_left() -> int:
 return maxi(0, ceili(5.0 - unlock_time))

func format_hud_elapsed(seconds: int) -> String:
 if seconds < 60: return "%ds" % seconds
 if seconds < 3600: return "%dm %02ds" % [seconds / 60, seconds % 60]
 # Keep seconds visible without forcing players to convert hundreds of minutes.
 return "%dh %02dm %02ds" % [seconds / 3600, (seconds % 3600) / 60, seconds % 60]

func hud_has_extra_metrics() -> bool:
 # The safe finale no longer has a Guardian health row to fit.
 return not finale and (mode == "chase" or (mode == "story" and level in [4, 5]) or (mode == "mission" and mission_phase == 2))

func daily_hud_goal_line(best_pts: int) -> String:
 var best_line := "Goal: reach %dm" % DAILY_GOAL
 # After clearing the fixed distance, a replay can beat the score.
 var last_clear := str(stats.get("daily_last_date", ""))
 if last_clear == daily_date():
  if running and best_pts > 0 and int(score) > best_pts:
   best_line = "Cleared · Best beaten"
  elif running and best_pts > 0:
   var points_left: int = best_pts - int(score) + 1
   var replay_finish: bool = distance >= DAILY_GOAL - 25.0 and distance < DAILY_GOAL and rng.seed == daily_seed()
   if points_left <= 25 or replay_finish:
    best_line = "Cleared · %s %s to beat best" % [format_result_number(points_left), "pt" if points_left == 1 else "pts"]
   else:
    best_line = "Cleared · Best %s pts" % format_result_number(best_pts)
  elif running and best_pts <= 0 and int(score) <= 0 and rng.seed == daily_seed():
   best_line = "Cleared · Set a score"
  else:
   best_line = "Cleared" + (" · Best %s pts" % format_result_number(best_pts) if best_pts > 0 else "")
 else:
  best_line = "Goal: reach %dm" % DAILY_GOAL
  var streak := int(stats.get("daily_streak", 0))
  var yesterday := date_days_ago(1)
  if running and last_clear == yesterday and streak >= 1 and distance < DAILY_GOAL and rng.seed == daily_seed():
   best_line = "%dm to streak day %s" % [DAILY_GOAL - int(distance), format_result_number(streak + 1)]
  elif running and streak > 0 and not last_clear.is_empty() and last_clear < yesterday and distance < DAILY_GOAL and rng.seed == daily_seed():
   best_line = "%dm to streak day 1" % (DAILY_GOAL - int(distance))
  elif running and last_clear.is_empty() and streak == 0 and distance < DAILY_GOAL and rng.seed == daily_seed():
   best_line = "%dm to start a streak" % (DAILY_GOAL - int(distance))
 return best_line

func update_hud():
 var timer := format_hud_elapsed(int(elapsed))
 if running and not paused and mode == "story" and level == 5 and guardian_feedback_time > 0: message.text = ""
 var extra_metric := hud_has_extra_metrics()
 var guardian_meter := guardian_combat() and not finale
 hud.add_theme_font_size_override("font_size",14 if options.compact or extra_metric else 17)
 var hud_chip=hud.get_theme_stylebox("normal")
 hud_chip.content_margin_top=3 if extra_metric else 5
 hud_chip.content_margin_bottom=12 if guardian_meter else 3 if extra_metric else 5
 # Keep the warning readable when sound is off or motion is reduced.
 var hearts_line := "Last heart" if running and not finale and hearts == 1 else "Hearts %d" % hearts
 if finale: hearts_line = "Bonus only"
 if mode == "story" and finale:
  # C2286: the run clock kept counting through the bonus round, where it times
  # nothing - the round has its own clock and it is the only number that matters
  # in the last eight seconds. The run time is still on the results card.
  hud.text = "STORY %d / 6 · STARLIGHT\n%s  Pts %s\nStarlight %ds" % [level + 1, hearts_line, format_result_number(int(score)), starlight_seconds_left()]
 elif mode == "story":
  # W26 cycle 184: dew only exists on the Meadow - levels 1-5 displayed a
  # dead "Dew 0" cell. Show the run's points there instead.
  # C1836: the meadow cell showed a bare dew count - the goal is six.
  var third := "Dew %d / 6" % mini(dew, 6) if level == 0 else "Pts %s" % format_result_number(int(score))
  # C2238: in the Palace fight every piece is already carried, so "Bridge 5 / 5"
  # was a constant cell on the busiest screen. Show the opening's hit count
  # there instead - the one number the fight turns on.
  var second := "Bridge %d / 5" % pieces.size()
  # C2242: the Meadow cannot earn a bridge piece while you are running it, so
  # "Bridge 0 / 5" was the one cell on that screen that never moved. It carries
  # the run's points, which the Meadow awards (jump, limbo, near miss) and no
  # screen showed until the clear card.
  if level == 0: second = "Pts %s" % format_result_number(int(score))
  # C2387: "Hits 0 / 2" sat next to "Hearts 3", and everywhere else in the
  # game "hits" means hits taken (the card's "No hits taken", chase's "Hits
  # draw it in"), while the mission banner right above it says "Hits cost
  # hearts". Read as a budget it says the opposite of what it counts. "Landed"
  # is the shield line's own word ("2 hits landed") and costs only two
  # characters, which the dense HUD can afford - "Hits landed" collided with
  # PAUSE on a 390-wide phone.
  elif level == 5 and not finale: second = "Landed %d / 2" % boss_hits
  # C2239: from the Dunes on, every piece in the cell is already carried, so it
  # never changed. The timed chapters turn on the clock, so that cell now counts
  # the seconds left instead - the bar shows the fraction, not the number.
  # C2399m: the chapter clock stops when the crossing begins, so this cell
  # froze at its 1s floor for the whole five-second walk to the bridge piece -
  # the tensest stretch of the chapter showed a dead number while the bar
  # underneath counted the crossing (36% ...) and the pause card counted the
  # same seconds as "Bridge crossing: 3s left". The cell now counts the
  # crossing, floored at 1s so it never reads "0s left".
  elif level in [1, 2, 3, 4]: second = "%ds left" % (maxi(1, crossing_seconds_left()) if unlock and running else story_piece_seconds_left())
  hud.text = "STORY  %d / 6 %s\n%s   %s\n%s   Time %s" % [level + 1, LEVEL_NAMES[level], hearts_line, second, third, timer]
 elif mode == "mission":
  # W26 cycle 187: the mochi count is done from phase 1 on - a pinned
  # "Mochi 6 / 6" was dead weight through the crossing and the guardian.
  # Show points there instead (mirrors c184's story HUD swap).
  var mission_mid := "%s  Mochi %d / 6" % [hearts_line, mission_cores]
  if mission_phase > 0: mission_mid = "%s  Pts %s" % [hearts_line, format_result_number(int(score))]
  # C2240: the Mission fight is the same fight as the Palace one, so it carries
  # the same opening hit count - it was the one screen in either mode where the
  # mid-opening progress could only be read by pausing.
  if mission_phase == 2 and not finale: mission_mid += "  Landed %d / 2" % boss_hits
  var phase_label := "STARLIGHT" if finale else ["MOCHI", "FROST", "GUARDIAN"][mission_phase] as String
  if finale:
   hud.text = "MISSION %d/3 · %s\n%s\nStarlight %ds" % [mission_phase + 1, phase_label, mission_mid, starlight_seconds_left()]
  else:
   hud.text = "MISSION %d/3 · %s\n%s\nTime %s" % [mission_phase + 1, phase_label, mission_mid, timer]
 else:
  # W26 cycle 113: a first-ever endless run showed "Best 0 - 0m" - an empty
  # record, not a goal. Name the first run instead; recorded runs keep the
  # best line. Display only.
  var best_pts = int(stats.get(mode, {}).get("best", 0))
  var best_m = int(stats.get(mode, {}).get("distance", 0))
  # C1835: a profile with a score but no recorded distance read "Best 1,234 -
  # 0m"; name only the record it actually has.
  var best_line := "First run - set a record!"
  # C1855: "Best 1,234 - 312m" left the first number unlabelled next to a
  # distance - name the unit so the two records read apart at a glance.
  if best_pts > 0 and best_m > 0: best_line = "Best %s pts - %sm" % [format_result_number(best_pts), format_result_number(best_m)]
  # C1865: the score-only record was the last HUD best line without its unit
  # ("Best 1,240" beside a run row of points); name the unit like the others.
  elif best_pts > 0: best_line = "Best %s pts" % format_result_number(best_pts)
  elif best_m > 0: best_line = "Best %sm" % format_result_number(best_m)
  # W26 cycle 723: once the live run passes the stored best, the pinned old
  # record reads stale for the rest of the run - the HUD keeps saying
  # "Best 1234" while the player is at 4129. Name the live record as it
  # grows. Display only; the c2134 pop and the c58 results tag already
  # cover the one-shot moments, this is the persistent readout.
  if best_pts > 0 and int(score) > best_pts and running:
   # The rows above already show the live score and distance. Name the
   # records broken here, and keep the prior distance when it still holds.
   if best_m <= 0:
    best_line = "Score record"
   elif int(distance) > best_m:
    best_line = "Score + distance records"
   else:
    best_line = "Score record / Best %sm" % format_result_number(best_m)
  elif running and best_m > 0 and int(distance) > best_m:
   best_line = "Distance record · Best %s %s" % [format_result_number(best_pts), "pt" if best_pts == 1 else "pts"] if best_pts > 0 else "Distance record"
  elif running and best_pts > 0 and mode in ["easy", "normal", "hard", "chase"]:
   var points_left: int = best_pts - int(score) + 1
   if points_left <= 25:
    best_line = "%d %s to beat best" % [points_left, "pt" if points_left == 1 else "pts"]
  if mode == "daily": best_line = daily_hud_goal_line(best_pts)
  # Keep Chase health alongside the score so the danger row is only about the shadow.
  var top_line := "%s  %s %s" % [display_mode(mode), format_result_number(int(score)), "pt" if int(score) == 1 else "pts"]
  if mode == "chase":
   top_line += "  /  " + ("LAST HEART" if running and hearts == 1 else "%d %s" % [hearts, "HEART" if hearts == 1 else "HEARTS"])
  # C1919: the third cell was a bare clock ("26 m  0 treats  16s"), the last
  # HUD number with no label, while Story and Mission both say "Time 16s".
  # Name it here too so the cell reads as the run clock at a glance.
  # C2018: every other distance readout writes the unit tight ("268m"): the
  # pause card, results card, best lines and browser stats. This cell was the
  # only one with a space, so the same number read two ways on two screens.
  hud.text = "%s\n%sm  %s  Time %s\n%s" % [top_line, format_result_number(int(distance)), live_treat_count(), timer, best_line]
 # The kindness offer ends the chase. The scripted bridge has no Shadow timer.
 var shadow_hud: bool = mode == "chase" or (mode == "story" and level == 4 and not unlock)
 if shadow_hud:
  var shadow_close: bool = shadow_gap < 6.0 and running
  # C1826: inside the band, name the treats that clear it - the live HUD is
  # where the player is, and pausing to read the card costs time.
  # C2192: the old single row grew to 289px at 390 wide and ran 31px past the
  # pause button's left edge, so the treat count that clears the band sat under
  # the button at the moment it mattered. Lead with the cue and trail the gap:
  # "TOO CLOSE! 1 treat · 5.9m" is 219px. The countdown row drops only the
  # " back" ("Shadow 12.4m · closes in 5.8s", 240px). The far row is unchanged.
  if shadow_close:
   var needed := ceili((6.0 - shadow_gap) / 1.4)
   hud.text += "\nTOO CLOSE! %d treat%s · %.1fm" % [needed, "" if needed == 1 else "s", display_shadow_gap()]
  elif running and shadow_gap < 14.0:
   # Keep the warning visible right up to the band without showing 0.0s.
   # C2283: "closes in" read like the time until the Shadow catches you, but the
   # number is the time until the TOO CLOSE warning - the guide already calls it
   # that ("TOO CLOSE in is the time until the warning, not the catch").
   hud.text += "\nShadow %.1fm · TOO CLOSE in %s" % [display_shadow_gap(), shadow_warning_eta()]
  else:
   hud.text += "\nShadow %.1fm back" % display_shadow_gap()
 # C2400g: a held mint shield read only as the bubble around Mochi and the
 # ground ring. With Fewer visual effects on, or in a busy frame, a player could
 # not tell whether the one hit they have is still in hand. It gets a line of
 # its own rather than riding the mode line: that line already sits within 11px
 # of the pause button at a five-figure score (C2192), and the shield cue would
 # push it under the button exactly when the run is busiest.
 if shield and running:
  hud.text += "\nSHIELD %ds" % maxi(1, ceili(shield_time))
 # W26 cycle 27: shadow proximity warning - the Shadow line names the danger
 # when the shadow nearly catches Mochi (display only; chase tuning untouched).
 # W26 cycle 186: the fight is won once the finale starts - stop printing
 # the defeated guardian's 0 HP under the starlight catch.
 if ((mode == "story" and level == 5) or (mode == "mission" and mission_phase == 2)) and not finale: hud.text += "\nGuardian %d / %d" % [boss_hp,guardian_max_hp()]
 var chase_shadow_meter: bool = mode == "chase" and run_goal and magnet_time <= 0.0 and chain <= 0
 # W26 cycle 51: drain the chain bar with the 4s window (UI only).
 # W26 cycle 52: the same bar turns cyan for the 3s magnet window - chain and
 # magnet never co-occur (magnet starts as the chain pays off), and this
 # matches the status text's magnet-first precedence.
 if chain_bar != null:
  var bar_full := 180.0
  # W26 cycle 57: guardian fights reuse the same slot as a boss HP bar -
  # story/mission never build chains, so the slot is free there, and the
  # fight's progress was numeric-only ("Guardian 3 / 5" in the HUD chip).
  var boss_fight = (mode == "story" and level == 5) or (mode == "mission" and mission_phase == 2)
  if boss_fight:
   chain_bar.visible = running and not paused and boss_hp > 0
   bar_full = 116.0
   chain_bar.size.x = 116.0 * clampf(float(boss_hp) / float(guardian_max_hp()), 0.0, 1.0)
   chain_bar.color = Color("7e2e3a") if options.light else Color("ff6a5e")
   # W26 cycle 74: the HP bar goes green while the shield is open - "fire
   # now" reads from the bar itself, not only the progress text.
   if last_open and boss_hits >= 2:
    chain_bar.color = Color("8a6a1a") if options.light else Color("e3b45e")
   elif last_open:
    var open_glow = 0.6 + 0.4 * sin(elapsed * 10.0) if feel_allowed() else 0.7
    # W26 cycle 694: the open window's green follows the colorblind-safe
    # palette - red-green is the pairing that option exists to avoid.
    # Okabe-Ito bluish green still reads as "green" in the text cues.
    var open_green = Color("009e73") if options.get("cbsafe", false) else Color("6cffb9")
    chain_bar.color = (Color("7e2e3a") if options.light else Color("ff6a5e")).lerp(open_green, open_glow)
  elif mode == "story":
   # W26 cycle 59: story levels fill the slot with level progress - dew
   # gathered on L0, the path timer on L1-4, the crossing on the unlock
   # walk - mirroring the progress line that was numeric-only.
   var story_frac = unlock_time / 5.0 if unlock else float(dew) / MEADOW_DEW_GOAL if level == 0 else elapsed / STORY_DURATIONS[level]
   chain_bar.visible = running and not paused
   chain_bar.size.x = 180.0 * clampf(story_frac, 0.0, 1.0)
   chain_bar.color = Color("2e7e4a") if options.light else Color("9fffc8")
   # C2289: the bar is the chapter's own clock on levels 2-5, and it drained to
   # nothing in the same mint as always - nothing on screen said the chapter was
   # about to end. The last three seconds warm it toward hot, the way the magnet
   # and chain windows already do (steady under light mode / reduced motion).
   if level in [1, 2, 3, 4] and story_piece_seconds_left() <= 3:
    var closing = 0.5 + 0.5 * sin(elapsed * 14.0) if feel_allowed() else 0.6
    chain_bar.color = (Color("2e7e4a") if options.light else Color("9fffc8")).lerp(Color("ff5a3c"), closing)
  elif mode == "mission":
   # W26 cycle 60: mission bar - mochi gathered in P0, the survive timer in
   # P1 (P2 uses the red boss HP bar above). Purple, the mochi tint.
   var mission_frac = mission_cores / 6.0 if mission_phase == 0 else clampf(mission_time / FROST_CROSSING_SECONDS, 0.0, 1.0)
   chain_bar.visible = running and not paused
   chain_bar.size.x = 180.0 * clampf(mission_frac, 0.0, 1.0)
   chain_bar.color = Color("6a5a8a") if options.light else Color("d5a8ff")
   # C2296: the frost crossing already rings its last three seconds (C2288) and
   # the Story chapters warm their bar for the same window (C2289); the Mission
   # phase that shares the bell kept a flat purple bar, so the cue the player
   # hears had no counterpart on screen. Same swing, same steady fallback.
   if mission_phase == 1 and mission_wake_seconds() <= 3:
    var crossing_closing = 0.5 + 0.5 * sin(elapsed * 14.0) if feel_allowed() else 0.6
    chain_bar.color = (Color("6a5a8a") if options.light else Color("d5a8ff")).lerp(Color("ff5a3c"), crossing_closing)
  elif mode == "daily":
   # W26 cycle 61: daily bar - distance toward the 300m ritual goal (daily
   # never builds chains, so the slot is free; text was numeric-only).
   chain_bar.visible = running and not paused
   chain_bar.size.x = 180.0 * clampf(distance / DAILY_GOAL, 0.0, 1.0)
   chain_bar.color = Color("2e5f7e") if options.light else Color("9fd8ff")
   # C2302: the Daily's own goal line already names the last 25m ("FINISH",
   # "TODAY'S CLEAR"); the bar kept the same flat blue through it, so the one
   # moment the route asks for a last push looked like any other stretch.
   if DAILY_GOAL - distance <= 25.0:
    var daily_closing = 0.5 + 0.5 * sin(elapsed * 14.0) if feel_allowed() else 0.6
    chain_bar.color = (Color("2e5f7e") if options.light else Color("9fd8ff")).lerp(Color("ff5a3c"), daily_closing)
  elif magnet_time > 0:
   chain_bar.visible = running and not paused
   chain_bar.size.x = 180.0 * clampf(magnet_time / 3.0, 0.0, 1.0)
   chain_bar.color = Color("2e6f7e") if options.light else Color("9fe8ff")
   # W26 cycle 87: last second of the magnet window - the bar flashes hot so
   # the vacuum-now moment does not slip by silently (mirrors the chain
   # payoff warning, c68; steady warm under light mode / reduced motion).
   if magnet_time < 1.0:
    var mag_hot = 0.5 + 0.5 * sin(elapsed * 14.0) if feel_allowed() else 0.6
    chain_bar.color = (Color("2e6f7e") if options.light else Color("9fe8ff")).lerp(Color("ff5a3c"), mag_hot)
  elif chain > 0:
   chain_bar.visible = running and not paused
   chain_bar.size.x = 180.0 * clampf(chain_time / 4.0, 0.0, 1.0)
   chain_bar.color = Color("8a6a1a") if options.light else Color("ffe9a8")
   # W26 cycle 68: one treat left with the window closing - the bar flashes
   # hot so the payoff does not slip by silently (steady warm under light mode).
   if chain == 2 and chain_time < 1.0:
    var hot = 0.5 + 0.5 * sin(elapsed * 14.0) if feel_allowed() else 0.6
    chain_bar.color = (Color("8a6a1a") if options.light else Color("ffe9a8")).lerp(Color("ff5a3c"), hot)
  elif chase_shadow_meter:
   # W26 cycle 208: once the gold goal is met the c62 bar hides and the
   # slot sits empty - show the shadow gap, chase's survival meter, which
   # was HUD-numerals only. Flashes hot inside the TOO CLOSE! window.
   chain_bar.visible = running and not paused
   chain_bar.size.x = 180.0 * clampf(shadow_gap / 28.0, 0.0, 1.0)
   chain_bar.color = Color("5a4a7e") if options.light else Color("b8a8ff")
   if shadow_gap < 6.0:
    var sh_hot = 0.5 + 0.5 * sin(elapsed * 14.0) if feel_allowed() else 0.6
    chain_bar.color = (Color("5a4a7e") if options.light else Color("b8a8ff")).lerp(Color("ff5a3c"), sh_hot)
  else:
   # W26 cycle 62: while no chain or magnet is live, the slot shows gold-goal
   # progress in endless/chase - the bottleneck of 250m and 10 treats, so a
   # glance says what is still missing. Hides once the goal is met.
   chain_bar.visible = running and not paused and not run_goal
   var goal_frac = minf(clampf(distance / 250.0, 0.0, 1.0), clampf(collected / 10.0, 0.0, 1.0))
   chain_bar.size.x = 180.0 * goal_frac
   chain_bar.color = Color("8a6a1a") if options.light else Color("ffd76a")
  # C2229: the track is the span the fill drains across - the chain window is
  # a timing mechanic, and a shrinking line with no total told the player how
  # much was left only by memory. Dim, static, never wider than the slot.
  if chain_track != null:
   chain_track.visible = chain_bar.visible
   if chain_bar.visible:
    chain_track.size.x = bar_full
    chain_track.color = Color(0, 0, 0, 0.22) if options.light else Color(1, 1, 1, 0.16)
 # W26 cycle 77: FIRE mirrors the shield - dim while closed, mint glow while open.
 if fire_button != null and is_instance_valid(fire_button):
  var fire_fight = (mode == "story" and level == 5) or (mode == "mission" and mission_phase == 2)
  if fire_fight and running and not paused:
   if last_open and boss_hits < 2 and (eclipse_ring_event == "incoming" or not guardian_shot_lined_up() or (mode == "story" and approaching_guardian_bolt_lane() == lane)):
    # Keep FIRE available, but do not give an urgent fire cue over the all-lane jump.
    fire_button.modulate = Color.WHITE
   elif last_open and boss_hits < 2:
    var fire_glow = 0.5 + 0.5 * sin(elapsed * 10.0) if feel_allowed() else 0.65
    fire_button.modulate = Color(1, 1, 1).lerp(Color(0.6, 1.0, 0.78), fire_glow)
   else:
    fire_button.modulate = Color(0.55, 0.55, 0.6)
  else:
   fire_button.modulate = Color(1, 1, 1)
 # W26 cycle 12: low-hearts warning - the HUD tints warm red once a single
 # heart remains (story/mission show hearts), with a soft pulse while feel
 # effects are allowed; a steady red under light mode / reduced motion. Pure
 # UI feedback: no gameplay numbers touched.
 # W26 cycle 91: chase shows hearts too now (c90), so the warning applies
 # there as well - endless modes never reach it (one hit ends those runs).
 if (mode == "story" or mode == "mission" or mode == "chase") and running and not finale and hearts <= 1:
  # Keep the whole stats chip readable at the reddest point of the pulse.
  var warn_p = 0.76 + 0.24 * sin(elapsed * 6.0) if feel_allowed() else 0.75
  hud.modulate = Color(1.0, warn_p, warn_p)
 elif shadow_hud and running and shadow_gap < 6.0:
  # W26 cycle 1813: inside the TOO CLOSE! band the gap is the number that
  # decides the run - tint the chip the same warm red as the last-heart
  # warning so the corner of the eye catches it. Steady under light mode or
  # reduced motion, like c12.
  var shadow_warn = 0.78 + 0.22 * sin(elapsed * 9.0) if feel_allowed() else 0.8
  hud.modulate = Color(1.0, shadow_warn, shadow_warn)
 else: hud.modulate = Color(1, 1, 1)
 if mode == "story" and running and not unlock:
  if level == 0:
   progress_label.text = "DEW %d / 6 TO LIGHT THE LAUNCH PAD" % mini(dew, 6)
   if dew == 4: progress_label.text = "2 MORE DEW DROPS FOR THE LAUNCH PAD"
   elif dew == 5: progress_label.text = "1 DEW DROP LEFT · THEN TAKE THE VIAL"
  elif level < 5:
   var chapter_time: float = [24.0, 25.0, 26.0, 27.0, 28.0][level]
   var chapter_left := ceili(chapter_time - elapsed)
   var piece: String = PIECES[level].to_upper()
   progress_label.text = "SURVIVE %ds · %s" % [chapter_left, piece] if chapter_left > 0 and chapter_left <= 5 else "PATH TO %s: %d%%" % [piece, mini(100, int(elapsed / chapter_time * 100))]
   if chapter_left > 0 and chapter_left <= 5:
    if level == 1: progress_label.text = "SURVIVE %ds · THEN LIFT THE LANTERN" % chapter_left
    elif level == 2: progress_label.text = "SURVIVE %ds · THEN HELP THE FIREFLY" % chapter_left
    elif level == 3: progress_label.text = "SURVIVE %ds · THEN GREET THE TURTLE" % chapter_left
    elif level == 4: progress_label.text = "SURVIVE %ds · THEN OFFER A MOCHI" % chapter_left
  else:
   progress_label.text = guardian_shield_cue()
 elif mode == "mission" and running and mission_phase < 2:
  # W26 cycle 107: the first two mission phases showed an unlabeled
  # purple bar only - name what it is filling toward. The countdown and
  # phase trigger read the same duration.
  if mission_phase == 0:
   progress_label.text = "GATHER MOCHI: %d / 6" % mission_cores
   if mission_cores == 4: progress_label.text = "2 MOCHI TO OPEN FROST CROSSING"
   elif mission_cores == 5: progress_label.text = "LAST MOCHI OPENS FROST CROSSING"
  else:
   var left := mission_wake_seconds()
   progress_label.text = ("GUARDIAN WAKES IN %ds" if left <= 3 else "FROST CROSSING · GUARDIAN IN %ds") % left
  if mission_phase == 1 and not paused and banner_time <= 0.0:
   message.text = live_frost_crossing_controls()
 elif mode == "mission" and running and mission_phase == 2:
  if finale:
   progress_label.text = live_starlight_cue()
  elif eclipse_ring_event == "telegraph":
   progress_label.text = touch_hint_text("STAY GROUNDED · THEN JUMP/SPACE" if options.buttons else "STAY GROUNDED · THEN SWIPE UP/SPACE", touch_hints())
   if not paused: message.text = "NO SAFE LANE"
  elif eclipse_ring_event == "incoming":
   progress_label.text = touch_hint_text("JUMP/SPACE AT SHADOW BAR" if options.buttons else "SWIPE UP/SPACE AT SHADOW BAR", touch_hints())
   if not paused: message.text = "ECLIPSE RING - ALL LANES"
  else:
   progress_label.text = guardian_shield_cue()
   if not paused and message.text in ["NO SAFE LANE", "ECLIPSE RING - ALL LANES"]:
    message.text = mission_guardian_intro() if banner_time > 0.0 else ""
 elif running and mode == "daily":
  var today := daily_date()
  var current_route: bool = rng.seed == daily_seed()
  var route_label := "DAILY %s" % today.substr(5,5) if current_route else "PRIOR DAILY"
  progress_label.text = "%s - %d / %dm" % [route_label, mini(DAILY_GOAL,int(distance)), DAILY_GOAL]
  var daily_left := DAILY_GOAL - int(distance)
  if daily_left > 0 and daily_left <= 25:
   var last_clear := str(stats.get("daily_last_date", ""))
   var goal_label := "FINISH" if last_clear == today else "CLEAR"
   if not current_route and last_clear != today:
    goal_label = "TODAY'S CLEAR"
   var streak := int(stats.get("daily_streak", 0))
   if current_route:
    if last_clear.is_empty() and streak == 0:
     goal_label = "FIRST CLEAR"
    elif not last_clear.is_empty() and last_clear < date_days_ago(1) and streak > 0:
     goal_label = "STREAK DAY 1"
    elif last_clear == date_days_ago(1) and streak > 0:
     goal_label = "STREAK DAY %d" % (streak + 1)
   progress_label.text = "%s · %dm TO %s" % [route_label, daily_left, goal_label]
 elif running and mode in ["easy","normal","hard","chase"]:
  progress_label.text = "GOLD EARNED" if run_goal else "EARN GOLD: %d / 250m + %d / 10 TREATS" % [mini(250,int(distance)),mini(10,collected)]
  if not run_goal:
   if distance >= 250.0 and collected < 10:
    var left := 10 - int(collected)
    progress_label.text = "GOLD: %d %s TO GO" % [left, "TREAT" if left == 1 else "TREATS"]
   elif collected >= 10 and distance < 250.0:
    progress_label.text = "GOLD: %dM TO GO" % (250 - int(distance))
   elif distance >= 225.0 and distance < 250.0 and collected >= 8:
    var treats_left := 10 - int(collected)
    progress_label.text = "GOLD: %dM + %d %s TO GO" % [250 - int(distance), treats_left, "TREAT" if treats_left == 1 else "TREATS"]
  if chase_shadow_meter:
   var shadow_caption := "SHADOW CLOSE: %.1fm · GOLD EARNED" if shadow_gap < 6.0 else "GOLD EARNED · SHADOW %.1fm BACK"
   progress_label.text = shadow_caption % display_shadow_gap()
 elif unlock:
  if playable_sea_exit():
   var route := "MOVING TO CENTER" if sea_exit_moving_to_center() else "PEARL SAVES AT EXIT"
   if lane == 0: route = "RIGHT/→ TO CENTER" if options.buttons else "SWIPE RIGHT/→ TO CENTER"
   elif lane == 2: route = "LEFT/← TO CENTER" if options.buttons else "SWIPE LEFT/← TO CENTER"
   progress_label.text = "CROSSING %d%% · %s" % [mini(100, int(unlock_time / 5 * 100)), route]
  else:
   progress_label.text = "AUTO · %s SAVES IN %ds" % [CROSSING_PIECE_CUES[level], crossing_seconds_left()]
 else: progress_label.text = ""
 if ((mode=="story" and level==5) or finale) and running and not paused:
  if finale:
   var starlight_left := starlight_seconds_left()
   message.text = ("STARLIGHT · %ds LEFT" if starlight_left <= 3 else "THE SKY CLEARS · %ds LEFT") % starlight_left
   # The tally replaces the opening movement hint after the first catch.
   if finale_stars > 0:
    message.text += " · LEFT/RIGHT" if options.buttons else " · SWIPE/← →"
   progress_label.text=live_starlight_cue()
  elif guardian_aim_event=="warning":
   var in_aim_lane: bool = lane == guardian_aim.target_lane
   var aim_cue := "BOLT AIM: %s - %s" % [["LEFT","CENTER","RIGHT"][guardian_aim.target_lane], guardian_bolt_dodge_hint(guardian_aim.target_lane)]
   message.text = aim_cue if in_aim_lane else "SHIELD CLOSED - WAIT"
   progress_label.text = guardian_bolt_jump_cue("CLOSED") if in_aim_lane else aim_cue
  elif eclipse_ring_event=="telegraph":
   message.text="NO SAFE LANE"
   progress_label.text=touch_hint_text("STAY GROUNDED · THEN JUMP/SPACE" if options.buttons else "STAY GROUNDED · THEN SWIPE UP/SPACE", touch_hints())
  elif eclipse_ring_event=="incoming":
   message.text="ECLIPSE RING - ALL LANES"
   progress_label.text = touch_hint_text("JUMP/SPACE AT THE SHADOW BAR" if options.buttons else "SWIPE UP/SPACE AT THE SHADOW BAR", touch_hints())
  elif guardian_aim_event=="released" or last_open:
   var bolt_lane := approaching_guardian_bolt_lane()
   message.text = ""
   if bolt_lane >= 0:
    if not last_open:
     if lane == bolt_lane: progress_label.text = guardian_bolt_jump_cue("CLOSED")
     # Do not suggest a path that enters or crosses the live bolt lane.
     elif guardian_bolt_blocks_lineup(bolt_lane): progress_label.text = "SHIELD CLOSED - WAIT"
     else: progress_label.text = guardian_shield_cue()
    elif boss_hits < 2 and bolt_lane == boss_lane:
     progress_label.text = "SHIELD OPEN - LET BOLT PASS" if lane == bolt_lane else "SHIELD OPEN · LINE UP AFTER BOLT"
    elif boss_hits < 2 and lane == bolt_lane:
     progress_label.text = guardian_bolt_jump_cue("OPEN")
    elif boss_hits < 2 and guardian_bolt_blocks_lineup(bolt_lane):
     progress_label.text = "SHIELD OPEN · LINE UP AFTER BOLT"
    var bolt_action := guardian_bolt_dodge_hint(bolt_lane)
    message.text = "BOLT IN %s - %s" % [["LEFT", "CENTER", "RIGHT"][bolt_lane], bolt_action]
   elif last_open and boss_hits < 2:
    if lane != boss_lane:
     var opening := "FINAL HIT" if boss_hp == 1 else "SHIELD OPEN"
     progress_label.text = guardian_lineup_fire_cue(opening)
    elif boss_hp == 1:
     progress_label.text = guardian_ready_cue("FINAL HIT")
 var chain_left: int = 3 - chain
 var chain_status := "%d %s TO MAGNET · %.1fs" % [chain_left, "TREAT" if chain_left == 1 else "TREATS", maxf(0.1, chain_time)]
 var magnet_status := ""
 if magnet_time > 0.0:
  magnet_status = ("MAGNET ENDING · %.1fs" if magnet_time < 1.0 else "MAGNET %.1fs") % maxf(0.1, magnet_time)
 var pickup_status: String = "MAGNET FADED · SHIELD READY" if pickup_feedback == "MAGNET FADED" and shield else pickup_feedback
 if pickup_feedback == "MAGNET FADED" and chain > 0 and chain_time > 0.0:
  pickup_status = "SHIELD + " + chain_status if shield else "MAGNET FADED · %d %s LEFT (%.1fs)" % [chain_left, "TREAT" if chain_left == 1 else "TREATS", maxf(0.1, chain_time)]
 if pickup_feedback == "SO CLOSE! CHAIN LOST":
  if magnet_time > 0.0: pickup_status = magnet_status + " · CHAIN EXPIRED"
  elif shield: pickup_status = "SHIELD READY · CHAIN LOST"
  else: pickup_status = "CHAIN EXPIRED · 1 TREAT SHORT"
 if pickup_feedback == "SHIELD SAVED YOU": pickup_status = "HIT BLOCKED · SHIELD USED"
 if pickup_feedback in ["LOW BLOCK BLOCKED · SHIELD USED", "TALL BLOCK BLOCKED · SHIELD USED"]:
  pickup_status = pickup_feedback.replace("BLOCK BLOCKED", "BLOCK STOPPED")
 if pickup_feedback == "SHIELD HELD": pickup_status = "SHIELD HELD · NO EXTRA CHARGE"
 if pickup_feedback == "SHIELD UP": pickup_status = "SHIELD UP · BLOCKS 1 HIT"
 # C1825: name the room the treat actually bought - "GAP SAFE" said the state
 # but not how far back the Shadow now sits.
 if pickup_feedback == "BREATHING ROOM": pickup_status = "TREAT REPELLED SHADOW · %.1fm" % display_shadow_gap()
 status_label.text = guardian_feedback if guardian_feedback_time > 0 and ((mode == "story" and level == 5) or (mode == "mission" and mission_phase == 2)) else pickup_status if pickup_feedback_time > 0 else ("SHIELD + " + magnet_status) if shield and magnet_time > 0 else ("SHIELD + " + chain_status) if shield and chain > 0 else "SHIELD READY · BLOCKS 1 HIT" if shield else magnet_status if magnet_time > 0 else chain_status if chain > 0 else story_line if (mode == "story" and running and story_line_time > 0) else ""
 if running and not paused and eclipse_ring_event == "telegraph" and guardian_combat() and not finale:
  status_label.text = "ECLIPSE RING CHARGING · %.1fs" % ring_charge_time_left()
 # Keep the playable crossing's live safety feedback, but retire its old chapter milestone.
 if running and unlock and mode == "story":
  if not playable_sea_exit() or status_label.text == "HALFWAY TO THE TIDE PEARL":
   status_label.text = story_line if story_line_time > 0.0 else ""
 # W26 cycle 835: name the chain bonus when the animated pop is disabled.
 # Keep the power-up timer visible and leave transient feedback in charge.
 if chain_reward_time > 0 and not feel_allowed() and pickup_feedback_time <= 0 and (shield or magnet_time > 0 or chain > 0):
  status_label.text += " | +25 CHAIN"
 elif pickup_feedback_time <= 0 and magnet_time > 0 and chain == 2 and chain_time > 0 and mode in ["easy", "normal", "hard", "chase"]:
  if shield and magnet_time < 1.0: status_label.text = "SHIELD + MAGNET %.1fs" % maxf(0.1, magnet_time)
  # The chain can expire before the magnet stops pulling. Show its own time.
  var bonus_separator := "\n" if shield else " · "
  status_label.text += bonus_separator + ("1 TREAT TO +25 (%s)" % power_up_time(chain_time))
 # W26 cycle 53: typewriter reveal for story intro lines - each level opens
 # with its line writing itself in (~30 chars/sec) instead of appearing
 # fully formed. Crossing lines are complete when they appear so the short
 # handoff leaves time to read them. Reduced motion / light mode skip typing.
 if not unlock and feel_allowed() and story_line_time > 0 and story_line != "" and status_label.text == story_line:
  var shown_chars = int((6.0 - story_line_time) * 30.0)
  status_label.text = story_line.substr(0, mini(shown_chars, story_line.length()))
 if (mode == "chase" or (mode == "story" and level == 4 and not unlock)) and running and not paused and shield and shadow_gap < 6.0 and pickup_feedback_time <= 0.0 and magnet_time <= 0.0 and chain == 0:
  status_label.text = "TREATS REPEL SHADOW · SHIELD WON'T"
 if status_label.text.is_empty() and running and not paused and shadow_gap < 6.0 and (mode == "chase" or (mode == "story" and level == 4 and not unlock)):
  status_label.text = "GRAB TREATS TO REPEL SHADOW"
 layout_live_readouts(guardian_meter, chase_shadow_meter)

func uses_raised_run_header(view_size: Vector2) -> bool:
 return running and not paused and not unlock and (mode == "chase" or (mode == "story" and level == 0)) \
   and view_size.x > view_size.y and view_size.y < 650.0

func layout_live_readouts(guardian_meter: bool, chase_shadow_meter: bool) -> void:
 # A visible story strip pushes the message and progress labels down so nothing overlaps,
 # in compact layouts (where their base positions collide with the strip) and whenever the
 # strip wraps to two lines.
 # The Meadow and Chase opening hints can cover the approach to all three
 # lanes on a short landscape screen. Use the clear header space where the
 # status chip and Pause leave enough room for the entire center column.
 var view_size := get_viewport().get_visible_rect().size
 var center_left := minf(status_label.position.x, minf(message.position.x, progress_label.position.x)) - 4.0
 var center_right := maxf(status_label.get_rect().end.x, maxf(message.get_rect().end.x, progress_label.get_rect().end.x)) + 4.0
 var chip_right := hud.position.x + maxf(hud.size.x, hud.get_minimum_size().x) * 1.12
 var raised_run_header := uses_raised_run_header(view_size) \
   and chip_right + 12.0 <= center_left and center_right + 12.0 <= pause_button.position.x
 # Leave the Guardian chip and its inset HP bar above the combat feedback strip.
 status_label.position.y = maxf(112.0, hud.position.y + hud.get_minimum_size().y + 2.0) if guardian_meter else 18.0 if raised_run_header else 112.0
 var strip_font = status_label.get_theme_default_font()
 var strip_fs = status_label.get_theme_default_font_size()
 var strip_h = 0.0 if status_label.text == "" else strip_font.get_multiline_string_size(status_label.text, HORIZONTAL_ALIGNMENT_LEFT, status_label.size.x, strip_fs).y
 var compact := view_size.y < 650.0
 var base_message_y := 50.0 if raised_run_header else 15.0 if compact and not running else 100.0 if compact else 145.0
 var base_progress_y := 96.0 if raised_run_header else 155.0 if compact else 200.0
 var pickup_meter: bool = chain_bar.visible and mode in ["easy", "normal", "hard", "chase"] and (chain > 0 or magnet_time > 0.0)
 # While a dense card scrolls, its window is owned by adapt_layout - a live
 # notice must not drag the scrolled text out of that window.
 if summary_scrolls():
  pass
 elif strip_h > 0.0:
  message.position.y = maxf(base_message_y, status_label.position.y + strip_h + (18.0 if pickup_meter else 6.0))
 else:
  message.position.y = base_message_y
 # C1906: the opening banner is two or three lines tall, and it used to draw
 # straight through the progress line (34px of overlap at 1082x500) because
 # this reflow only ran when a story strip was up. Measure the banner from the
 # label's own rendered lines - the old font-metric estimate read 66px for a
 # banner the label draws 120px tall - and keep the progress line under it.
 var msg_h := banner_text_height()
 if strip_h > 0.0 or (running and msg_h > 0.0):
  progress_label.position.y = maxf(base_progress_y, message.position.y + msg_h + 10.0)
 else:
  progress_label.position.y = base_progress_y
 # Keep objective meters below their captions, not in the status strip.
 var distance_meter: bool = mode == "daily" or (mode in ["easy", "normal", "hard", "chase"] and not pickup_meter and not run_goal)
 var mission_meter: bool = mode == "mission" and mission_phase < 2
 var objective_meter: bool = chain_bar.visible and (distance_meter or mission_meter or chase_shadow_meter or (mode == "story" and level < 5))
 if objective_meter:
  var progress_line_h := progress_label.get_theme_default_font().get_height(progress_label.get_theme_default_font_size())
  # Leave room for the dew label's existing pickup pulse without moving the bar.
  chain_bar.position = progress_label.position + Vector2((progress_label.size.x - 180.0) * 0.5, ceilf(progress_line_h * 1.15) + 5.0)
 elif pickup_meter:
  chain_bar.position = status_label.position + Vector2((status_label.size.x - 180.0) * 0.5, strip_h + 4.0)
 elif guardian_meter:
  # Keep the HP bar under its numeric readout and off the center fight prompts.
  chain_bar.position = hud.position + Vector2(hud.get_theme_stylebox("normal").content_margin_left, hud.get_minimum_size().y - 8.0)
 else:
  chain_bar.position = Vector2(101, 140)
 # C2229: the track is the fill's own span - it sits exactly where the fill
 # starts and covers the full width the fill drains across, in every slot
 # (objective meter, pickup meter, guardian HP, chain window).
 if chain_track != null:
  chain_track.position = chain_bar.position
 # Story text gets a quiet backing so it stays readable over busy scenery.
 # W20 fix: the status strip gets its own fitted backing and story_back
 # covers only the message/progress lines, so one status line no longer
 # grows a tall mostly-empty panel down to the progress strip.
 status_back.visible = strip_h > 0.0
 if strip_h > 0.0:
  status_back.position = Vector2(status_label.position.x - 4.0, status_label.position.y - 4.0)
  status_back.size = Vector2(status_label.size.x + 8.0, maxf(strip_h, strip_font.get_height(strip_fs)) + (16.0 if pickup_meter else 8.0))
 var back_top = 0.0
 var back_bottom = 0.0
 var back_any = false
 # C1917: the backing used to be as wide as the status strip only. The banner
 # can be wider than that strip (a widened banner on a short landscape screen,
 # or a long mission line), and then the text ran past the dark panel on both
 # sides and sat on the bare sky. Cover the widest line on screen instead.
 var back_left: float = status_label.position.x - 4.0
 var back_right: float = status_label.position.x + status_label.size.x + 4.0
 if message.text != "" and running:
  var msg_h2 = banner_text_height()
  back_top = minf(back_top, message.position.y - 4.0) if back_any else message.position.y - 4.0
  back_bottom = maxf(back_bottom, message.position.y + msg_h2 + 4.0) if back_any else message.position.y + msg_h2 + 4.0
  back_left = minf(back_left, message.position.x - 4.0)
  back_right = maxf(back_right, message.position.x + message.size.x + 4.0)
  back_any = true
 if progress_label.text != "" and running:
  back_top = minf(back_top, progress_label.position.y - 4.0) if back_any else progress_label.position.y - 4.0
  back_bottom = maxf(back_bottom, progress_label.position.y + 30.0) if back_any else progress_label.position.y + 30.0
  if objective_meter: back_bottom = maxf(back_bottom, chain_bar.position.y + chain_bar.size.y + 4.0)
  back_left = minf(back_left, progress_label.position.x - 4.0)
  back_right = maxf(back_right, progress_label.position.x + progress_label.size.x + 4.0)
  back_any = true
 story_back.visible = back_any
 if back_any:
  story_back.position = Vector2(back_left, back_top)
  story_back.size = Vector2(back_right - back_left, back_bottom - back_top)

func save_checkpoint():
 browser_backup("journey",{"level":level,"pieces":pieces})
 report_save("journey", save_file_text("user://journey.json",JSON.stringify({"level":level,"pieces":pieces})))
 # W26 cycle 158: the picker names the saved resume point - refresh on every
 # checkpoint write (level advance, journey reset, reunion) so it never lags.
 refresh_mode_bests()

func load_checkpoint():
 var saved = browser_restore("journey")
 if valid_legacy_journey(saved):
  level = int(saved.level)
  pieces = saved.pieces.duplicate()
  return
 if not FileAccess.file_exists("user://journey.json"): return
 var f = FileAccess.open("user://journey.json", FileAccess.READ)
 if not f: return
 var v = JSON.parse_string(f.get_as_text())
 if v is Dictionary and v.get("level") is float and int(v.level) >= 0 and int(v.level) <= 5 and v.get("pieces") is Array and v.pieces.size() == int(v.level):
  for i in range(v.pieces.size()):
   if v.pieces[i] != PIECES[i]: return
  level = int(v.level)
  pieces = v.pieces

func add_cue(hazard: Node3D, kind: String):
 var label = Label3D.new()
 label.text = "BRIDGE" if kind == "bridge" else "SLIDE" if kind == "beam" else "JUMP" if kind == "low" else "DODGE"
 # Carry the hazard body color on the action word so the required action
 # is recognizable by color before the text is read (default amber JUMP,
 # cyan SLIDE, magenta DODGE; Okabe-Ito set when the colorblind-safe
 # palette option is on - the same palette as the hazard bodies).
 label.modulate = hazard_color(kind)
 label.set_meta("palette_kind", kind)
 # World-specific painted or textured materials are not interchangeable
 # with the palette-colored default obstacle bodies.
 if hazard is MeshInstance3D and hazard.material_override is StandardMaterial3D and hazard.material_override.albedo_color == label.modulate:
  hazard.set_meta("palette_body", true)
 label.font_size = 44
 label.pixel_size = 0.008
 label.rotation.z = -hazard.rotation.z
 # C2266: the action word sat straight on the scene with no outline, so over the
 # pale dunes or a bright sky the one word you must read at a glance was the
 # lowest-contrast thing on screen. Points pops have carried a dark outline for
 # ages; the act-now words get one too.
 label.outline_size = 7
 label.outline_modulate = Color(0.05, 0.05, 0.06, 0.9)
 # Tall cues ride just above the envelope top so the full action word
 # clears the hazard body in every animated pose (the dunes serpent's
 # head reaches y 1.05; the envelope top is 1.25).
 # C2369: an arch's word sat at the bar's own height in the bar's own colour, so
 # the one word you must read at the moment of the slide was painted onto the
 # pale crossbar it named (176 of 176 approach frames on a normal chase run had
 # the word inside the bar's band). The arch word now rides just above the bar,
 # where it reads against the sky and the bar stays the thing it labels. The
 # banner zone never hid an arch word before the change and still does not after.
 var cue_lift := 0.0
 if kind == "tall": cue_lift = 1.30
 elif kind in ["low", "bridge"]: cue_lift = 0.5
 elif kind == "beam": cue_lift = 0.85
 label.position = hazard.basis.inverse() * Vector3(0, cue_lift, 0.66)
 label.no_depth_test = false
 hazard.add_child(label)
 hazard.set_meta("action_cue",label)
 scale_hazard_cue(label)

const CUE_IN_LANE_SCALE := 1.25

func scale_hazard_cue(label: Label3D):
 if camera == null or not label.is_inside_tree(): return
 var base=camera.unproject_position(label.global_position)
 var top=camera.unproject_position(label.global_position+Vector3.UP*label.font_size*label.pixel_size)
 var pixels=base.distance_to(top)
 # C2300: an opt-in size step for the action words. Default stays the 16px
 # target the cue has always used; the toggle lifts it to 20px for players who
 # lose the word against the track at speed, with the ceiling raised to match.
 var cue_target := 20.0 if options.get("bigcues", false) else 16.0
 var cue_ceiling := 5.0 if options.get("bigcues", false) else 4.0
 var s=clampf(cue_target/maxf(pixels,0.01),1.0,cue_ceiling)
 # C2231: the hazard that can actually hit you is the one to read first. A
 # cue in the player's own lane reads a step larger than the same cue in a
 # lane the player is not standing in, so the act-now word wins the glance
 # without moving, flashing or recolouring anything.
 var hazard := label.get_parent()
 if hazard != null and hazard.has_meta("lane") and int(hazard.get_meta("lane")) == lane:
  s *= CUE_IN_LANE_SCALE
 label.scale=Vector3.ONE*s
 # W25: keep action cues clear of the top banner stack. A far cue rides high
 # on screen (its label is vertically centered on the anchor), so when its
 # scaled top edge would enter the banner zone it hides until it drops clear.
 var banner_bottom=0.0
 for ctl in [hud,message,status_label,progress_label]:
  if is_instance_valid(ctl) and ctl.visible and ctl.text != "":
   banner_bottom=maxf(banner_bottom,ctl.get_global_rect().end.y)
 var screen_top=base.y-pixels*s*0.5
 # W26 cycle 721: action cues are act-now instructions - with no run live
 # (results menu after finish_run, boot picker) they read as stale words
 # over the card, and the death frame re-runs this refresh after
 # finish_run. Scale math still refreshes in every state so resizes stay
 # honest; only the word's visibility is gated on a live run. A retry
 # rebuilds hazards and re-cues them once the loop refreshes again.
 label.visible = running and not paused and not camera.is_position_behind(label.global_position) and screen_top>=banner_bottom+14.0

func refresh_hazard_cues():
 for hazard in entities:
  if is_instance_valid(hazard) and hazard.has_meta("action_cue"):
   var cue: Label3D = hazard.get_meta("action_cue")
   # A jump during the crack cue is early. Change the action word when the deck drops.
   if hazard.get_meta("kind", "") == "bridge":
    var bridge_label := "JUMP" if hazard.get_meta("collapsed", false) else "WAIT" if hazard.get_meta("warned", false) else "BRIDGE"
    if cue.text != bridge_label: cue.text = bridge_label
   var bolt_cleared: bool = hazard.get_meta("guardian_aim", false) and jump_scored.has(hazard.get_instance_id())
   # An ordinary obstacle stops asking for an input once it has passed contact.
   var obstacle_passed: bool = hazard.position.z >= 1.1 and hazard.get_meta("kind", "") in ["low", "beam", "tall"]
   if hazard.get_meta("ring_judged", false) or bolt_cleared or obstacle_passed:
    cue.hide()
   else:
    scale_hazard_cue(cue)
 deoverlap_hazard_cues()
 dim_far_cues()
 pops_yield_to_cues()

# C2226: two hazards queued in one lane project their action words onto the
# same few pixels - "JUMP" and "SLIDE" overprinted into one unreadable word
# exactly when both instructions mattered. The nearer hazard in a lane owns
# the word while a second one sits close behind it; the queued word returns
# the moment the near hazard passes and drops its cue. Hazards in different
# lanes are never more than a letter or two apart on screen, so both keep
# their words.
#
# C2227: 2.5 m was a guess and it stopped too early. Measured with
# docs/sprint-probes/c2227-queue-gap.gd (word extents taken the same way
# scale_hazard_cue takes them), two same-lane words still overlapped by
# 12-15 px at 4 m apart - most of a 16 px portrait word - and only reached
# zero at 6.8 m. 5.2 m keeps the worst case to 4.9 px portrait and 9.4 px
# landscape, under 40% of a word, and portrait is clean past 6.4 m.
const CUE_QUEUE_GAP := 5.2

# C2379: the same-lane queue rule above and the far-word mute in dim_far_cues
# both look at distance, and distance does not decide whether two words land on
# the same pixels. A word 24 m back in the same lane projects onto the near
# word as the lane narrows to the vanishing point, and a word in a neighbouring
# lane does the same once both are close - measured on normal runs, 68 of 1200
# portrait chase frames and 134 of 1200 landscape chase frames had two visible
# action words overlapping by more than a quarter of a word, 100% at worst
# ("SLIDE" and "BRIDGE" printed into one unreadable word while both mattered).
# The nearer word wins the space, as in C2226: it is the obstacle that reaches
# the player first, and the hidden word returns the moment the near one passes.
const CUE_WORD_OVERLAP := 0.28

# C2399bi: the box under each action word used a flat 0.60 em per character.
# Measured against the theme font that is 7% narrow for "JUMP" and 18% narrow
# for "DODGE", so the anti-overprint guard below saw less overlap than the
# screen showed: on a seeded Classic run 6 frames in 900 had two visible words
# overlapping by a quarter of a word or more, 39% at worst. The width now comes
# from the font itself, cached per (size, text) - the cue text changes at most a
# few times per hazard, so the per-frame cost stays nil.
var cue_word_ems_cache: Dictionary = {}

func cue_word_ems(cue: Label3D) -> float:
 var key := "%d|%s" % [cue.font_size, cue.text]
 if cue_word_ems_cache.has(key): return cue_word_ems_cache[key]
 var font: Font = cue.font if cue.font != null else ThemeDB.fallback_font
 var ems: float = font.get_string_size(cue.text, HORIZONTAL_ALIGNMENT_LEFT, -1, cue.font_size).x / float(maxi(cue.font_size, 1))
 cue_word_ems_cache[key] = ems
 return ems

func cue_screen_rect(cue: Label3D) -> Rect2:
 # Same em measurement scale_hazard_cue uses, so the box tracks the rendered
 # size of the word rather than its untransformed one.
 if camera == null or not cue.is_inside_tree(): return Rect2()
 var em_world: float = cue.font_size * cue.pixel_size * cue.scale.y
 var center: Vector2 = camera.unproject_position(cue.global_position)
 var top: Vector2 = camera.unproject_position(cue.global_position + Vector3.UP * em_world)
 var em_px: float = center.distance_to(top)
 if em_px <= 0.0: return Rect2()
 var word_w: float = em_px * cue_word_ems(cue)
 var word_h: float = em_px * 1.15
 return Rect2(center - Vector2(word_w * 0.5, word_h * 0.5), Vector2(word_w, word_h))

func deoverlap_hazard_cues():
 var live: Array = []
 for hazard in entities:
  if not is_instance_valid(hazard) or not hazard.has_meta("action_cue") or not hazard.has_meta("lane"): continue
  var cue: Label3D = hazard.get_meta("action_cue")
  if not is_instance_valid(cue): continue
  live.append([hazard.position.z, hazard, cue])
 # Nearest hazard first: the word for the obstacle about to be hit keeps its place.
 live.sort_custom(func(a, b): return a[0] > b[0])
 for i in range(live.size()):
  var near_z: float = live[i][0]
  var near_lane: int = int(live[i][1].get_meta("lane"))
  # C2227: only a word the player can actually see may hide the one behind
  # it. A passed hazard, or one whose cue dropped out of the banner zone,
  # used to keep suppressing the queued word from up to CUE_QUEUE_GAP away.
  if not live[i][2].visible: continue
  for j in range(i + 1, live.size()):
   var behind: Node3D = live[j][1]
   if int(behind.get_meta("lane")) != near_lane: continue
   if near_z - behind.position.z > CUE_QUEUE_GAP: continue
   var behind_cue: Label3D = live[j][2]
   if behind_cue.visible: behind_cue.hide()
 # C2379: whatever the lanes and the distances say, a word that would print on
 # top of a nearer word gives way to it.
 var placed: Array[Rect2] = []
 for i in range(live.size()):
  var cue: Label3D = live[i][2]
  if not cue.visible: continue
  var rect := cue_screen_rect(cue)
  if rect.size.x <= 0.0: continue
  var collides := false
  for other in placed:
   var inter: Rect2 = rect.intersection(other)
   if inter.size.x <= 0.0 or inter.size.y <= 0.0: continue
   var smaller: float = minf(rect.size.x * rect.size.y, other.size.x * other.size.y)
   if smaller > 0.0 and (inter.size.x * inter.size.y) / smaller >= CUE_WORD_OVERLAP:
    collides = true
    break
  if collides: cue.hide()
  else: placed.append(rect)

# C2314: same-lane queues were handled by C2226/C2227 inside 5.2m, but two
# hazards in adjacent lanes project their action words a few pixels apart once
# they are far out - a normal-play frame at 48m showed two JUMP words
# overprinted into one smeared word. C2315 widened it from adjacent lanes to
# any lane. C2316 dropped the requirement that the nearer word also be far:
# a landscape frame showed a SLIDE at 12.5m and a JUMP at 36.5m landing 15px
# apart, so what matters is that the farther word is small and close to
# another word, not how far the nearer one is. The nearest word in a cluster
# keeps full strength; a word past CUE_FAR_DIM_M that has any nearer visible
# word dims, and returns to full strength as it closes.
const CUE_FAR_DIM_M := 25.0
# C2368: the far word used to fade to 40% alpha, which also faded its outline and
# let the road show through the one word a player has to read at a glance. It now
# keeps full opacity and is muted in brightness instead, so the glyph stays solid
# and the outline stays crisp while the word still reads as the quieter one.
const CUE_FAR_MUTE := 0.62

func dim_far_cues():
 var live: Array = []
 for hazard in entities:
  if not is_instance_valid(hazard) or not hazard.has_meta("action_cue"): continue
  var cue: Label3D = hazard.get_meta("action_cue")
  if not is_instance_valid(cue) or not cue.visible: continue
  live.append([hazard.position.z, cue, str(hazard.get_meta("kind", ""))])
 live.sort_custom(func(a, b): return a[0] > b[0])
 for i in range(live.size()):
  var cue: Label3D = live[i][1]
  var dim := false
  if live[i][0] < -CUE_FAR_DIM_M:
   for j in range(i):
    dim = true
    break
  var kind_name: String = str(live[i][2])
  var base: Color = hazard_color(kind_name) if kind_name != "" else cue.modulate
  var want: Color = Color(base.r * CUE_FAR_MUTE, base.g * CUE_FAR_MUTE, base.b * CUE_FAR_MUTE, 1.0) if dim else Color(base.r, base.g, base.b, 1.0)
  if not cue.modulate.is_equal_approx(want): cue.modulate = want

func apply_world(index: int):
 visual_world_index = index
 if world_sun: world_sun.light_energy = 0.85 if index == 0 else 1.7
 visual_light_enabled = options.light
 visual_world_ready = true
 var m = material(Color.WHITE if index >= 0 and index < 4 else COLORS[index] if index >= 0 else Color("77708e"))
 var theme = ["meadow", "sand", "grove", "sea", "comet", "palace"][maxi(index,0)]
 if index >= 0 and index < 4: m.albedo_texture = load("res://assets/textures/ground_" + theme + ".png")
 m.uv1_scale = Vector3(1, 6, 1)
 if index >= 0:
  env_world.environment.background_color = [Color("102619"),Color("1b112b"),Color("2f1c0d"),Color("0c2237"),Color("211021"),Color("28213d")][index]
 else: env_world.environment.background_color = Color("08091c")
 for side in side_planes:
  var sm = material([Color("86a884"),Color("7d7796"),Color("9a8266"),Color("6f96ad"),Color("5c4d78"),Color("8a6f80")][maxi(index,0)] * 0.72)
  sm.albedo_texture = load("res://assets/textures/side_" + theme + ".png") if index >= 0 else load("res://assets/moon.jpg")
  sm.uv1_scale = Vector3(5, 20, 1)
  side.material_override = sm
 if index == -1 or index >= 4:
  m.albedo_texture = load("res://assets/moon.jpg")
  m.uv1_scale = Vector3(2, 24, 1)
 ground.material_override = m
 var fog_color = [Color("1d5c3a"),Color("341a52"),Color("57351a"),Color("174464"),Color("3d1738"),Color("443e7c")][maxi(index,0)]
 ground.material_override = terrain_material(m,fog_color)
 for side in side_planes: side.material_override = terrain_material(side.material_override,fog_color)
 var moon_palettes = [["f2e9ff","ffd9b8","bdeef2"],["e8f0ff","cfd8ec","d6e4f2"],["ffc98a","e8a05e","d9b08a"],["9fb8d4","7f96b4","8fa8c2"],["b98a8a","9c7070","a88080"],["ffe6b0","ffd490","f2d9b8"]]
 for i in range(moons.size()):
  var tint = Color(moon_palettes[maxi(index,0)][i])
  var mm = ShaderMaterial.new()
  mm.shader = load("res://scripts/moon.gdshader")
  mm.set_shader_parameter("lunar_height",load("res://assets/moon-height.png"))
  mm.set_shader_parameter("moon_tint",tint)
  moons[i].material_override = mm
  moons[i].visible = options.stars and running and not paused
  moon_glows[i].modulate = Color(tint.r,tint.g,tint.b,0.18)
 if scenery: scenery.visible = index == 2 and not options.light
 if bridge_rail: bridge_rail.visible = index < 0 and not options.light
 build_level_props(index)
 var environment = env_world.environment
 environment.fog_enabled = true
 environment.fog_mode = Environment.FOG_MODE_DEPTH
 environment.fog_depth_begin = 28.0
 environment.fog_depth_end = 108.0
 environment.fog_depth_curve = 1.4
 environment.fog_density = 1.0
 environment.fog_light_color = [Color("1d5c3a"),Color("341a52"),Color("57351a"),Color("174464"),Color("3d1738"),Color("443e7c")][maxi(index,0)] if index >= 0 else Color("11182e")
 environment.fog_light_energy = 1.0
 environment.fog_sky_affect = 0.0
 # Keep one scene-owned Sky; replacing it before the first rendered frame retains GLES textures.
 var sky = environment.sky
 if sky == null: sky = Sky.new()
 var sky_material = ShaderMaterial.new()
 sky_material.shader = load("res://scripts/sky.gdshader")
 sky_material.set_shader_parameter("camera_forward",-camera.global_basis.z)
 sky_material.set_shader_parameter("camera_up",camera.global_basis.y)
 sky_material.set_shader_parameter("vertical_tangent",tan(deg_to_rad(camera.fov)/2))
 sky_material.set_shader_parameter("sky_gradient",load("res://assets/textures/sky_"+theme+".png"))
 sky.sky_material = sky_material
 environment.sky = sky
 environment.background_mode = Environment.BG_SKY
 sky_stars.visible = options.stars and not options.light
 if meadow_visual: meadow_visual.apply(index)
 if dunes_visual: dunes_visual.apply(index)
 if sea_visual: sea_visual.apply(index)
 if comet_visual: comet_visual.apply(index)
 if grove_visual: grove_visual.apply(index)
 if palace_visual: palace_visual.apply(index)
 # Moon placement depends on the world, so lay them out again on every change.
 layout_moons(get_viewport().get_visible_rect().size)

func terrain_material(source: StandardMaterial3D, fog_color: Color) -> ShaderMaterial:
 var result = ShaderMaterial.new()
 result.shader = load("res://scripts/terrain.gdshader")
 result.set_shader_parameter("terrain_texture",source.albedo_texture)
 result.set_shader_parameter("terrain_tint",source.albedo_color)
 result.set_shader_parameter("uv_scale",Vector2(source.uv1_scale.x,source.uv1_scale.y))
 result.set_shader_parameter("fog_color",fog_color)
 return result

func add_glow(parent: Node3D, tint: Color, pixel_scale: float) -> Sprite3D:
 var glow = Sprite3D.new()
 glow.texture = load("res://assets/textures/sprite_glow.png")
 glow.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 glow.pixel_size = pixel_scale
 glow.modulate = tint
 glow.no_depth_test = false
 glow.shaded = false
 parent.add_child(glow)
 return glow

func build_scenery():
 scenery = Node3D.new()
 add_child(scenery)
 for side in [-1,1]:
  var plane = box(Vector3(24,0.1,150), Vector3(side * 15.7,-0.18,-62), Color("77708e"))
  side_planes.append(plane)
 # C2399as: the sixteen trees keep their own nodes (they wrap one by one) but
 # their sixty-four meshes draw as four multi-meshes, one per mesh kind, with
 # the instances re-read from the tree nodes each frame.
 var tree_nodes: Array = []
 for i in range(16):
  var side = -1 if i % 2 == 0 else 1
  var tree = Node3D.new()
  tree.position = Vector3(side*(6.5+(i%3)*1.8),0,-i*5-10)
  scenery.add_child(tree)
  tree_nodes.append(tree)
 var trunk_mesh := CylinderMesh.new()
 trunk_mesh.top_radius = 0.10
 trunk_mesh.bottom_radius = 0.22
 trunk_mesh.height = 3.2
 var trunk_batch = load("res://scripts/visuals/meadow_batch.gd").new()
 trunk_batch.kind = "scenery_trunk"
 add_child(trunk_batch)
 trunk_batch.setup(trunk_mesh, material(Color("6e4526")), [], Callable())
 trunk_batch.followers = tree_nodes
 trunk_batch.follower_local.append(Transform3D(Basis.IDENTITY, Vector3(0,1.6,0)))
 trunk_batch.multimesh.instance_count = 16
 scenery_batches.append(trunk_batch)
 for j in range(3):
  var foliage := SphereMesh.new()
  foliage.radius = 1.1-j*0.15
  foliage.height = 1.6-j*0.15
  foliage.radial_segments = 9
  foliage.rings = 5
  var canopy_batch = load("res://scripts/visuals/meadow_batch.gd").new()
  canopy_batch.kind = "scenery_canopy"
  add_child(canopy_batch)
  canopy_batch.setup(foliage, material(Color("c27a35") if j%2 == 0 else Color("a96632")), [], Callable())
  canopy_batch.followers = tree_nodes
  canopy_batch.follower_local.append(Transform3D(Basis.IDENTITY, Vector3((j-1)*0.6,3.0+j*0.40,(j%2)*0.4)))
  canopy_batch.multimesh.instance_count = 16
  scenery_batches.append(canopy_batch)
 for b in scenery_batches: b.sync_followers()

# Lantern rails give the open-sky Moonbridge (Classic and Chase) its own sides
# and a sense of speed. They stand outside the track edges, clear of every lane.
func build_bridge_rail():
 bridge_rail = Node3D.new()
 bridge_rail.name = "MoonbridgeRail"
 bridge_rail.visible = false
 add_child(bridge_rail)
 var post = CylinderMesh.new()
 post.top_radius = 0.07
 post.bottom_radius = 0.11
 post.height = 1.6
 post.radial_segments = 8
 post.rings = 1
 var globe = SphereMesh.new()
 globe.radius = 0.24
 globe.height = 0.44
 globe.radial_segments = 16
 globe.rings = 8
 var rail = BoxMesh.new()
 rail.size = Vector3(0.07, 0.07, RAIL_SPAN)
 # One draw per part: the lamps are evenly spaced, so the whole rail scrolls as
 # one node and wraps every span.
 for part in [[post, material(Color("6c5a9c")), Vector3(0, 0.8, 0)], [globe, material(Color("ffd98a"), true), Vector3(0, 1.8, 0)], [rail, material(Color("8a5c9e")), Vector3(0, 0.75, -RAIL_SPAN / 2.0)]]:
  var many = MultiMesh.new()
  many.transform_format = MultiMesh.TRANSFORM_3D
  many.mesh = part[0]
  many.instance_count = 22
  for i in range(22):
   var at = Vector3(-4.5 if i % 2 == 0 else 4.5, 0, 4.0 - (i / 2) * RAIL_SPAN)
   many.set_instance_transform(i, Transform3D(Basis.IDENTITY, at + part[2]))
  var piece = MultiMeshInstance3D.new()
  piece.multimesh = many
  piece.material_override = part[1]
  bridge_rail.add_child(piece)

func crossing_message() -> String:
 return ["The MOON DEW launch pad sends Mochi to the Silver Moon.", "SILVER LANTERN reveals Chang'e's footprints.", "CINNAMON BLOSSOM opens Wu Gang's gate.", "The Tide Pearl calms the storm.\nUse center. Pearl saves at the far end.", "ECLIPSE KEY opens the Palace.\nIt breaks one Guardian light."][level]

func begin_unlock():
 fade_dimmer(0.0, true)
 dimmer.hide()
 clear_encounter()
 pending_advance = false
 running = true
 unlock = true
 unlock_time = 0
 # The beat card already replaced the hit reaction with Idle. Scripted
 # crossings bypass the timer that would let locomotion take over.
 if not playable_sea_exit(): react_t = 0.0
 if mode == "story": story_line = STORY_OUTRO_LINES[level]; story_line_time = 5.0
 # W26 cycle 44: golden burst + chime as the player accepts the level-complete
 # choice and the crossing begins (a burst behind the beat dimmer never read).
 if mode == "story":
  if music_allowed() and not music_player.playing: resume_music()
  # The Tide Pearl calms the storm, so its crossing starts on a gentler note.
  if playable_sea_exit(): sound("star", 0.74, -13.0)
  elif level == 2: sound("star", 1.5, -12.0) # Freeing the firefly rings brighter.
  elif level == 4: sound("piece", 1.07, -12.0) # The key opens the Palace route.
  else: sound("star")
  spawn_burst(player.position + Vector3(0, 1.0, 0), Color("ffd76a"), 16, 3.0, 3.6)
 panel.hide()
 apply_options()
 hud.show()
 pause_button.show()
 for item in entities: item.queue_free()
 entities.clear()
 if gate: gate.queue_free()
 gate = build_crossing_bridge()
 if level == 0:
  MoonDewLight.attach(gate)
  MoonDewLight.update(gate,0.0,reduced_motion())
 if level == 2: blossom_gate.build(gate)
 message.text = crossing_message()
 speed = 7 if level == 3 else 12
 if level == 3:
  # Two existing hazard forms, separate lanes; center stays continuously clear.
  for spec in [["low",0,-18.0],["beam",2,-28.0]]:
   var kind: String = spec[0]
   var size = Vector3(1.4,0.8,1.2) if kind == "low" else Vector3(1.4,0.4,1.2)
   var hazard = box(size,Vector3(LANES[spec[1]],0.4 if kind == "low" else 1.65,spec[2]),hazard_color(kind))
   decorate_hazard(hazard,kind)
   hazard.set_meta("kind",kind)
   hazard.set_meta("lane",spec[1])
   add_cue(hazard,kind)
   entities.append(hazard)
  for hazard in entities: hazard.set_meta("calm", true)
  refresh_hazard_cues()
 if level == 1:
  for i in range(14):
   var foot = box(Vector3(0.16, 0.02, 0.3), Vector3(0.2 if i%2 else -0.2, 0.04, -i * 2 - 2), Color("ffeebb"))
   lantern_footprints.build(foot)
   footprints.append(foot)

func build_crossing_bridge() -> Node3D:
 var bridge=Node3D.new();bridge.name="MoonBridgeCrossing";add_child(bridge)
 bridge.set_meta("scenic_bridge",true)
 var st=SurfaceTool.new();st.begin(Mesh.PRIMITIVE_TRIANGLES)
 # Original temporary side rails: all geometry stays outside the playable lanes.
 for side in [-1.0,1.0]:
  for spec in [[Vector3(0.14,0.14,105),Vector3(side*3.8,0.18,-42)], [Vector3(0.11,0.11,105),Vector3(side*3.8,1.05,-42)]]:
   var mesh=BoxMesh.new();mesh.size=spec[0];st.append_from(mesh,0,Transform3D(Basis.IDENTITY,spec[1]))
  for i in range(18):
   var mesh=BoxMesh.new();mesh.size=Vector3(0.12,0.9,0.12)
   st.append_from(mesh,0,Transform3D(Basis.IDENTITY,Vector3(side*3.8,0.61,8.0-float(i)*6.0)))
 var rails=MeshInstance3D.new();rails.mesh=st.commit();rails.material_override=material(Color("8bc7c7"),true);bridge.add_child(rails)
 return bridge

func update_landing_shadow():
 if is_instance_valid(player_shadow):
  player_shadow.position = Vector3(player.position.x, 0.015, player.position.z)
  player_shadow.visible = player.visible
  var shadow_spread: float = clampf(1.0 - height * 0.22, 0.5, 1.0)
  player_shadow.scale = Vector3(shadow_spread, 1.0, shadow_spread)
  player_shadow.material_override.albedo_color.a = 0.3 * clampf(1.0 - height * 0.3, 0.35, 1.0)

func update_unlock(dt: float):
 if not unlock or not running or paused: return
 unlock_time += dt
 # W26 cycle 78: celebration motes drift up around the crossing.
 unlock_mote_t += dt
 if unlock_mote_t >= 0.16:
  unlock_mote_t = 0.0
  spawn_burst(player.position + Vector3(randf_range(-2.4, 2.4), randf_range(0.2, 1.2), randf_range(-4.0, 1.0)), Color("ffd76a"), 3, 0.7, 1.4)
 if level == 0: MoonDewLight.update(gate,unlock_time,reduced_motion())
 if level == 2: blossom_gate.update(gate,unlock_time,reduced_motion())
 if level == 0 and unlock_time > 1.4 and unlock_time - dt <= 1.4:
  velocity = 13
  sound("jump", 1.1, -15.0)
  # W26 cycle 713: the launch-pad hop went straight to the air pose - open
  # it with the takeoff clip like an ordinary jump (c709).
  if feel_allowed(): takeoff_t = 0.3; play_animation("Jump")
 if not playable_sea_exit():
  # The crossing returns from _process early, so the one-shot clip timers
  # decay here while the scripted hop runs.
  if takeoff_t > 0.0: takeoff_t = maxf(0.0, takeoff_t - dt)
  if land_t > 0.0: land_t = maxf(0.0, land_t - dt)
  var was_rising: bool = velocity > 0.0
  velocity -= 19 * dt
  if level == 0 and was_rising and velocity <= 0.0 and height > 0.3:
   sound("star", 1.75, -30.0) # The scripted hop shares the ordinary jump crest cue.
  var feet_were_off_track: bool = height > 0.0
  height = maxf(0, height + velocity * dt)
  # W26 cycle 713: the scripted touchdown meets the ground with the landing
  # clip like an ordinary jump (c710).
  if feet_were_off_track and height == 0: play_landing_cue(-velocity); if feel_allowed(): land_t = 0.2; play_animation("Jump_Land")
  player.position.y = height
  update_landing_shadow()
  if react_t <= 0.0 and takeoff_t <= 0.0 and land_t <= 0.0: play_animation("Jump_Idle" if height > 0.1 else "Run")
 for foot in footprints:
  foot.position.z += speed * dt
 update_hud()
 if unlock_time >= 5:
  if gate: gate.queue_free(); gate = null
  for foot in footprints: foot.queue_free()
  footprints.clear()
  record_story_attempt("level complete")
  pieces.append(PIECES[level])
  sound("piece", 1.26 if pieces.size() == PIECES.size() else 1.0) # All bridge pieces found.
  spawn_burst(player.position + Vector3(0, 1.0, 0), Color("ffaa00"), 14, 3.2, 3.6)
  if feel_allowed(): shake = 0.2
  level += 1
  save_checkpoint()
  start_level(false) # Keep the bridge-piece chime clear at the chapter handoff.

# W26 cycle 117: endless history rows stored no outcome - RECENT RUNS showed
# what happened numerically but never why the run ended (story rows have
# outcomes). The finish reason now rides along and displays like story's.
func record_endless_attempt(outcome := ""):
 if campaign_run_recorded: return
 campaign_run_recorded = true
 var record: Dictionary = stats.get(mode, {"best": 0, "distance": 0, "treats": 0, "seconds": 0, "runs": 0})
 record.best = maxi(int(record.best), int(score))
 record.distance = maxi(int(record.distance), int(distance))
 record.treats = maxi(int(record.treats), collected)
 record.seconds = maxi(int(record.seconds), int(elapsed))
 record.runs = int(record.runs) + 1
 # W26 cycle 178: mission attempts were counted but completions were not -
 # the quest's pass/fail is its point. Count calmed-guardian finishes
 # (display only; mirrors c173's story reunion count).
 if mode == "mission" and boss_hp <= 0:
  record.completions = int(record.get("completions",0)) + 1
  # C2196: a Mission clear had no time to beat - name the fastest clear.
  if mission_fastest_record <= 0 or int(elapsed) < mission_fastest_record:
   mission_new_fastest = true
   # C2253: the live record was only read at load, so a new fastest clear left
   # the pause card naming the old time for the rest of the session.
   mission_prior_fastest = mission_fastest_record
   record.fastest = int(elapsed)
   mission_fastest_record = int(elapsed)
 # W26 cycle 179: the gold goal is the endless modes' run objective - count
 # how often it is met, not only the best numbers (mirrors c173/c178).
 if run_goal and mode in ["easy","normal","hard","chase"]:
  record.golds = int(record.get("golds",0)) + 1
 # C2195: keep the run's best near-miss streak as the mode's record to chase.
 if mode in ["easy","normal","hard","chase"]:
  record.near_best = maxi(int(record.get("near_best",0)), best_near_miss_streak)
 # C2200: the time a run took to meet the gold goal is a record to beat.
 if mode in ["easy","normal","hard","chase"] and gold_at >= 0.0:
  var gold_secs := int(gold_at)
  var prior_gold := int(record.get("gold_fastest", 0))
  if prior_gold <= 0 or gold_secs < prior_gold: record.gold_fastest = gold_secs
 # C2197: a Chase run that survived a close Shadow is a skill record - the
 # catch itself does not count, and the readout only matters inside 14m.
 if mode == "chase" and not shadow_caught_this_run and closest_shadow_gap <= 14.0:
  var survived := shadow_gap_readout(closest_shadow_gap)
  if shadow_best_record <= 0.0 or survived < shadow_best_record:
   record.closest = survived
 stats[mode] = record
 add_run_totals()
 var row = {"mode":mode,"score":int(score),"distance":int(distance),"treats":collected,"seconds":int(elapsed),"completed_at":Time.get_datetime_string_from_system()}
 # C2202: a gold run was counted but never named in the history it appears in.
 if run_goal and mode in ["easy","normal","hard","chase"]: row["gold"] = true
 if outcome != "": row["outcome"] = outcome
 history.push_front(row)
 history = history.slice(0,HISTORY_LIMIT)
 save_stats()

func format_result_number(value: int) -> String:
 var digits := str(value)
 var end := digits.length()
 var start := 1 if value < 0 else 0
 while end - start > 3:
  end -= 3
  digits = digits.insert(end, ",")
 return digits

func format_run_result(args: Array) -> String:
 var points := int(args[1])
 var treats := int(args[3])
 # Keep hours and minutes (or minutes and seconds) together when the row wraps.
 var duration := str(args[4]).replace(" ", "\u00a0")
 # C1967: the card's own breakdown two lines below says "Distance: 16 pts", and
 # the chip says pts too - the headline spelled it out, so one card used both.
 return "%s\n%s\u00a0%s / %sm / %s\u00a0%s / %s\n%s\n%s" % [args[0], format_result_number(points), "pt" if points == 1 else "pts", format_result_number(int(args[2])), format_result_number(treats), "treat" if treats == 1 else "treats", duration, args[5], args[6]]

func finish_run(reason: String, title_override: String = "", history_outcome: String = ""):
 rest_shadow_creep()
 # C2015: the results card replaces the live HUD - a spark still flying to the
 # chip landed on the card's text instead.
 clear_pickup_sparks()
 settle_world_on_run_end()
 var previous_distance := int(stats.get(mode, {}).get("distance", 0))
 # C2024: read the previous run of this mode before this run is recorded, so
 # the card can say how the two compare.
 var previous_run_score := last_run_score_for_mode()
 var daily_replay_hit: bool = mode == "daily" and title_override.is_empty() and str(stats.get("daily_last_date", "")) == daily_date()
 var outcome := reason if history_outcome.is_empty() else history_outcome
 # Keep the replay flag with the attempt, even after another day begins.
 if daily_replay_hit and history_outcome.is_empty(): outcome = DAILY_REPLAY_HIT_PREFIX + reason
 if title_override == "CAUGHT": shadow_caught_this_run = true
 record_endless_attempt(outcome)
 var record: Dictionary = stats.get(mode,{"best":0})
 var is_new_best = run_best_at_start > 0 and int(score) > run_best_at_start
 # W26 cycle 103: a run that lands just short of the best read the same flat
 # "Best N" as any other - name how close it came (within 10%).
 var best_suffix = " (NEW BEST)" if is_new_best else ""
 # W26 cycle 119: a first-ever run ended with a bare "Best N" - the NEW BEST
 # tag intentionally skips first runs (c20), so name the first record.
 # C2399ex2: these three suffixes used " - " while the distance record on the
 # same card reads "Best distance 640m · 128m short", so two record lines one
 # under the other used two different separators. One style now, the " · " the
 # picker, the pause card and every other row use. Display only.
 if not is_new_best and run_best_at_start <= 0 and int(score) > 0:
  best_suffix = " · first record!"
 var score_shortfall := int(run_best_at_start) - int(score)
 if score_shortfall == 0 and int(run_best_at_start) > 0:
  best_suffix = " · matched!"
 if score_shortfall > 0 and score_shortfall * 10 <= int(run_best_at_start):
  best_suffix = " · %s %s short!" % [format_result_number(score_shortfall), "point" if score_shortfall == 1 else "points"]
 # W26 cycle 159: a mission that ends with the Guardian alive still read
 # "RUN COMPLETE" - name the failure as plainly as the success. Display only.
 var beat_title = "RUN COMPLETE"
 # C2399ax: an endless or daily run ends on a single hit, so its card read
 # "<MODE> RUN COMPLETE" over the line "A hit ended the run." - the title
 # claimed a finished run over a failure. Chase and Mission already name
 # their endings (CAUGHT, MISSION FAILED); these four now say RUN OVER.
 if mode in ["easy", "normal", "hard", "chase"]: beat_title = "%s RUN OVER" % display_mode(mode)
 if mode == "mission": beat_title = "MISSION COMPLETE" if boss_hp <= 0 else "MISSION FAILED"
 if not title_override.is_empty(): beat_title = title_override
 # Name the distance record after the live HUD disappears, without
 # adding a line to the compact results card.
 if title_override.is_empty() and mode in ["easy", "normal", "hard", "chase"] and previous_distance > 0 and int(distance) > previous_distance:
  beat_title = ("%s SCORE + DISTANCE RECORDS" if is_new_best else "%s DISTANCE RECORD") % display_mode(mode)
 # C1862: the results best line was the last place a score appeared without its
 # unit ("Best 320 · first record!"); the HUD and the pause card say pts.
 var best_unit := " pt" if int(record.best) == 1 else " pts"
 var result_note := "Best %s%s%s" % [format_result_number(int(record.best)), best_unit, best_suffix]
 if int(record.best) <= 0: result_note = "No best score yet."
 # C2254: a defeat in the Guardian fight named the hazard and the totals but
 # never how far into the fight it ended, so a player deciding whether to retry
 # could not see how close the Guardian was to falling.
 if (mode == "mission" and mission_phase == 2 and boss_hp > 0) or (mode == "story" and level == 5 and not finale and boss_hp > 0):
  result_note += "\nGuardian: %d of %d lights left." % [boss_hp, guardian_max_hp()]
 # C2255: a defeat on a timed chapter named the hazard but not how much of the
 # chapter the player survived, which is the only progress those levels have.
 if mode == "story" and level in [1, 2, 3, 4] and not unlock and elapsed < STORY_DURATIONS[level]:
  var chapter_secs := int(STORY_DURATIONS[level])
  result_note += "\nSurvived %ds of %ds." % [mini(chapter_secs, int(elapsed)), chapter_secs]
 # C2256: the Meadow's only progress is its dew, and a defeat there named the
 # hazard but not how many drops the run had gathered.
 if mode == "story" and level == 0 and not unlock and dew < MEADOW_DEW_GOAL:
  result_note += "\nDew: %d of %d collected." % [mini(dew, MEADOW_DEW_GOAL), MEADOW_DEW_GOAL]
 # C2257: a Mission defeat before the Guardian wakes named the hazard and the
 # totals but not which of the three phases the run reached.
 if mode == "mission" and mission_phase < 2:
  result_note += "\nReached: %s." % ["Mochi gathering", "Frost Crossing"][clampi(mission_phase, 0, 1)]
 # C2276: C2275 gave the Story clear card a "No hits taken." line; a Mission
 # clear could still be flawless and say nothing about it. Same fact, same
 # wording, on the card that ends the run.
 if mode == "mission" and boss_hp <= 0 and run_hits == 0:
  result_note += "\nNo hits taken."
 # C2280: Story and Mission clears say "No hits taken."; a Chase run that ends
 # on the Shadow without a hazard ever landing deserves the same line.
 if mode == "chase" and run_hits == 0:
  result_note += "\nNo hits taken."
 # C2279: a Mission clear runs through the Starlight bonus round, and the card
 # that ends the run never said how many stars it caught - only the exit prompt
 # and the reunion card did.
 if mode == "mission" and boss_hp <= 0 and finale_stars > 0:
  result_note += "\nStarlight: %d %s · +%s pts" % [finale_stars, "star" if finale_stars == 1 else "stars", format_result_number(starlight_points())]
 # W26 cycle 182: a run that met the 250m + 10 treats gold goal ended with
 # the same results note as any other - the mid-run unlock message is long
 # gone by then. Name the achievement on the results screen too.
 if run_goal:
  result_note = "Gold goal met! " + result_note
  # C2036: the gold goal is the endless modes' objective, but the card that
  # celebrates it never named how many times the mode has met it - the count
  # only lived in the picker and the records block.
  if mode in ["easy", "normal", "hard", "chase"] and int(record.get("golds", 0)) > 0:
   result_note += "\nGold runs: %s" % format_result_number(int(record.get("golds", 0)))
 elif mode in ["easy", "normal", "hard", "chase"]:
  # If one leg is done, name the remaining requirement without hiding the best.
  if distance >= 250.0 and collected < 10:
   var missing := 10 - int(collected)
   result_note += "\nGold: %d %s short" % [missing, "treat" if missing == 1 else "treats"]
  elif collected >= 10 and distance < 250.0:
   result_note += "\nGold: %dm short" % (250 - int(distance))
  elif distance >= 225.0 and distance < 250.0 and collected >= 8 and collected < 10:
   var missing := 10 - int(collected)
   result_note += "\nGold: %dm and %d %s short" % [250 - int(distance), missing, "treat" if missing == 1 else "treats"]
  elif not gold_unlocked and int(record.get("runs", 0)) == 1:
   # A first run that ended early did not show what its Gold tracker was for.
   result_note += "\nUnlock Gold: 250m + 10 treats in one run."
 if mode == "daily":
  var remaining := DAILY_GOAL - int(distance)
  var current_route: bool = rng.seed == daily_seed()
  var can_extend_streak := false
  if not title_override.is_empty():
   result_note = "New Daily best score!" if is_new_best else "Ritual goal reached: %dm" % DAILY_GOAL
   if title_override in ["DAILY RITUAL CLEARED", "DAILY REPLAY COMPLETE"] and run_best_at_start <= 0 and int(score) > 0:
    result_note = "First Daily score!"
   elif title_override == "DAILY REPLAY COMPLETE" and int(record.best) <= 0 and int(score) <= 0:
    result_note = "Replay to set your first score."
   elif title_override == "DAILY REPLAY COMPLETE" and not is_new_best:
    var best_label := "Matched Daily best" if score_shortfall == 0 and run_best_at_start > 0 else "Daily best"
    result_note = "%s: %s pts" % [best_label, format_result_number(int(record.best))]
    if score_shortfall > 0 and int(score) > 0:
     result_note = "Daily best %s · %s %s shy" % [format_result_number(int(record.best)), format_result_number(score_shortfall), "pt" if score_shortfall == 1 else "pts"]
  else:
   # W26 cycle 161: crashing on a same-day replay read "Nm short of the
   # ritual goal" though the goal is already cleared - name the replay.
   if daily_replay_hit:
    # W26 cycle 196: a same-day replay is a run against your own mark -
    # say when it beats the day's best score.
    beat_title = "DAILY REPLAY ENDED"
    result_note = "Clear still counts · New Daily best!" if is_new_best else "Today's clear still counts."
    if run_best_at_start <= 0 and int(score) > 0:
     result_note = "Clear kept · First Daily score!"
    elif int(record.best) <= 0 and int(score) <= 0:
     result_note = "Clear kept · Replay to set a score."
    elif not is_new_best and int(record.best) > 0:
     result_note = "Clear kept · Best matched" if score_shortfall == 0 and run_best_at_start > 0 else "Clear kept · Best: %s pts" % format_result_number(int(record.best))
     if score_shortfall > 0 and int(score) > 0:
      result_note = "Clear kept · %s %s shy of best" % [format_result_number(score_shortfall), "pt" if score_shortfall == 1 else "pts"]
   else:
    beat_title = "DAILY NOT CLEARED"
    result_note = "%dm short of the ritual goal" % remaining if remaining > 0 else "Ritual not cleared"
    var active_streak := int(stats.get("daily_streak", 0))
    var last_clear := str(stats.get("daily_last_date", ""))
    var yesterday := date_days_ago(1)
    if remaining > 0 and not current_route:
     result_note = "Prior route · %dm short of today's clear" % remaining
    elif remaining > 0 and last_clear == yesterday and active_streak > 0:
     result_note = "%dm short of streak day %s" % [remaining, format_result_number(active_streak + 1)]
     can_extend_streak = true
    elif remaining > 0 and active_streak > 0 and not last_clear.is_empty() and last_clear < yesterday:
     result_note = "%dm short of streak day 1" % remaining
    elif remaining > 0 and last_clear.is_empty() and active_streak == 0:
     result_note = "%dm short of your first Daily clear" % remaining
    if is_new_best: result_note += "\nNew Daily best score!"
    elif run_best_at_start <= 0 and int(score) > 0: result_note += "\nFirst Daily score!"
    elif run_best_at_start > 0 and score_shortfall == 0: result_note += "\nMatched Daily best!"
    elif score_shortfall > 0 and score_shortfall * 10 <= run_best_at_start: result_note += "\n%s %s shy of Daily best" % [format_result_number(score_shortfall), "pt" if score_shortfall == 1 else "pts"]
   if current_route:
    if beat_title == "DAILY REPLAY ENDED" and remaining > 0 and remaining <= 25:
     result_note += "\n%dm short of finish · Same route today" % remaining
    elif can_extend_streak:
     # C2088: the keep line said "your streak" without the number the card had
     # just named a day of, so the length of the streak stayed invisible.
     result_note += "\nSame route · Keep your %d-day streak." % int(stats.get("daily_streak", 0))
    else:
     result_note += "\nSame route for another %s." % daily_route_eta()
  if not current_route:
   if beat_title == "DAILY REPLAY ENDED" and remaining > 0 and remaining <= 25:
    result_note += "\n%dm short of finish · New route next" % remaining
   else:
    result_note += "\nNext run uses today's new route."
 # C1841: Chase is won by surviving, so the card names the distance record the
 # run fell short of - the score best above it is a different measure.
 # C1850: Chase names the distance record it fell short of (c1841); the
 # endless modes mark the same record with a gold tape in the HUD and then
 # never name it once the run ends.
 # C2080: the card names how short every other goal was (streak, gold, first
 # clear) but the distance record only stated the record - add the gap.
 if mode in ["easy", "normal", "hard", "chase"] and previous_distance > 0 and int(distance) < previous_distance:
  result_note += "\nBest distance %sm · %sm short" % [format_result_number(previous_distance), format_result_number(previous_distance - int(distance))]
 # C2278: the card listed records and goals but never the power-ups the run
 # leaned on, though every pickup is a visible moment in the run.
 if mode in ["easy", "normal", "hard", "chase"] and shield_saves > 0:
  result_note += "\nShield saved you %d %s" % [shield_saves, "time" if shield_saves == 1 else "times"]
 if mode in ["easy", "normal", "hard", "chase"] and (magnets_taken > 0 or shields_taken > 0):
  var power_bits := PackedStringArray()
  if magnets_taken > 0: power_bits.append("%d %s" % [magnets_taken, "magnet" if magnets_taken == 1 else "magnets"])
  if shields_taken > 0: power_bits.append("%d %s" % [shields_taken, "shield" if shields_taken == 1 else "shields"])
  result_note += "\nPicked up " + " · ".join(power_bits)
 # C2277: the endless modes call out TOP SPEED and FASTER mid-run, then the card
 # that ends the run never said what speed the run reached.
 if mode in ["easy", "normal", "hard"] and top_speed_reached >= run_base_speed + 2.0:
  result_note += "\nTop speed: %d m/s" % int(round(top_speed_reached))
 elif mode in ["easy", "normal", "hard", "chase"] and previous_distance > 0 and int(distance) == previous_distance:
  result_note += "\nMatched best distance: %sm" % format_result_number(previous_distance)
 elif mode == "chase" and title_override == "CAUGHT" and previous_distance > 0 and int(distance) > previous_distance:
  # Keep the cause of the finish in the title without losing the record.
  result_note += "\nNew distance record: %sm" % format_result_number(int(distance))
 # C1824: name how often a treat pulled the run back out of TOO CLOSE.
 # C1819: a Chase run that ended on a hazard never said how close the Shadow
 # came - the gap only lived in the live HUD. Name the run's closest gap, but
 # not on a catch (that card already says the Shadow reached you).
 # C1872: the two facts share one line so a dense Chase card stays shorter.
 if mode == "chase":
  var shadow_bits := PackedStringArray()
  if title_override != "CAUGHT" and closest_shadow_gap <= 14.0:
   shadow_bits.append("Closest Shadow %.1fm" % shadow_gap_readout(closest_shadow_gap))
  if shadow_reliefs > 0:
   shadow_bits.append("breathing room earned %d %s" % [shadow_reliefs, "time" if shadow_reliefs == 1 else "times"])
  if not shadow_bits.is_empty():
   # C2399u: on a CAUGHT card the breathing-room bit stands alone, and a
   # line that began "breathing room earned 1 time" read as an unfinished
   # sentence. Capitalize whichever bit starts the line; a line that starts
   # with "Closest Shadow" is unchanged.
   var shadow_line := " · ".join(shadow_bits)
   result_note += "\n" + shadow_line.substr(0, 1).to_upper() + shadow_line.substr(1)
 # W26 cycle 1806: a x3 callout flashes for a second and is gone - keep the
 # run's best near-miss streak on the results card (display only).
 if best_near_miss_streak >= 2 and mode in ["easy", "normal", "hard", "chase"]:
  result_note += "\nNear misses %d · best streak x%d" % [near_miss_total, best_near_miss_streak]
  if best_near_miss_streak > best_near_miss_record: result_note += " · best yet"
 # C1818: close dodges spaced more than four seconds apart never build a
 # streak, so the card above stayed silent about them even when the run was
 # full of them. Name the count on its own when there was no streak.
 elif near_miss_total > 0 and mode in ["easy", "normal", "hard", "chase"]:
  result_note += "\nNear misses %d" % near_miss_total
 # C2024: the pause card names the gap to the previous run; the card that ends
 # the run should say the same thing, in the same words.
 # C2028: a previous run that is also the saved best is already named by the
 # best line above - do not repeat it.
 if previous_run_score > 0 and previous_run_score != int(run_best_at_start) and mode in ["easy", "normal", "hard", "chase", "daily"]:
  var run_gap := int(score) - previous_run_score
  if run_gap > 0: result_note += "\n%s %s over your last run" % [format_result_number(run_gap), "pt" if run_gap == 1 else "pts"]
  elif run_gap < 0: result_note += "\n%s %s under your last run" % [format_result_number(-run_gap), "pt" if -run_gap == 1 else "pts"]
  else: result_note += "\nMatched your last run"
 var duration := format_hud_elapsed(int(elapsed))
 var beat_args = [reason, int(score), int(distance), collected, duration, result_note, score_breakdown()]
 # W26 cycle 84: the points number counts up to the final score on the beat
 # screen (set up after show_beat, which cancels any older count).
 var count_up = feel_allowed() and int(score) > 0
 if count_up:
  # The first paint must match the start of the count, not mix zero
  # points with the final distance, time and score breakdown.
  beat_args = [reason, 0, 0, 0, format_hud_elapsed(0), result_note, format_breakdown_parts([0, 0, 0, 0, 0, 0])]
 # W26 cycle 160: the results retry button names its mode, matching RETRY
 # CHECKPOINT / RETRY DAILY - mission and chase no longer read as a generic run.
 var retry_label := "RETRY %s" % display_mode(mode) if mode in ["easy", "normal", "hard", "mission", "chase"] else "RETRY RUN"
 if mode == "mission" and boss_hp <= 0: retry_label = "REPLAY MISSION"
 if mode == "daily":
  if str(stats.get("daily_last_date", "")) == daily_date(): retry_label = "REPLAY DAILY"
  else: retry_label = "RETRY DAILY" if rng.seed == daily_seed() else "START TODAY'S DAILY"
 show_beat(beat_title, format_run_result(beat_args), retry_label)
 if count_up:
  beat_countup_target = int(score)
  beat_countup_t = 0.0
  beat_countup_dist_target = int(distance)
  beat_countup_treats_target = collected
  beat_countup_title = beat_title
  beat_countup_args = beat_args
  beat_countup_parts = score_breakdown_parts()
  beat_countup_time_target = int(elapsed)
  # W26 cycle 729: a 9000-point run counted 0-to-final in the same 1s as a
  # 200-point run - the digits spun unreadably. Big scores earn a longer
  # crescendo: 1s up to 500 points, stretching to 2s at 5000+.
  beat_countup_dur = 1.0 + minf(maxi(int(score) - 500, 0) / 4500.0, 1.0)
 # W26 cycle 58: a run that ends on a new best gets a gold flash over the
 # beat screen (overlay reads through the dimmer, unlike world bursts).
 if is_new_best and feel_allowed(): flash_gold_beat()
 # C1959: update_hud only runs while a run is live (main.gd:3961), so the chip kept
 # its pre-run best line - "First run - set a record!" or "12 pts to beat best" -
 # above a card that already named the new record. In the endless modes that line is
 # the chip's last row, so replace just that row from the saved record; nothing else
 # on the results screen is touched (an earlier attempt that re-ran update_hud here
 # disturbed the settled daily state and was reverted).
 if mode in ["easy", "normal", "hard", "chase"] and hud.text.contains("\n"):
  var chip_rows := hud.text.split("\n")
  # Chase prints its shadow gap below the best line, so its best row is the one
  # above; the other endless modes end on the best line itself.
  var best_index: int = chip_rows.size() - 1
  if mode == "chase" and str(chip_rows[best_index]).begins_with("Shadow "): best_index -= 1
  var last_row := str(chip_rows[best_index])
  var is_best_row: bool = last_row.begins_with("First run") or last_row.begins_with("Best ") or last_row.begins_with("Score record") or last_row.begins_with("Score + distance") or last_row.begins_with("Distance record") or last_row.contains("to beat best")
  if is_best_row:
   var settled_best := "First run - set a record!"
   var best_pts := int(stats.get(mode, {}).get("best", 0))
   var best_m := int(stats.get(mode, {}).get("distance", 0))
   if best_pts > 0 and best_m > 0: settled_best = "Best %s pts - %sm" % [format_result_number(best_pts), format_result_number(best_m)]
   elif best_pts > 0: settled_best = "Best %s pts" % format_result_number(best_pts)
   elif best_m > 0: settled_best = "Best %sm" % format_result_number(best_m)
   chip_rows[best_index] = settled_best
   hud.text = "\n".join(chip_rows)
 mode_select.show()

# W26 cycle 92: the gold beat-screen flash, shared by the new-best moment
# (c58) and the daily ritual clear.
func flash_gold_beat():
 if gold_flash == null:
  gold_flash = ColorRect.new()
  gold_flash.color = Color(1.0, 0.85, 0.4, 0.0)
  gold_flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
  gold_flash.set_anchors_preset(Control.PRESET_FULL_RECT)
  overlay_root.add_child(gold_flash)
  # Let the gold tint show through the dimmer but leave card text untouched.
  overlay_root.move_child(gold_flash, dimmer.get_index() + 1)
 gold_flash_t = 0.6
 gold_flash.visible = true

# W20: one in-run flash the first time this run passes the stored mode best.
# Skipped when there is no prior best (run_best_at_start == 0) so a first-ever
# run does not flash from its first point.
func check_new_best() -> bool:
 if new_best_announced or run_best_at_start <= 0 or not running: return false
 # Compare the same whole points the HUD and results report.
 if int(score) > run_best_at_start:
  new_best_announced = true
  pickup_feedback = "NEW BEST!"
  pickup_feedback_time = 1.6
  # W26 cycle 18: celebrate a new best with a mint burst and chime, not just
  # the status line (burst is feel-gated inside spawn_burst).
  sound("star")
  spawn_burst(player.position + Vector3(0, 1.1, 0), Color("8affd8"), 12, 2.6, 3.2)
  return true
 return false

func add_run_totals():
 # C2045: the totals block said "since the game update" - a date the player
 # cannot check. Record the first day this browser tracked a run and name it.
 if totals_scope == "Tracked from this engine update" and not totals.has("since") and totals.runs == 0 and totals.distance == 0 and totals.treats == 0 and totals.seconds == 0:
  totals["since"] = daily_date()
 totals.runs += 1
 totals.distance += int(distance)
 totals.treats += collected
 totals.seconds += int(elapsed)

func import_legacy_totals(data: Dictionary):
 var previous = data.get("totals")
 if not previous is Dictionary: return
 for pair in [["runs","runs"],["distance","distance"],["orbs","treats"]]:
  var n = previous.get(pair[0])
  if (n is float or n is int) and n >= 0 and n < 1e14: totals[pair[1]] = int(n)
 totals_scope = "Legacy totals + new engine attempts"

func starlight_points() -> int:
 return finale_stars * 10

func score_breakdown_parts() -> Array:
 var starlight := starlight_points()
 var travel = maxi(0,int(score)-collected*50-chain_bonus-jump_bonus-risk_bonus-starlight)
 return [travel, collected * 50, chain_bonus, jump_bonus, risk_bonus, starlight]

func format_breakdown_parts(parts: Array) -> String:
 var travel_points := int(parts[0])
 # C2399at: the card already shows the distance in metres one line above, so
 # "Distance: 126 pts" read as if the run had been 126m. Name the points source.
 var base := "%s %s distance · %s pts treats" % [format_result_number(travel_points), "pt" if travel_points == 1 else "pts", format_result_number(int(parts[1]))]
 var bonuses := PackedStringArray()
 if parts[2] > 0: bonuses.append("+%s chain" % format_result_number(int(parts[2])))
 if parts[3] > 0: bonuses.append("+%s jump" % format_result_number(int(parts[3])))
 if parts[4] > 0: bonuses.append("+%s near miss" % format_result_number(int(parts[4])))
 if parts[5] > 0: bonuses.append("+%s starlight" % format_result_number(int(parts[5])))
 # Each amount stays with its source, including multiword sources.
 for i in range(bonuses.size()): bonuses[i] = bonuses[i].replace(" ", "\u00a0")
 return base if bonuses.is_empty() else base + "\n" + " · ".join(bonuses)

func score_breakdown() -> String:
 # W26 cycle 693: starlight catches were tallied on the mission results
 # message (c692) but their points hid inside "distance" here. Name them
 # like the chain/jump/near-miss bonuses so the breakdown adds up.
 return format_breakdown_parts(score_breakdown_parts())

func show_stats():
 open_stats()

func save_stats():
 browser_backup("stats",{"records":stats,"history":history,"totals":totals,"totals_scope":totals_scope})
 report_save("stats", save_file_text("user://stats.json",JSON.stringify({"records":stats,"history":history,"totals":totals,"totals_scope":totals_scope})))
 refresh_mode_bests()

func fit_story_mode_caption() -> void:
 if mode_select.selected != 0 or level <= 0 or level >= LEVEL_NAMES.size() or not mode_select.is_visible_in_tree(): return
 var full := mode_select.get_item_text(0)
 var font := mode_select.get_theme_font("font")
 var font_size := mode_select.get_theme_font_size("font_size")
 var chrome := mode_select.get_theme_stylebox("normal").get_minimum_size().x
 chrome += mode_select.get_theme_icon("arrow").get_width() + mode_select.get_theme_constant("arrow_margin")
 # Keep the chapter name in the expanded list and menu preview. When it
 # would crop the piece count on the closed button, show both counts instead.
 var fitted := full
 if font.get_string_size(full, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x + chrome > mode_select.size.x:
  fitted = "STORY · Lv %d/%d · %d/%d pieces" % [level + 1, LEVEL_NAMES.size(), pieces.size(), PIECES.size()]
 if mode_select.text != fitted: mode_select.text = fitted

# W26 cycle 75: the mode picker shows each mode's stored best, so a glance
# says where the next record hunt is.
func refresh_mode_bests():
 if mode_select == null: return
 # C2399ew: this is the one list where every row shows at once, and it mixed
 # " - " on the plain rows with " · " on the rows that carry a count, so a
 # single glance read "CHILL - best 900 pts" under "CLASSIC · best 4,200 pts ·
 # 1 gold run" and "DAILY - done today - 3 day streak" put two dashes in one
 # line. One separator everywhere now, the " · " the pause, results and clear
 # cards already use. Display only; widths are unchanged.
 var base = ["STORY · Moon Bridge", "CHILL", "CLASSIC", "RUSH", "CHASE", "MISSION", "DAILY"]
 for i in range(base.size()):
  var rec = stats.get(mode_names[i], {})
  var best = int(rec.get("best", 0)) if rec is Dictionary else 0
  var best_m = int(rec.get("distance", 0)) if rec is Dictionary else 0
  var label = base[i] if best <= 0 else "%s · best %s pts" % [base[i], format_result_number(best)]
  # C2027: a mode whose record is a distance showed no record at all - Chase
  # ends when the Shadow catches you, so its 820m best never appeared here.
  if best <= 0 and best_m > 0: label = "%s · best %sm" % [base[i], format_result_number(best_m)]
  # C2030: with no record yet the picker said only the mode's name, so a new
  # player had no way to tell which of Chill, Classic or Rush is faster.
  if best <= 0 and best_m <= 0 and mode_names[i] in ["easy", "normal", "hard"]:
   label = "%s · %s" % [base[i], {"easy": "gentle", "normal": "standard", "hard": "fast"}[mode_names[i]]]
  # C2034: Chase and Mission had no such hint, so a player who had never
  # played them saw a bare name. Name what each asks for.
  if best <= 0 and best_m <= 0 and mode_names[i] == "chase": label = "CHASE · outrun the Shadow"
  if best <= 0 and best_m <= 0 and mode_names[i] == "mission": label = "MISSION · 3 phases"
  # C2035: the same for a journey never started - name its length.
  if best <= 0 and mode_names[i] == "story": label = "%s · %d chapters" % [base[i], LEVEL_NAMES.size()]
  # W26 cycle 158: a journey in progress resumes at its checkpoint - name
  # that moon on the picker instead of a story best score. Display only.
  if mode_names[i] == "story" and level > 0 and level <= 5:
   # Keep it short: the picker panel grows with the item text and long
   # labels pushed the whole menu off a 390px portrait screen.
   # C2032: a returning player saw the chapter but not how many bridge pieces
   # they already hold - name the count on the same line.
   label = "STORY · Lv %d/6 %s · %d/5 pieces" % [level + 1, LEVEL_NAMES[level], pieces.size()]
  # W26 cycle 194: finishing the journey left no mark on the picker - a
  # completed story showed only its best score. Name the reunion (counted
  # since c173); an in-progress journey still names its checkpoint.
  if mode_names[i] == "story" and level == 0:
   var reunions = int(rec.get("reunions", 0)) if rec is Dictionary else 0
   if reunions > 0: label = "STORY · reunited" + ("" if best <= 0 else " · best %s pts" % format_result_number(best))
  # W26 cycle 195: the endless gold goal is the run objective, but the
  # picker only showed the best score - add the gold-run count (c179).
  if mode_names[i] in ["easy", "normal", "hard", "chase"]:
   var golds = int(rec.get("golds", 0)) if rec is Dictionary else 0
   if golds > 0:
    var gold_runs := "%s gold %s" % [format_result_number(golds), "run" if golds == 1 else "runs"]
    # C2046: this row and the daily rows said "PB" while every other picker
    # row, the pause card and the results card say "best" for the same record.
    label = "%s · best %s pts · %s" % [base[i], format_result_number(best), gold_runs] if best > 0 else "%s · %s" % [base[i], gold_runs]
  # W26 cycle 193: a calmed guardian only showed as a score - name mission
  # completions on the picker (completions counted since c178).
  if mode_names[i] == "mission":
   var clears = int(rec.get("completions", 0)) if rec is Dictionary else 0
   if clears > 0:
    var clear_count := "%s %s" % [format_result_number(clears), "clear" if clears == 1 else "clears"]
    label = "MISSION · best %s pts · %s" % [format_result_number(best), clear_count] if best > 0 else "MISSION · %s" % clear_count
  # W26 cycle 89: name today's state - the picker says when the daily ritual
  # is already done, not only the mode's record.
  if mode_names[i] == "daily":
   var last_clear := str(stats.get("daily_last_date", ""))
   var cleared_today := last_clear == daily_date()
   var yesterday := date_days_ago(1)
   if cleared_today:
    label = "DAILY · done today" + ("" if best <= 0 else " (best %s pts)" % format_result_number(best))
   var streak := int(stats.get("daily_streak", 0))
   if cleared_today and best > 0 and streak >= 2:
    # Keep today's state, score and streak visible together on a phone.
    label = "DAILY clear · best %s pts · %dd streak" % [format_result_number(best), streak]
   elif cleared_today and streak >= 2:
    label += " · %d day streak" % streak
   elif streak >= 1 and not last_clear.is_empty() and last_clear <= yesterday:
    label = "DAILY · Day %s goal" % format_result_number(streak + 1) if last_clear == yesterday else "DAILY · New streak"
    if best > 0: label += " · best %s pts" % format_result_number(best)
   # C2033: a player who had never played Daily saw a bare "DAILY" with no
   # hint of what it asks - name the distance.
   if label == base[i]: label = "DAILY · %dm goal" % DAILY_GOAL
  mode_select.set_item_text(i, label)
 fit_story_mode_caption()
 fit_picker_popup_width()

# C2399fu: the expanded list keeps its chapter name, so with a mid-journey save
# its contents need 397px - 7px more than a 390px phone canvas, which put the
# panel's right edge off the screen. Keep every row's wording and shrink the
# popup's type instead, one step at a time, until the panel fits; the override
# comes back off the moment there is room again. Display only: no save, score
# or run state changes.
func fit_picker_popup_width() -> void:
 if mode_select == null or not is_inside_tree(): return
 var pop: PopupMenu = mode_select.get_popup()
 if pop == null or pop.item_count == 0: return
 var screen := get_viewport().get_visible_rect().size.x
 if pop.has_theme_font_size_override("font_size"):
  pop.remove_theme_font_size_override("font_size")
 var base := pop.get_theme_font_size("font_size")
 if pop.get_contents_minimum_size().x <= screen: return
 for step in [base - 2, base - 4]:
  pop.add_theme_font_size_override("font_size", step)
  if pop.get_contents_minimum_size().x <= screen: return
 # even the floor does not fit: leave the smallest step on so the panel is as
 # close to the screen as the type allows

func load_stats():
 var backup = browser_restore("stats")
 if backup is Dictionary and apply_stats_data(backup): return
 if not FileAccess.file_exists("user://stats.json"): return
 var f = FileAccess.open("user://stats.json", FileAccess.READ)
 if f:
  var data = JSON.parse_string(f.get_as_text())
  if data is Dictionary:
   apply_stats_data(data)

func apply_stats_data(data: Dictionary) -> bool:
 var records = data.get("records")
 var rows = data.get("history")
 if not records is Dictionary or not rows is Array: return false
 stats.clear()
 history.clear()
 if data.get("totals") is Dictionary:
  totals_loaded = true
  totals.erase("since")
  for metric in totals:
   var n = data.totals.get(metric,0)
   totals[metric] = int(n) if (n is float or n is int) and n >= 0 and n < 1e14 else 0
  var tracked_since := str(data.totals.get("since",""))
  if tracked_since.length() == 10: totals["since"] = tracked_since
  totals_scope = str(data.get("totals_scope","Tracked from this engine update"))
 else:
  totals = {"runs":0,"distance":0,"treats":0,"seconds":0}
  totals_scope = "Tracked from this engine update"
 for key in mode_names:
  var v = records.get(key,{})
  if v is Dictionary:
   var record = {}
   for metric in ["best","distance","treats","seconds","runs","reunions","completions","golds","near_best","fastest","gold_fastest"]:
    var n = v.get(metric,0)
    record[metric] = int(n) if (n is float or n is int) and n >= 0 and n < 1e12 else 0
   var closest_value = v.get("closest")
   if (closest_value is float or closest_value is int) and closest_value > 0.0 and closest_value < 100.0:
    record["closest"] = float(closest_value)
   if key == "daily":
    var best_streak = v.get("best_streak")
    if (best_streak is int or best_streak is float) and best_streak >= 1 and best_streak < 1e9 and best_streak == floor(best_streak):
     record["best_streak"] = int(best_streak)
   stats[key] = record
 # These keys describe Daily progress across sessions, not per-mode records.
 var last_daily = records.get("daily_last_date")
 if last_daily is String and last_daily.length() == 10 and last_daily.substr(4,1) == "-" and last_daily.substr(7,1) == "-":
  var digits: String = last_daily.replace("-", "")
  # C2408: the shape check let an impossible date through ("2026-13-01",
  # "2026-02-30", "2026-00-00"). It then compared as a string against today and
  # yesterday, so a corrupt save could hide or fake a streak. Only a real
  # calendar date is kept, the same rule totals_since_text already applies.
  if digits.length() == 8 and digits.is_valid_int() and not digits.begins_with("+") and valid_calendar_date(int(last_daily.substr(0,4)), int(last_daily.substr(5,2)), int(last_daily.substr(8,2))):
   stats["daily_last_date"] = last_daily
   var streak = records.get("daily_streak")
   if (streak is int or streak is float) and streak >= 1 and streak < 1e9 and streak == floor(streak):
    stats["daily_streak"] = int(streak)
 for row in rows.slice(0,HISTORY_LIMIT):
  if not row is Dictionary or not row.get("mode","") in mode_names: continue
  var clean = {"mode":row.mode}
  var good = true
  for metric in ["score","distance","treats","seconds"]:
   var n = row.get(metric)
   if not (n is float or n is int) or n < 0 or n >= 1e12:
    good = false
    break
   clean[metric] = int(n)
  if not good: continue
  clean.completed_at = str(row.get("completed_at",""))
  if row.get("gold") == true: clean.gold = true
  if row.mode == "story" and (row.get("level") is float or row.get("level") is int) and row.level >= 1 and row.level <= 6:
   clean.level = int(row.level)
   clean.outcome = str(row.get("outcome","attempt")).left(80)
  elif row.mode != "story" and row.get("outcome") is String:
   # Keep the same run-end reason after a local or browser-backup reload.
   clean.outcome = row.outcome.left(160)
  history.append(clean)
 return true

# C2376: the caution was raised on the first failed write and never lifted, so
# one transient failure (a file locked for a single write, a localStorage quota
# blip) left "progress may reset on exit" pinned in every menu for the rest of
# the session even after every later save landed. Each store now reports its own
# success, and the caution lifts once no store is still failing.
func report_save(kind: String, ok: bool):
 if ok: clear_storage_warning(kind)
 else: set_storage_warning(kind)

func set_storage_warning(kind := ""):
 if kind != "": storage_failed[kind] = true
 storage_warning = STORAGE_CAUTION
 for label in get_tree().get_nodes_in_group("storage_warning_labels"):
  label.text = storage_warning
  label.visible = true
 show_storage_notice.call_deferred()

func clear_storage_warning(kind: String):
 if not storage_failed.has(kind): return
 storage_failed.erase(kind)
 if not storage_failed.is_empty(): return
 storage_warning = ""
 for label in get_tree().get_nodes_in_group("storage_warning_labels"):
  label.text = ""
  label.visible = false

func storage_warning_label(list: VBoxContainer):
 var warning = Label.new()
 warning.text = storage_warning
 warning.visible = storage_warning != ""
 warning.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 warning.add_to_group("storage_warning_labels")
 list.add_child(warning)

func show_storage_notice():
 if storage_warning == "" or storage_notice_shown or (running and not paused) or not popup_stack.is_empty(): return
 if not is_instance_valid(overlay_root): return
 storage_notice_shown = true
 var list = popup_frame("SAVE WARNING", false, true)
 var close := list.get_child(1) as Button
 storage_warning_label(list)
 var stats_action = Button.new()
 stats_action.name = "OpenStatsFromSaveWarning"
 stats_action.text = "OPEN THIS BROWSER STATS"
 stats_action.custom_minimum_size.y = 44
 stats_action.pressed.connect(func(): open_stats(true))
 list.add_child(stats_action)
 list.move_child(close, -1)
 NeonHudTheme.style_popup(list)
 # Default to reviewing the backup choices, not losing the one-time notice.
 stats_action.grab_focus()

# C2407: the backup key is written with atob(), which maps every UTF-8 byte to
# a code point of the same value. Any non-ASCII character in the saved data (the
# Daily replay outcome's middle dot) therefore came back doubled after a reload
# and doubled again on every later save. Escape non-ASCII as \uXXXX so the
# stored text is pure ASCII and survives that trip byte for byte.
func backup_payload(data: Dictionary) -> String:
 var text := JSON.stringify(data)
 if text.to_utf8_buffer().size() == text.length(): return text
 var out := ""
 for i in range(text.length()):
  var c := text.unicode_at(i)
  if c < 128: out += String.chr(c)
  elif c < 0x10000: out += "\\u%04x" % c
  else:
   var pair := c - 0x10000
   out += "\\u%04x\\u%04x" % [0xD800 + (pair >> 10), 0xDC00 + (pair & 0x3FF)]
 return out

# A value stored before C2407 holds the JSON text with its UTF-8 bytes read as
# Latin-1. Read those bytes back as UTF-8 so an existing save loads clean.
func backup_repair(raw: String) -> String:
 var text := raw
 # Each save/restore cycle before C2407 doubled the damage, so undo every layer.
 for _pass in range(4):
  if text.to_utf8_buffer().size() == text.length(): return text
  var bytes := PackedByteArray()
  for i in range(text.length()):
   var c := text.unicode_at(i)
   if c > 255: return text
   bytes.append(c)
  # Decode only a sequence that really is UTF-8: a genuine non-ASCII string
  # (a lone middle dot) is not, and must be left exactly as it is.
  if not valid_utf8_bytes(bytes): return text
  var repaired := bytes.get_string_from_utf8()
  if repaired == text: return text
  text = repaired
 return text

func valid_utf8_bytes(bytes: PackedByteArray) -> bool:
 var i := 0
 var n := bytes.size()
 while i < n:
  var b := bytes[i]
  var follow := 0
  if b < 0x80: follow = 0
  elif b >= 0xC2 and b <= 0xDF: follow = 1
  elif b >= 0xE0 and b <= 0xEF: follow = 2
  elif b >= 0xF0 and b <= 0xF4: follow = 3
  else: return false
  if i + follow >= n: return false
  for k in range(1, follow + 1):
   var c := bytes[i + k]
   if c < 0x80 or c > 0xBF: return false
  i += follow + 1
 return true

func browser_backup(kind: String, data: Dictionary):
 if not OS.has_feature("web"): return
 var packed = Marshalls.utf8_to_base64(backup_payload(data))
 var result = JavaScriptBridge.eval("(()=>{try{localStorage.setItem('neonrush_godot_%s_v2',atob('%s'));return 'ok'}catch(e){return 'failed'}})()" % [kind,packed],true)
 report_save(kind + "-backup", str(result) == "ok")

func browser_restore(kind: String):
 if not OS.has_feature("web"): return null
 var raw = JavaScriptBridge.eval("(()=>{try{return localStorage.getItem('neonrush_godot_%s_v2')}catch(e){return null}})()" % kind,true)
 return JSON.parse_string(backup_repair(str(raw))) if raw is String else null

func save_options():
 if OS.has_feature("web"):
  var out = options.duplicate()
  out.gold_unlocked = gold_unlocked
  var packed = Marshalls.utf8_to_base64(backup_payload(out))
  var result = JavaScriptBridge.eval("(()=>{try{localStorage.setItem('neonrush_godot_options_v2',atob('%s'));return 'ok'}catch(e){return 'failed'}})()" % packed,true)
  report_save("options-backup", str(result) == "ok")
 var out = options.duplicate()
 out.gold_unlocked = gold_unlocked
 report_save("options", save_file_text("user://options.json",JSON.stringify(out)))

func save_file_text(path:String,text:String)->bool:
 # Browser backup and virtual-filesystem behavior remain unchanged.
 if OS.has_feature("web"):
  var file=FileAccess.open(path,FileAccess.WRITE)
  if not file:return false
  file.store_string(text)
  return true
 return preload("res://scripts/verified_save.gd").replace_file(path,text)

func load_options():
 load_browser_options()
 if browser_options_exist() or not FileAccess.file_exists("user://options.json"): return
 var f = FileAccess.open("user://options.json", FileAccess.READ)
 if f:
  var data = JSON.parse_string(f.get_as_text())
  if data is Dictionary:
   options.merge(validated_options(data),true)
   if not data.has("motion_system") and data.get("motion") is bool: options.motion_system = false
   gold_unlocked = data.get("gold_unlocked",false) == true
 options.sound = false

func browser_options_exist() -> bool:
 if not OS.has_feature("web"): return false
 return str(JavaScriptBridge.eval("(()=>{try{return (()=>{let v=JSON.parse(localStorage.getItem('neonrush_godot_options_v2')||'null');return v && typeof v==='object' && !Array.isArray(v) ? 'yes' : 'no'})()}catch(e){return 'no'}})()",true)) == "yes"

func validated_options(data: Dictionary) -> Dictionary:
 var valid = {}
 for key in options:
  var value = data.get(key)
  if typeof(options[key]) == TYPE_BOOL and value is bool: valid[key] = value
 if data.get("hand") in ["left","center","right"]: valid.hand = data.hand
 if data.get("color") in ["pink","mint","violet"]: valid.color = data.color
 if data.get("shape") in ["rabbit","sphere","diamond"]: valid.shape = data.shape
 if data.get("volume") in ["full","low"]: valid.volume = data.volume
 if data.get("last_mode") in mode_names: valid.last_mode = data.last_mode
 if (data.get("swipe") is float or data.get("swipe") is int) and float(data.swipe) in [30.0,45.0,65.0]: valid.swipe = int(data.swipe)
 return valid

func load_browser_options():
 if not OS.has_feature("web"): return
 var raw = JavaScriptBridge.eval("(()=>{try{return localStorage.getItem('neonrush_godot_options_v2')}catch(e){return null}})()",true)
 if raw is String:
  var data = JSON.parse_string(raw)
  if data is Dictionary:
   options.merge(validated_options(data),true)
   gold_unlocked = data.get("gold_unlocked",false) == true
 options.sound = false

func reduced_motion() -> bool:
 return bool(options.motion)

func apply_system_motion():
 if not is_instance_valid(controls): return
 if OS.has_feature("web"):
  var stored = JavaScriptBridge.eval("(()=>{try{return localStorage.getItem('neonrush_godot_motion')}catch(e){return null}})()",true)
  if stored in ["system","full","reduced"]:
   options.motion_system = stored == "system"
   if stored != "system": options.motion = stored == "reduced"
 if options.get("motion_system",true) and OS.has_feature("web"):
  options.motion = str(JavaScriptBridge.eval("window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'reduce' : 'full'",true)) == "reduce"

func restore_selected_mode():
 var saved = options.get("last_mode","story")
 mode = saved if saved in mode_names else "story"
 options.last_mode = mode
 mode_select.select(mode_names.find(mode))

func setup_audio():
 apply_cue_volume()
 music_player = AudioStreamPlayer.new()
 music_player.stream = load_music_loop("res://assets/music.wav")
 music_player.volume_db = -16
 add_child(music_player)

func load_music_loop(path: String) -> AudioStreamWAV:
 # Let the mixer wrap at the existing WAV seam instead of waiting for a frame callback.
 var track: AudioStreamWAV = load(path)
 track.loop_begin = 0
 track.loop_end = roundi(track.get_length() * track.mix_rate)
 track.loop_mode = AudioStreamWAV.LOOP_FORWARD
 return track

func toggle_sound():
 options.sound = not options.sound
 sound_button.text = sound_button_label()
 sound_button.icon = SOUND_ON_ICON if options.sound else SOUND_MUTED_ICON
 # W26 cycle 217: turning sound on was silent - chime so the player hears
 # the toggle take effect.
 if options.sound: sound("coin", 1.47, -18.0) # A soft confirmation, not a treat pickup.
 if not options.sound:
  if music_player.playing: saved_music_position = music_player.get_playback_position()
  stop_audio()
 elif running and not paused: resume_music()

func music_allowed() -> bool:
 # C2305: sound was all or nothing - music and run cues shared one switch, so a
 # player who wanted the cues (or the music) had to take both. Music off keeps
 # every cue and silences only the score.
 return options.sound and not options.get("nomusic", false)

func resume_music():
 if not music_allowed(): return
 # Ease back from silence without shortening an in-progress track fade.
 music_fade_t = maxf(music_fade_t, 0.24)
 music_player.volume_db = -16.0 + volume_offset() - 24.0 * music_fade_t
 music_player.play(saved_music_position)
 saved_music_position = 0.0

func volume_offset() -> float:
 # C2040: sound was only on or off, so music and cues always played at one level.
 return 0.0 if options.get("volume","full") == "full" else -9.0

func cue_bus_index() -> int:
 # C2042: every cue (one-shot and looping) runs on one bus, so the low-volume
 # setting reaches the sustained speed and ramp cues too - they set their own
 # volume_db values each frame, which a per-player offset could not cover.
 var idx := AudioServer.get_bus_index("Cues")
 if idx == -1:
  AudioServer.add_bus()
  idx = AudioServer.bus_count - 1
  AudioServer.set_bus_name(idx, "Cues")
  AudioServer.set_bus_send(idx, "Master")
 return idx

func apply_cue_volume():
 AudioServer.set_bus_volume_db(cue_bus_index(), volume_offset())

# C2259: every cue called load() again on the hot path. The resource cache makes
# that a lookup rather than a disk read, but it is still a call per cue on the
# frame that fires it; keep the streams once.
var cue_streams := {}
func sound(kind: String, pitch: float = 1.0, volume_db: float = -8.0):
 if not options.sound: return
 var stream = cue_streams.get(kind)
 if stream == null:
  stream = load("res://assets/" + kind + ".wav")
  cue_streams[kind] = stream
 var p = AudioStreamPlayer.new()
 p.stream = stream
 p.bus = "Cues"
 p.volume_db = volume_db
 p.pitch_scale = pitch
 add_child(p)
 audio_players.append(p)
 p.finished.connect(func(): audio_players.erase(p); p.queue_free())
 p.play()

func duck_lane_shuffle():
 for clip in audio_players:
  if clip.has_meta("lane_shuffle"): clip.volume_db = minf(clip.volume_db, -34.0)

func play_landing_cue(downward_speed: float):
 # Keep a light touch quiet and give a faster landing slightly more weight.
 var weight := clampf((downward_speed - 4.0) / 5.0, 0.0, 1.0)
 sound("shield_absorb", 1.6, lerpf(-25.0, -21.0, weight))

func stop_audio():
 if music_player: music_player.stop()
 for p in audio_players:
  p.stop()
  p.queue_free()
 audio_players.clear()

func _exit_tree():
 preload("res://scripts/web_touch_cancel.gd").dispose()

func reset_touch_gesture():
 mouse_tap_active = false
 touch_active = false
 touch_index = -1
 touch_moved = false
 touch_acted = false
 touch_origin = Vector2.ZERO
 touch_still_ms = 0

# Handle the actual touch motion on the card, rather than relying on native
# mouse-drag emulation (which does not scroll on every input backend).
func handle_summary_touch(event, canceled: bool) -> bool:
 if not summary_scrolls() or not summary_scroll.is_visible_in_tree() or not panel.visible or not popup_stack.is_empty():
  summary_touch_index = -1
  return false
 if event is InputEventScreenTouch:
  if not event.pressed or canceled:
   if event.index != summary_touch_index: return false
   summary_touch_index = -1
   return true
  var bar := summary_scroll.get_v_scroll_bar()
  if summary_touch_index == -1 and summary_rect.has_point(event.position) and (not bar.visible or not bar.get_global_rect().has_point(event.position)):
   summary_touch_index = event.index
   summary_touch_y = event.position.y
   summary_touch_start = summary_scroll.scroll_vertical
   summary_touch_dragging = false
   return true
 elif event is InputEventScreenDrag and event.index == summary_touch_index:
  var delta: float = summary_touch_y - event.position.y
  if summary_touch_dragging or absf(delta) >= SUMMARY_TOUCH_SLOP:
   summary_touch_dragging = true
   summary_scroll.scroll_vertical = int(maxf(0.0, summary_touch_start + delta))
  return true
 elif event is InputEventMouseMotion and event.device == InputEvent.DEVICE_ID_EMULATION and summary_touch_index >= 0:
  # Do not send a second motion to ScrollContainer for this same finger.
  return true
 return false

func handle_card_joypad(event: InputEventJoypadButton) -> bool:
 if not event.pressed: return false
 var paging_popup := not popup_stack.is_empty()
 if paging_popup:
  var top: PanelContainer = popup_stack.back()
  var pickers: Array
  if top.has_meta("controller_page_pickers"):
   pickers = top.get_meta("controller_page_pickers")
  elif top.has_meta("controller_page_picker"):
   pickers = [top.get_meta("controller_page_picker")]
  for picker in pickers:
   if not is_instance_valid(picker) or picker.get_popup().visible: return false
  # Like Escape, East closes just this menu without finding its Back button.
  # C2409: this used to require a per-popup "controller_menu_back" mark, which
  # the save warning never set - a controller player could not close it with B
  # even though Escape closed it. Escape closes any popup, so B does too.
  if event.button_index == JOY_BUTTON_B:
   top.queue_free()
   return true
  if not top.has_meta("controller_visible_page_focus"): return false
 var key: int
 match event.button_index:
  JOY_BUTTON_LEFT_SHOULDER: key = KEY_PAGEUP
  JOY_BUTTON_RIGHT_SHOULDER: key = KEY_PAGEDOWN
  _: return false
 if paging_popup:
  var paged := popup_page_key(key)
  var top: PanelContainer = popup_stack.back()
  if paged and top.has_meta("controller_visible_page_focus"):
   focus_visible_popup_control(top.get_child(0) as ScrollContainer)
  return paged
 if not panel.visible or mode_select.get_popup().visible: return false
 return summary_page_key(key)

func enable_popup_reading_focus(scroll: ScrollContainer) -> void:
 # A page with only text can take focus without adding a Tab stop.
 scroll.focus_mode = Control.FOCUS_CLICK
 var plain := scroll.get_theme_stylebox("panel")
 var reader_ring := card_focus_style()
 for side in [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]:
  reader_ring.set_content_margin(side, 0.0)
 reader_ring.border_width_left = 0
 reader_ring.border_width_right = 0
 scroll.focus_entered.connect(func(): scroll.add_theme_stylebox_override("panel", reader_ring))
 scroll.focus_exited.connect(func(): scroll.add_theme_stylebox_override("panel", plain))

func focus_visible_popup_control(scroll: ScrollContainer) -> void:
 # Keep an onscreen control focused; otherwise move focus into the new page
 # so Confirm cannot silently activate a button on a previous page.
 var list := scroll.get_child(0) as VBoxContainer
 var current := get_viewport().gui_get_focus_owner()
 var top := float(scroll.scroll_vertical)
 var bottom := top + scroll.size.y
 if current != null and current.get_parent() == list and current.position.y >= top and current.position.y + current.size.y <= bottom:
  return
 for child in list.get_children():
  var button := child as BaseButton
  if not button or not button.visible or button.disabled or button.focus_mode == Control.FOCUS_NONE: continue
  if button.position.y >= top and button.position.y + button.size.y <= bottom:
   # The new scroll offset has not laid out the list yet. Do not let the
   # focus notification re-scroll to the button's previous screen position.
   var followed: bool = scroll.follow_focus
   scroll.follow_focus = false
   button.grab_focus()
   scroll.follow_focus = followed
   return
 # Text-only Help pages have no button. Focus the reading area instead.
 if scroll.focus_mode != Control.FOCUS_NONE:
  scroll.grab_focus()

func handle_lane_stick(event: InputEventJoypadMotion) -> bool:
 if event.axis != JOY_AXIS_LEFT_X: return false
 var live: bool = running and not paused and popup_stack.is_empty() and (not unlock or playable_sea_exit())
 var tilt := absf(event.axis_value)
 # The gap between these thresholds ignores drift and jitter around a tilt.
 # Track it in menus too so a held stick cannot move Mochi on Resume.
 if tilt <= 0.35:
  held_lane_sticks.erase(event.device)
 elif tilt >= 0.60 and not held_lane_sticks.has(event.device):
  held_lane_sticks[event.device] = true
  if live: input_action(-1 if event.axis_value < 0 else 1)
 return live

func _input(event):
 # C2399s: stamp every accept press, so a card that just appeared can tell
 # a press already in flight from a deliberate one.
 if event is InputEventKey and event.pressed and not event.echo and event.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:
  last_accept_ms = Time.get_ticks_msec()
 elif event is InputEventJoypadButton and event.pressed and event.button_index == JOY_BUTTON_A:
  last_accept_ms = Time.get_ticks_msec()
 if event is InputEventJoypadMotion and handle_lane_stick(event):
  get_viewport().set_input_as_handled()
  return
 # During play, actions take priority over focus navigation on the live pad.
 # Tab and Enter can still choose and activate a button; menus keep their keys.
 if event is InputEventKey and running and not paused and popup_stack.is_empty() and (not unlock or playable_sea_exit()):
  const MOVEMENT_KEYS := {KEY_LEFT: -1, KEY_RIGHT: 1, KEY_UP: 0, KEY_SPACE: 0, KEY_DOWN: 2}
  if MOVEMENT_KEYS.has(event.keycode):
   if event.pressed and not event.echo: input_action(MOVEMENT_KEYS[event.keycode])
   get_viewport().set_input_as_handled()
   return
 if event is InputEventJoypadButton and running and popup_stack.is_empty():
  const PAD_ACTIONS := {JOY_BUTTON_DPAD_LEFT: -1, JOY_BUTTON_DPAD_RIGHT: 1, JOY_BUTTON_DPAD_UP: 0, JOY_BUTTON_DPAD_DOWN: 2, JOY_BUTTON_X: 3}
  if event.button_index == JOY_BUTTON_START:
   # Don't bypass a restart or exit confirmation. Keep its choices on screen.
   if event.pressed and discard_pending.is_empty(): toggle_pause()
   get_viewport().set_input_as_handled()
   return
  if not paused and PAD_ACTIONS.has(event.button_index) and (not unlock or playable_sea_exit()):
   if event.pressed: input_action(PAD_ACTIONS[event.button_index])
   get_viewport().set_input_as_handled()
   return
 if event is InputEventJoypadButton and event.pressed and event.button_index == JOY_BUTTON_B and (cancel_pause_discard() or cancel_story_reset()):
  get_viewport().set_input_as_handled()
  return
 if event is InputEventJoypadButton and handle_card_joypad(event):
  get_viewport().set_input_as_handled()
  return
 # C2403: in a desktop browser a click arrives as a mouse event, not a touch,
 # so the play area ignored it - the same gesture jumps on a phone, and a
 # laptop player's first instinct does nothing. Run the click through the same
 # tap rule the touch path uses: a press and release inside the play area with
 # no drift jumps, and clicks on the HUD, the banner or the control strip are
 # left alone so the buttons under them still get their own click.
 if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and running and not paused and popup_stack.is_empty() and options.tap and (not unlock or playable_sea_exit()):
  if event.pressed:
   mouse_tap_active = true
   mouse_tap_origin = event.position
  elif mouse_tap_active:
   mouse_tap_active = false
   if mouse_tap_origin.distance_to(event.position) <= sqrt(TAP_DRIFT_SQUARED) and tap_in_play_area(event.position): input_action(0)
  return
 # Consume releases even in menus/pause so canceled IDs cannot leak into a later tap.
 var web_canceled = event is InputEventScreenTouch and not event.pressed and preload("res://scripts/web_touch_cancel.gd").consume(event.index)
 if (event is InputEventScreenTouch or event is InputEventScreenDrag or summary_touch_index >= 0) and handle_summary_touch(event, web_canceled or (event is InputEventScreenTouch and event.canceled)):
  get_viewport().set_input_as_handled()
  return
 if event is InputEventScreenTouch:
  if event.canceled or web_canceled:
   if event.index == touch_index: reset_touch_gesture()
  elif event.pressed:
   if not running or paused: return
   # C2400cc: a finger that lands on a pad or on Pause belongs to that button,
   # not to the swipe gesture. Arming the gesture on it made one press-and-slide
   # do two lane changes - the pad on the press, the swipe on the way out.
   if touch_starts_on_control(event.position): return
   if touch_active:
    # C2400dm: a thumb resting on the screen owned the gesture until it lifted,
    # so the other thumb's swipe was dropped entirely (measured at 390x844 in
    # swipe mode: lane unchanged). Hand the gesture to the new finger once the
    # held one has been still for a moment; a press that lands during a live
    # swipe still does not steal it. The new gesture starts already moved, so
    # its lift cannot read as a tap.
    if Time.get_ticks_msec() - touch_still_ms < RESTING_HANDOVER_MS: return
    touch_index = event.index
    touch_origin = event.position
    touch_moved = true
    touch_acted = false
    touch_still_ms = Time.get_ticks_msec()
    return
   touch_origin = event.position
   touch_index = event.index
   touch_active = true
   touch_moved = false
   touch_acted = false
   touch_still_ms = Time.get_ticks_msec()
  elif touch_active and event.index == touch_index:
   var near_press: bool = touch_origin.distance_squared_to(event.position) <= TAP_DRIFT_SQUARED
   if running and not paused and options.tap and not touch_moved and near_press and tap_in_play_area(event.position): input_action(0)
   elif running and not paused and not short_swipe_hinted and not touch_acted:
    # C2308: moved past a tap's drift, but never far enough to reach the swipe
    # threshold - the gesture is over and nothing happened. Say why, once.
    # C2309: the same silence swallowed short vertical drags, and a short down
    # swipe is the worst of the three: there is no tap fallback for a slide.
    var short_delta: Vector2 = event.position - touch_origin
    var drift: float = sqrt(TAP_DRIFT_SQUARED)
    var short_hint := ""
    if absf(short_delta.x) > drift and absf(short_delta.x) <= float(int(options.swipe)) and absf(short_delta.x) > absf(short_delta.y):
     short_hint = "SWIPE FURTHER FOR LANES"
    elif absf(short_delta.y) > drift and absf(short_delta.y) <= 55.0 and absf(short_delta.y) > absf(short_delta.x):
     if short_delta.y < 0.0:
      short_hint = "SWIPE FURTHER TO JUMP"
     elif mode in ["story", "mission", "chase"]:
      # C2309: a down swipe only slides in the modes that have a slide at all;
      # the endless modes would be told to swipe further for nothing.
      short_hint = "SWIPE FURTHER TO SLIDE"
    if not short_hint.is_empty():
     short_swipe_hinted = true
     pickup_feedback = short_hint
     pickup_feedback_time = 2.0
   reset_touch_gesture()
 elif event is InputEventScreenDrag and running and not paused and touch_active and event.index == touch_index:
  var delta = event.position - touch_origin
  # C2400dm: any real movement keeps this finger the gesture owner.
  if delta.length_squared() > 36.0: touch_still_ms = Time.get_ticks_msec()
  # A partial swipe must not turn into a jump on release. Keep its original
  # anchor so the same drag can still reach the unchanged swipe threshold.
  if delta.length_squared() > TAP_DRIFT_SQUARED: touch_moved = true
  if absf(delta.x) > int(options.swipe) and absf(delta.x) > absf(delta.y):
   input_action(1 if delta.x > 0 else -1)
   touch_origin = event.position
   touch_moved = true
   touch_acted = true
  elif delta.y < -55:
   input_action(0); touch_origin = event.position; touch_moved = true; touch_acted = true
  elif delta.y > 55:
   input_action(2); touch_origin = event.position; touch_moved = true; touch_acted = true

func touch_starts_on_control(point: Vector2) -> bool:
 # C2400cc: the pads answer on button_down (C2400ax) and Pause on its own press.
 # A touch that begins on one of them is that control's gesture, so the swipe
 # handler leaves it alone. Hidden pads are not in the way: in swipe mode the
 # whole screen, the bottom band included, stays a swipe surface.
 if is_instance_valid(controls) and controls.visible:
  for child in controls.get_children():
   if child is Control and child.visible and child.get_global_rect().has_point(point): return true
 if is_instance_valid(pause_button) and pause_button.visible and pause_button.get_global_rect().has_point(point): return true
 return false

func tap_in_play_area(point: Vector2) -> bool:
 var height := get_viewport().get_visible_rect().size.y
 # The fixed 250px cutoff excluded the center in a 500px-tall layout.
 # Keep the original portrait band and reserve the bottom control area - but
 # only while the pads are actually on screen. In swipe mode they are hidden,
 # so the 140px reserve covered empty screen and a tap there did nothing:
 # measured at 844x390, the tap band was y 176..272 of a 500px canvas, and at
 # 390x844 it stopped at 680 (C2400dn).
 var pad_reserve := 140.0 if is_instance_valid(controls) and controls.visible else 24.0
 var compact := height < 650.0
 var top := minf(250.0, height * 0.42) if compact else 250.0
 if point.y <= top or point.y >= height - pad_reserve: return false
 if compact and story_back.visible and story_back.get_global_rect().has_point(point): return false
 return true

func _notification(what):
 if what == NOTIFICATION_APPLICATION_FOCUS_IN:
  # Returning after midnight can leave the illustrated menu showing yesterday's clear.
  if not running and is_instance_valid(opening_card) and opening_card.visible:
   refresh_mode_bests()
   if mode == "daily":
    action.text = start_action_label()
    message.text = illustrated_menu_text()
  elif running and paused and mode == "daily":
   # The first two chip rows still describe the frozen run. Only the goal
   # is date-sensitive; do not lay out the hidden live meters while paused.
   var goal := daily_hud_goal_line(int(stats.get("daily", {}).get("best", 0)))
   hud.text = "%s\n%s\n%s" % [hud.text.get_slice("\n", 0), hud.text.get_slice("\n", 1), goal]
   if discard_pending.is_empty(): refresh_pause_summary()
   elif daily_discard_context() != daily_discard_context_shown:
    request_discard(discard_pending)
    if popup_stack.is_empty(): action.grab_focus() # Keep Run is the safe default after the wording changes.
  apply_options()
 if what == NOTIFICATION_APPLICATION_FOCUS_OUT and running and not paused: toggle_pause()

func create_guardian() -> MeshInstance3D:
 var guardian = MeshInstance3D.new()
 var core = SphereMesh.new()
 core.radius = 0.90
 core.height = 1.8
 core.radial_segments = 12
 core.rings = 8
 guardian.mesh = core
 guardian.position = Vector3(0,1.8,-18)
 guardian.material_override = material(Color("30203f"))
 add_child(guardian)
 var halo = MeshInstance3D.new()
 halo.name = "EclipseRing"
 var ring = TorusMesh.new()
 ring.inner_radius = 1.00
 ring.outer_radius = 1.16
 ring.rings = 24
 ring.ring_segments = 6
 halo.mesh = ring
 halo.rotation_degrees.x = 90
 halo.material_override = material(Color("a862b5"),true)
 guardian.add_child(halo)
 load("res://scripts/visuals/eclipse_mask.gd").add_face(guardian)
 return guardian

func update_guardian_art(opened: bool):
 var visual_state = "exhausted" if opened and boss_hits >= 2 else "open" if opened else "closed"
 if boss.get_meta("visual_state","") == visual_state: return
 boss.set_meta("visual_state",visual_state)
 load("res://scripts/visuals/eclipse_mask.gd").state(boss,opened,boss_hits >= 2)
 var open_ring = Color("009e73") if options.get("cbsafe", false) else Color("6fcfae")
 var tint = Color("e3b45e") if opened and boss_hits >= 2 else open_ring if opened else Color("a862b5")
 boss.get_node("EclipseRing").material_override = material(tint,true)
 boss.material_override = material(Color("30203f") if not opened else Color("526463") if boss_hits < 2 else Color("69533c"))

func clear_encounter():
 player.show()
 dimmer.color.a = 0.78
 for item in story_props: item.queue_free()
 story_props.clear()

func story_label(text: String, at: Vector3):
 var label = Label3D.new()
 label.text = text
 label.position = at
 label.font_size = 44
 label.pixel_size = 0.007
 add_child(label)
 story_props.append(label)

func encounter_sphere(parent: Node3D, at: Vector3, size: Vector3, tint: Color) -> MeshInstance3D:
 var part = MeshInstance3D.new()
 var mesh = SphereMesh.new()
 mesh.radius = 0.5
 mesh.height = 1.0
 mesh.radial_segments = 12
 mesh.rings = 6
 part.mesh = mesh
 part.position = at
 part.scale = size
 part.material_override = material(tint)
 parent.add_child(part)
 return part

func show_story_encounter(which: int):
 # A stopped collection/kindness beat is not an active hazard scene.
 # Crossing/retry already clears these run entities before gameplay resumes.
 for item in entities:item.hide()
 if which not in [0,1,2,3,4]: return
 player.hide()
 # W26 cycle 718: the c717 landing-spot shadow syncs its visibility in the
 # run loop, which the beat card stops - hide it with Mochi here.
 if is_instance_valid(player_shadow): player_shadow.hide()
 if is_instance_valid(player_shield_ring): player_shield_ring.hide()
 dimmer.color.a = 0.35
 var actor = Node3D.new()
 actor.name = "KindnessActor"
 actor.position = Vector3(0,0,-2)
 add_child(actor)
 story_props.append(actor)
 if which == 0:
  # W26 cycle 831: the Meadow's chapter beat was the only early beat with no
  # vignette - the filled vial the words celebrate never appeared. Show it:
  # a glass vial with the glowing dew inside (transparent glass, else the
  # glow hides), a cork on top.
  var body = MeshInstance3D.new()
  var glass = CylinderMesh.new()
  glass.top_radius = 0.22
  glass.bottom_radius = 0.26
  glass.height = 1.1
  body.mesh = glass
  body.position = Vector3(0,1.30,0)
  var glass_mat = StandardMaterial3D.new()
  glass_mat.albedo_color = Color(0.70,0.82,0.90,0.45)
  glass_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
  glass_mat.roughness = 0.15
  body.material_override = glass_mat
  actor.add_child(body)
  var dew = encounter_sphere(actor,Vector3(0,1.22,0),Vector3(0.36,0.44,0.36),Color("d8ffd0"))
  dew.material_override = material(Color("d8ffd0"),true)
  add_glow(dew,Color(0.72,0.92,0.62,0.4),0.030)
  encounter_sphere(actor,Vector3(0,1.98,0),Vector3(0.22,0.24,0.22),Color("8a6a4a"))
  story_label("FULL MOON DEW VIAL",Vector3(0,2.5,-2))
 elif which == 1:
  # W26 cycle 832: the Dunes beat showed text only - give it Chang'e's
  # silver lantern: a warm globe in a silvery frame, like the street
  # lanterns' globe, with caps and a handle ring.
  var globe = encounter_sphere(actor,Vector3(0,1.30,0),Vector3(0.76,0.70,0.76),Color("ffd98a"))
  globe.material_override = material(Color("ffd98a"),true)
  add_glow(globe,Color(1.0,0.66,0.30,0.25),0.028)
  for cap_y in [0.92,1.68]:
   var cap = MeshInstance3D.new()
   var cap_mesh = CylinderMesh.new()
   cap_mesh.top_radius = 0.20
   cap_mesh.bottom_radius = 0.26
   cap_mesh.height = 0.12
   cap.mesh = cap_mesh
   cap.position = Vector3(0,cap_y,0)
   cap.material_override = material(Color("b8c4cc"))
   actor.add_child(cap)
  var handle = MeshInstance3D.new()
  var ring = TorusMesh.new()
  ring.inner_radius = 0.10
  ring.outer_radius = 0.16
  handle.mesh = ring
  handle.position = Vector3(0,1.84,0)
  handle.material_override = material(Color("b8c4cc"))
  actor.add_child(handle)
  story_label("SILVER LANTERN",Vector3(0,2.4,-2))
 elif which == 2:
  # W13: authored 3D Wu Gang stands beside the trapped firefly (plan week 13).
  var wu_gang=load("res://scripts/visuals/wu_gang_figure.gd").build(actor)
  wu_gang.position=Vector3(0.95,0,0)
  wu_gang.rotation_degrees.y=-18
  encounter_sphere(actor,Vector3(0,1.3,0),Vector3(0.20,0.34,0.20),Color("694b41"))
  var light = encounter_sphere(actor,Vector3(0,1.18,0),Vector3(0.23,0.23,0.23),Color("ffde7e"))
  light.material_override = material(Color("ffde7e"),true)
  add_glow(light,Color(1.0,0.83,0.35,0.4),0.012)
  for side in [-1,1]:
   var wing = encounter_sphere(actor,Vector3(side*0.19,1.38,0),Vector3(0.36,0.13,0.10),Color("b6e5db"))
   wing.rotation_degrees.z = side*25
   var vine = MeshInstance3D.new()
   var stem = CylinderMesh.new()
   stem.top_radius = 0.025
   stem.bottom_radius = 0.045
   stem.height = 1.6
   vine.mesh = stem
   vine.position = Vector3(side*0.4,1,0)
   vine.rotation_degrees.z = side*12
   vine.material_override = material(Color("7d5380"))
   actor.add_child(vine)
  story_label("TRAPPED FIREFLY",Vector3(0,2.2,-2))
 elif which == 3:
  var turtle=load("res://assets/models/sea_turtle/turtle.glb").instantiate()
  actor.add_child(turtle)
  turtle.scale=Vector3.ONE*3.35
  turtle.rotation_degrees.y=20
  # Closed eye slits keep the authored animal's sleepy story role.
  for eye in turtle.find_children("Turtle eyes","MeshInstance3D",true,false):
   eye.scale.y=.16
   eye.position.y=.224

  story_label("SLEEPY MOON-TURTLE",Vector3(0,1.7,-2))
 elif which == 4:
  actor.position.z = -3
  load("res://scripts/visuals/shadow_offer.gd").add_offer(actor)
  story_label("A SHADOW, ALONE",Vector3(0,3.0,-3))

 layout_encounter(get_viewport().get_visible_rect().size)

func layout_encounter(size: Vector2):
 if story_props.is_empty(): return
 if level==4:load("res://scripts/visuals/shadow_offer.gd").arrange(story_props[0],size)
 # W26 cycle 826: on wide screens the beat panel hid the firefly/turtle
 # vignette and its 3D caption - frame them above the panel, the same idea
 # as the Shadow Comet's landscape arrangement below.
 # W26 cycle 827: the Comet's own arrangement only ran on tall desktop
 # windows - phone-landscape heights hid "A SHADOW, ALONE" the same way.
 var wide := size.x / size.y > 1.4
 # Phone-landscape heights: raise the whole vignette above the panel.
 var raised: bool = wide and size.y < 600 and level in [0,1,2,3,4]
 var center_y := size.y * (0.37 if level in [0,1,2] else 0.40 if level == 4 else 0.30) if raised else size.y * 0.50
 var center = camera.project_position(Vector2(size.x/2,center_y),8.0)
 var origin = Vector3(0,1,-3 if level == 4 else -2)
 var offset = center-origin
 # Store original positions so resize never accumulates translation.
 for prop in story_props:
  if not prop.has_meta("encounter_origin"): prop.set_meta("encounter_origin",prop.position)
  prop.position = prop.get_meta("encounter_origin") + offset
 # W26 cycle 828: on desktop the raised caption landed dimmed inside the
 # beat text box - keep the vignette centered and lift only the caption
 # into the clear band under the text, like the Comet's caption move below.
 if level in [0,1,2,3] and wide and size.y>=600:
  # C2399av: at 0.43 the caption sat 24px under a clear card's last line at
  # 1280x800, close enough to read as part of the sentence above it. 0.48
  # clears it by 40px and still leaves the button area empty.
  for prop in story_props:
   if prop is Label3D: prop.position=camera.project_position(Vector2(size.x/2,size.y*0.48),8.0)
 # C2322: the same caption move never reached phone-landscape heights, so on a
 # short wide window the vignette caption stayed at the centre and printed over
 # the beat text - at 844x390 "FULL MOON DEW VIAL" landed on "119 pts this
 # chapter" and neither line could be read. Levels 0 and 1 get the clear band
 # under the text; 2 and 3 keep their placement because their captions sit near
 # props that a blanket move would cover.
 if level in [0,1] and wide and size.y < 600:
  for prop in story_props:
   if prop is Label3D: prop.position=camera.project_position(Vector2(size.x/2,size.y*0.60),8.0)
 # C2323: levels 2 and 3 had the same collision on a short wide window -
 # "TRAPPED FIREFLY" and "SLEEPY MOON-TURTLE" printed through the points line -
 # but their props sit close under the card, so the caption only needs to drop
 # to just below the text rather than into the band the lower levels use.
 if level in [2,3] and wide and size.y < 600:
  for prop in story_props:
   if prop is Label3D: prop.position=camera.project_position(Vector2(size.x/2,size.y*0.44),8.0)
 if level == 4:
  # The short card now has a third story line for the next chapter. Put the
  # caption below the Shadow pair, clear of that line and the action button.
  # C2224: portrait phones kept the vignette-centred caption, which landed
  # straight on that "Next:" line at 320x568 and hid "Guanghan Palace".
  var caption_y := size.y * (0.65 if raised else (0.37 if wide else 0.62))
  story_props[1].position = camera.project_position(Vector2(size.x / 2.0, caption_y), 8.0)
 elif not wide and level in [0,1]:
  # C2225: the same overlap on the two chapter cards that have it - Neon
  # Meadow's "FULL MOON DEW VIAL" covered "Next: Silver Dunes" outright at
  # 320x568, and Silver Dunes' caption crowded the line under it.
  # C2324: 0.62 of the height was calibrated on a 568-tall phone and over-shot
  # everywhere else - on a 768- or 1024-tall window it dropped the caption
  # about 100px past its own prop, so "FULL MOON DEW VIAL" floated on empty
  # road with the vial well above it. The vignette itself is pinned at the
  # middle of the window, so a shorter step (0.545) keeps the caption just
  # under the prop it names at any not-wide size. Levels 2 and 3 stay on the
  # vignette centre: their props sit closer under the card, and level 3's
  # turtle would take the caption at a phone's height.
  for prop in story_props:
   if prop is Label3D:
    prop.position = camera.project_position(Vector2(size.x / 2.0, size.y * 0.545), 8.0)

func decorate_hazard(hazard: MeshInstance3D, kind: String):
 if kind == "tall" and mode == "story" and level == 1:
  # Silver Dunes: an authored sand serpent rears within the dodge envelope.
  dunes_serpent.build(hazard)
  return
 if kind == "low" and mode == "story" and level == 1:
  # Silver Dunes: an authored crater pit replaces the plain cylinder.
  dunes_crater.build(hazard)
  return
 if kind == "beam" and mode == "story" and level == 2:
  # Cinnamon Grove: an authored swinging crystal branch spans the lane.
  grove_branch.build(hazard)
  return
 if kind == "low" and mode == "story" and level == 2:
  # Cinnamon Grove: an authored icy slide replaces the plain cylinder.
  grove_ice.build(hazard)
  return
 if kind == "beam" and mode == "story" and level == 3:
  # Storm Sea: an authored lightning gate spans the lane.
  sea_gate.build(hazard)
  return
 if kind == "bridge" and (mode == "chase" or (mode == "story" and level == 4)):
  # Shadow Comet: an authored star bridge spans the whole track and
  # collapses as the runner reaches it.
  comet_bridge.build(hazard)
  return
 if kind == "low" and mode == "story" and level == 3:
  # Storm Sea: an authored whirlpool replaces the wave box.
  sea_whirlpool.build(hazard)
  return
 if kind == "tall" and mode == "story" and level == 0:
  # A narrow three-bee swarm fills the existing tall dodge envelope.
  # Keep normal proportions instead of stretching one bee into a wall.
  hazard.mesh = null
  var bee_scene = preload("res://assets/models/meadow_bee/bee.glb")
  for i in range(3):
   var bee = bee_scene.instantiate()
   bee.scale = Vector3.ONE * 5.6
   bee.position = Vector3(-0.12 if i%2==0 else 0.12, (i-1)*0.70, 0)
   hazard.add_child(bee)
  return
 if kind == "low" and mode == "story" and level == 0:
  hazard.mesh = MEADOW_BALE_MESH
  hazard.rotation = Vector3.ZERO
  if meadow_bale_material == null:
   meadow_bale_material = StandardMaterial3D.new()
   meadow_bale_material.albedo_texture = MEADOW_BALE_TEXTURE
   meadow_bale_material.roughness = 1.0
  hazard.material_override = meadow_bale_material
  return
 if kind == "low":
  var shape = CylinderMesh.new()
  shape.top_radius = 0.44
  shape.bottom_radius = 0.44
  shape.height = 1.4
  hazard.mesh = shape
  hazard.rotation_degrees.z = 90
  if mode == "story" and level == 3:
   hazard.mesh = BoxMesh.new()
   hazard.mesh.size = Vector3(1.5,0.65,0.6)
   hazard.rotation = Vector3.ZERO
   hazard.material_override = material(Color("70aabf"))
 elif kind == "beam":
  for side in [-1,1]:
   var post = MeshInstance3D.new()
   var shape = CylinderMesh.new()
   shape.top_radius = 0.07
   shape.bottom_radius = 0.07
   shape.height = 1.8
   post.mesh = shape
   post.position = Vector3(side*0.73,-0.7,0)
   post.material_override = material(Color("7db4d6"))
   hazard.add_child(post)
 else:
  var shape = PrismMesh.new()
  shape.size = Vector3(1.4,2.5,1.2)
  hazard.mesh = shape

func finish_story():
 record_completion()
 clear_encounter()
 for item in entities: item.queue_free()
 entities.clear()
 jump_scored.clear()
 if boss: boss.queue_free(); boss = null
 if gate: gate.queue_free(); gate = null
 for foot in footprints: foot.queue_free()
 footprints.clear()
 unlock = false
 pending_advance = false
 level = 0
 pieces = []
 save_checkpoint()
 show_beat("The Mooncake of Reunion", "Chang'e: You came all this way. Sit. Share this mooncake with me. Wu Gang joins them beneath the cinnamon tree.", "NEW JOURNEY")
 # Echo the journey's silver bell in a higher, softer register for the reunion.
 sound("bell", 1.33, -16.0)
 if not is_instance_valid(reunion_card):
  reunion_card=load("res://scripts/visuals/reunion_card.gd").new(self)
  overlay_root.add_child(reunion_card)
 reunion_card.show_starlight_bonus(finale_stars, format_result_number(starlight_points()))
 reunion_card.show();reunion_card.arrange();reunion_card.primary.grab_focus()
 panel.hide();message.hide()

func record_completion():
 record_story_attempt("reunion")

# C2399dw: the run history prints the outcome a run stored. Some of those are
# internal tokens ("level complete", "reunion", "discarded"); the rest are
# already sentences. Give the tokens their sentence case for display only.
func display_outcome(value: String) -> String:
 match value:
  "level complete": return "Cleared"
  "reunion": return "Reunion"
  "discarded": return "Discarded"
  "discarded for restart": return "Discarded for restart"
  "checkpoint retry": return "Checkpoint retry"
  "shadow checkpoint retry": return "Shadow checkpoint retry"
 return value

func record_story_attempt(outcome: String):
 if campaign_run_recorded: return
 campaign_run_recorded = true
 var record: Dictionary = stats.get("story",{"best":0,"distance":0,"treats":0,"seconds":0,"runs":0})
 record.best = maxi(int(record.get("best",0)),int(score))
 record.distance = maxi(int(record.get("distance",0)),int(distance))
 record.treats = maxi(int(record.get("treats",0)),collected)
 record.seconds = maxi(int(record.get("seconds",0)),int(elapsed))
 record.runs = int(record.get("runs",0))+1
 # W26 cycle 173: the reunion is the story's payoff but the record only
 # counted attempts - count completed journeys too (display only).
 if outcome == "reunion": record.reunions = int(record.get("reunions",0))+1
 stats.story = record
 add_run_totals()
 history.push_front({"mode":"story","score":int(score),"distance":int(distance),"treats":collected,"seconds":int(elapsed),"completed_at":Time.get_datetime_string_from_system(),"outcome":outcome,"level":level+1})
 history = history.slice(0,HISTORY_LIMIT)
 save_stats()

func guardian_combat() -> bool:
 return (mode == "story" and level == 5) or (mode == "mission" and mission_phase == 2)

func refresh_touch_controls():
 if not is_instance_valid(controls): return
 # Gestures cover movement, but have no FIRE equivalent. Keep that action reachable.
 # Scripted crossings do not accept movement; the Sea exit still does.
 controls.visible = running and not paused and (not unlock or playable_sea_exit()) and (options.buttons or guardian_combat())
 # C2236: the starlight bonus reads only LEFT/RIGHT ("LEFT/RIGHT UNDER
 # STARS · SAFE TO MISS") - the jump and slide pads stayed on screen doing
 # nothing, and hiding them hands their room to the two lane pads.
 for i in [0,1,3]: controls.get_child(i).visible = options.buttons and not (finale and i == 1)
 # C2237: SLIDE is shown by mode, but arches only spawn in story levels 2-4,
 # the frost crossing and chase - on the Meadow, the Dunes, the Palace and the
 # mochi phase the pad sat on screen doing nothing. Show it only where an arch
 # can actually arrive, and let the other pads take the room.
 var slide_level: bool = (mode == "story" and level in [2,3,4]) or (mode == "mission" and mission_phase == 1) or mode == "chase"
 controls.get_child(2).visible = options.buttons and slide_level and not finale
 # W26 cycle 192: FIRE glowed on through the starlight finale though shots
 # are inert once the guardian falls - hide it for the celebration.
 controls.get_child(4).visible = guardian_combat() and not finale

func refresh_track_palette() -> void:
 for hazard in entities:
  if not is_instance_valid(hazard) or not hazard.has_meta("action_cue"): continue
  var cue: Label3D = hazard.get_meta("action_cue")
  if not is_instance_valid(cue): continue
  var tint := hazard_color(cue.get_meta("palette_kind"))
  cue.modulate = tint
  if hazard.has_meta("palette_body"):
   hazard.material_override.albedo_color = tint

func apply_options():
 if visual_world_ready and visual_light_enabled != bool(options.light):
  apply_world(visual_world_index)
 apply_system_motion()
 if not feel_allowed(): clear_transient_feel()
 if not is_instance_valid(controls): return
 refresh_track_palette()
 refresh_touch_controls()
 controls.offset_top = -110 if options.large else -88
 for child in controls.get_children(): child.custom_minimum_size.y = 78 if options.large else 56
 hud.add_theme_font_size_override("font_size",14 if options.compact or (running and hud_has_extra_metrics()) else 17)
 if options.contrast:
  hud.add_theme_color_override("font_color",Color("ffffb0"))
 else: hud.add_theme_color_override("font_color",Color.WHITE)
 for guide in lane_guides: guide.visible = options.guides
 adapt_layout()
 for moon in moons: moon.visible = options.stars and running and not paused
 if sky_stars: sky_stars.visible = options.stars and not options.light and visual_world_index not in [1,2,3,5]
 if not ambient_star_allowed(): clear_ambient_star()
 if scenery: scenery.visible = not options.light and mode == "story" and level == 2 and visual_world_index!=2
 if animator: animator.speed_scale = anim_speed_scale()
 # C2310: serpents already on the track follow a mid-run reduced-motion change
 # instead of keeping the setting they were built with.
 for entity in entities:
  if is_instance_valid(entity) and entity.has_meta("serpent_anim"):
   dunes_serpent.refresh(entity)
 apply_bunny_tint(bunny)
 apply_runner_shape()
 for popup in popup_stack:
  var note := popup.find_child("MotionStatusNote", true, false) as Label
  if is_instance_valid(note): note.text = motion_status_text()

func motion_status_text() -> String:
 var effective := "Reduced motion is active." if reduced_motion() else "Full motion is active."
 if options.light and not reduced_motion(): effective += " Fewer visual effects is on."
 # C2307: reduced motion also holds the scenery and hazards still (C2400/C2400b),
 # so the note no longer describes it as only shake and score count-up.
 return effective + "\nSystem follows your device in a browser. Reduced skips shake and score count-up, and holds the runner, scenery and hazards still. Fewer visual effects holds the scenery still too."

func apply_runner_shape():
 bunny.visible = options.shape == "rabbit"
 runner_variant.visible = options.shape != "rabbit"
 if options.shape == "sphere":
  var sphere = SphereMesh.new()
  sphere.radius = 0.55
  sphere.height = 1.1
  runner_variant.mesh = sphere
 elif options.shape == "diamond":
  var mesh = ArrayMesh.new()
  var vertices = PackedVector3Array()
  var top = Vector3(0,0.65,0)
  var bottom = Vector3(0,-0.65,0)
  var ring = [Vector3(0.65,0,0),Vector3(0,0,0.65),Vector3(-0.65,0,0),Vector3(0,0,-0.65)]
  for i in range(4):
   var next = (i+1)%4
   vertices.append_array(PackedVector3Array([top,ring[next],ring[i],bottom,ring[i],ring[next]]))
  var arrays = []
  arrays.resize(Mesh.ARRAY_MAX)
  arrays[Mesh.ARRAY_VERTEX] = vertices
  var normals = PackedVector3Array()
  for i in range(0,vertices.size(),3):
   var normal = (vertices[i+2]-vertices[i]).cross(vertices[i+1]-vertices[i]).normalized()
   normals.append_array(PackedVector3Array([normal,normal,normal]))
  arrays[Mesh.ARRAY_NORMAL] = normals
  mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,arrays)
  runner_variant.mesh = mesh
 var color = RUNNER_TINTS.get(options.color, RUNNER_TINTS.pink)
 if options.gold and gold_unlocked: color = Color("ffdc78")
 runner_variant.material_override = material(color,true)

func apply_bunny_tint(node: Node):
 if node is MeshInstance3D:
  for i in range(node.get_surface_override_material_count()):
   var src = node.mesh.surface_get_material(i)
   if src is StandardMaterial3D and String(src.resource_name) in ["Bunny_Secondary", "Eye_White"]:
    var m = src.duplicate()
    if String(src.resource_name) == "Bunny_Secondary": m.albedo_color = RUNNER_TINTS.get(options.color, RUNNER_TINTS.pink)
    if String(src.resource_name) == "Eye_White" and options.gold and gold_unlocked:
     m.albedo_color = Color("ffdc78")
     m.vertex_color_use_as_albedo = false
     m.emission = Color("ffdc78")
    node.set_surface_override_material(i,m)
 for child in node.get_children(): apply_bunny_tint(child)

func suspend_popup_focus(node: Node, saved: Array):
 if node is Control and node.focus_mode != Control.FOCUS_NONE:
  saved.append([node,node.focus_mode])
  node.focus_mode = Control.FOCUS_NONE
 for child in node.get_children(): suspend_popup_focus(child,saved)

# C1897: a popup's ScrollContainer ignores the page keys the same way the card
# summary did, so How to Play could only be read by tabbing between its two
# buttons. Page and Home/End now read the open popup.
func popup_page_key(k: int) -> bool:
 if popup_stack.is_empty(): return false
 var scroll: ScrollContainer = null
 for c in popup_stack.back().get_children():
  if c is ScrollContainer:
   scroll = c
   break
 if scroll == null: return false
 var step: float = maxf(24.0, scroll.size.y * 0.85)
 match k:
  KEY_PAGEDOWN: scroll.scroll_vertical = int(scroll.scroll_vertical + step)
  KEY_PAGEUP: scroll.scroll_vertical = int(maxf(0.0, scroll.scroll_vertical - step))
  KEY_HOME: scroll.scroll_vertical = 0
  KEY_END: scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)
  _: return false
 return true

func popup_frame(title: String, wide: bool = false, compact: bool = false) -> VBoxContainer:
 var previous_focus = get_viewport().gui_get_focus_owner()
 var suspended: Array = []
 for child in overlay_root.get_children(): suspend_popup_focus(child,suspended)
 var blocker = Control.new()
 blocker.name = "PopupInputBlocker"
 blocker.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 blocker.mouse_filter = Control.MOUSE_FILTER_STOP
 overlay_root.add_child(blocker)
 var backdrop: ColorRect = null
 # C2399cf: a compact popup no longer covers the screen, so it needs a backdrop
 # of its own - otherwise the menu sits undimmed behind it and a button edge
 # lands right on the card's border.
 if compact:
  backdrop = ColorRect.new()
  backdrop.color = Color(0.02, 0.03, 0.06, 0.62)
  backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
  backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
  overlay_root.add_child(backdrop)
 var bg = PanelContainer.new()
 var style = StyleBoxFlat.new()
 style.bg_color = Color("121728")
 style.corner_radius_top_left = 16
 style.corner_radius_top_right = 16
 style.corner_radius_bottom_left = 16
 style.corner_radius_bottom_right = 16
 style.content_margin_left = 16
 style.content_margin_right = 16
 style.content_margin_top = 16
 style.content_margin_bottom = 16
 bg.add_theme_stylebox_override("panel",style)
 overlay_root.add_child(bg)
 popup_stack.append(bg)
 bg.tree_exiting.connect(func():
  popup_stack.erase(bg)
  blocker.queue_free()
  if backdrop != null and is_instance_valid(backdrop): backdrop.queue_free()
  for item in suspended:
   if is_instance_valid(item[0]): item[0].focus_mode = item[1]
  if is_instance_valid(previous_focus): previous_focus.grab_focus()
  show_storage_notice.call_deferred()
 )
 var scroll = ScrollContainer.new()
 scroll.follow_focus = true
 bg.add_child(scroll)
 # C1896: popups scroll too, and a pale default bar on the ink panel reads as
 # something left over. Give them the card's gold bar.
 style_scroll_bar(scroll.get_v_scroll_bar(), 10.0)
 var list = VBoxContainer.new()
 list.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
 list.add_theme_constant_override("separation",9)
 scroll.add_child(list)
 var arrange = func():
  var viewport_size = get_viewport().get_visible_rect().size
  # C1926: a text-heavy popup (How To Play) kept the 370px column on a wide
  # landscape screen, so its reference sections wrapped to 15-25 lines and the
  # document ran 7,490px tall. Wide popups may use up to 560px.
  var width = minf(560 if wide else 370,viewport_size.x-20)
  # C2228: the 690px frame cap left the bottom of a tall portrait phone empty
  # (64px on 390x844) while the settings list needed 2,540px of scrolling. Tall
  # screens now use the height they have, keeping a 20px bottom margin; anything
  # under 780px tall keeps the old 690 cap.
  var available_h = viewport_size.y-(40 if viewport_size.y < 650 else 90)
  var frame_h = available_h if viewport_size.y >= 780 else minf(690,available_h)
  # C2399cf: a short notice (the save warning is two lines and two buttons) used
  # to open inside the full-height frame, leaving most of a phone as empty panel.
  # A compact popup takes only the room its own content needs.
  if compact:
   frame_h = minf(frame_h, list.get_combined_minimum_size().y + 32.0)
  scroll.custom_minimum_size = Vector2(width-32,minf(650 if viewport_size.y < 780 else frame_h-32,viewport_size.y-(80 if viewport_size.y < 650 else 130)))
  # The themed scrollbar overlays the list by default. Keep it out of
  # the text and click targets, with a small clear gap even on portrait.
  list.custom_minimum_size.x = width - 32 - scroll.get_v_scroll_bar().get_combined_minimum_size().x - 6
  var frame_y: float = 20.0 if viewport_size.y < 650 else 70.0
  if compact: frame_y = maxf(20.0, (viewport_size.y - frame_h) * 0.5)
  bg.position = Vector2((viewport_size.x-width)/2, frame_y)
  bg.size = Vector2(width,frame_h)
 arrange.call()
 # The caller fills the list after this returns, so a compact frame re-measures
 # once its content is in place.
 if compact: list.minimum_size_changed.connect(func(): arrange.call_deferred())
 get_viewport().size_changed.connect(arrange)
 bg.tree_exiting.connect(func():
  if get_viewport().size_changed.is_connected(arrange): get_viewport().size_changed.disconnect(arrange)
 )
 var heading = Label.new()
 heading.text = title
 heading.add_theme_font_size_override("font_size",22)
 list.add_child(heading)
 var close = Button.new()
 close.text = "CLOSE"
 close.custom_minimum_size.y = 44
 close.pressed.connect(func(): bg.queue_free())
 list.add_child(close)
 close.grab_focus()
 return list

func open_settings():
 # C1928: the settings rows carry a label and a description line; in the 370px
 # column those descriptions wrap to two or three lines and the list ran
 # 2,540px tall. Use the wide frame the help popup uses (C1926).
 var list = popup_frame("SETTINGS - THIS BROWSER", true)
 var return_label := "BACK TO PAUSE MENU" if running and paused else "CLOSE SETTINGS"
 list.get_child(1).text = return_label
 # C1943: the list runs well past one screen, so the group headings double as
 # jump targets. The row is built here and filled by settings_heading() as each
 # group is created, because some groups depend on the platform.
 var settings_headings: Array[Label] = []
 var settings_jump := OptionButton.new()
 # C2235: the list holds section headings (SOUND, RUN STATS, ...), not
 # individual settings - the guide's equivalent already says SECTION.
 settings_jump.add_item("JUMP TO A SECTION")
 settings_jump.custom_minimum_size.y = 44
 settings_jump.visible = false
 var settings_scroll := list.get_parent() as ScrollContainer
 settings_scroll.get_parent().set_meta("controller_page_picker", settings_jump)
 settings_scroll.get_parent().set_meta("controller_visible_page_focus", true)
 settings_scroll.get_parent().set_meta("keyboard_visible_page_focus", true)
 settings_scroll.get_parent().set_meta("controller_menu_back", true)
 enable_popup_reading_focus(settings_scroll)
 settings_jump.item_selected.connect(func(index: int):
  if index <= 0 or index > settings_headings.size(): return
  var heading := settings_headings[index - 1]
  # C2400dy: land with a little air above the heading, the same rule the guide's
  # jump follows (C2400dj). Flush against the frame's top edge the heading reads
  # as clipped, and it is the only thing telling the player the jump worked.
  settings_scroll.scroll_vertical = maxi(0, int(heading.position.y) - 10)
  # These are scroll commands, so the same destination must work again.
  settings_jump.select(0)
  # The dropdown is now above the viewport. Move focus to the first setting
  # in the chosen group after the dropdown's popup has finished closing.
  var end := settings_headings[index].get_index() if index < settings_headings.size() else list.get_child_count()
  for i in range(heading.get_index() + 1, end):
   var setting := list.get_child(i) as BaseButton
   if setting and setting.visible and not setting.disabled and setting.focus_mode != Control.FOCUS_NONE:
    setting.grab_focus.call_deferred()
    break
 )
 list.add_child(settings_jump)
 list.move_child(settings_jump, 2)
 storage_warning_label(list)
 var apply_note = Label.new()
 apply_note.text = "Settings save as you go.\nRun-start hints take effect next run."
 apply_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(apply_note)
 var help = Button.new()
 help.text = "HOW TO PLAY"
 help.custom_minimum_size.y = 44
 help.pressed.connect(func(): load("res://scripts/visuals/how_to_play.gd").open(self))
 list.add_child(help)
 var credits = Button.new()
 credits.text = "ART CREDITS"
 credits.custom_minimum_size.y = 44
 credits.pressed.connect(func(): load("res://scripts/visuals/art_credits.gd").open(self))
 list.add_child(credits)
 settings_heading(list, "SOUND", settings_headings, settings_jump)
 var settings_sound := Button.new()
 settings_sound.name = "SettingsSound"
 settings_sound.custom_minimum_size.y = 44
 var refresh_sound_button := func():
  settings_sound.text = sound_button.text
  settings_sound.icon = sound_button.icon
 refresh_sound_button.call()
 settings_sound.pressed.connect(func():
  toggle_sound()
  refresh_sound_button.call()
 )
 list.add_child(settings_sound)
 var settings_volume := CheckButton.new()
 settings_volume.name = "SettingsVolume"
 settings_volume.text = "Low sound volume"
 settings_volume.custom_minimum_size.y = 42
 settings_volume.button_pressed = options.get("volume","full") == "low"
 settings_volume.toggled.connect(func(on):
  options.volume = "low" if on else "full"
  save_options()
  # C2082: the sound button names the level it will play at.
  sound_button.text = sound_button_label()
  refresh_sound_button.call()
  # The running track changes level now, not at the next track swap.
  apply_cue_volume()
  if is_instance_valid(music_player): music_player.volume_db = -16.0 + volume_offset() - 24.0 * music_fade_t
  # A soft confirmation so the new level is audible right away.
  if options.sound: sound("coin", 1.47, -18.0)
 )
 list.add_child(settings_volume)
 var settings_music := CheckButton.new()
 settings_music.name = "SettingsMusic"
 settings_music.text = "Music off"
 settings_music.custom_minimum_size.y = 42
 settings_music.button_pressed = options.get("nomusic", false)
 settings_music.toggled.connect(func(on):
  options["nomusic"] = on
  save_options()
  if on:
   # Silence the track now, keeping every run cue.
   if is_instance_valid(music_player) and music_player.playing:
    saved_music_position = music_player.get_playback_position()
    music_player.stop()
  elif options.sound and running and not paused:
   resume_music()
  # A soft confirmation so the change is audible right away.
  if options.sound: sound("coin", 1.47, -18.0)
 )
 list.add_child(settings_music)
 var music_note := Label.new()
 music_note.text = "Music off keeps every run cue and silences the score."
 music_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(music_note)
 var sound_note := Label.new()
 sound_note.text = "Sound starts off each time you open the game.\nVolume applies to music and run cues."
 sound_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(sound_note)
 var display_heading = settings_heading(list, "RUN CUES AND SCENERY", settings_headings, settings_jump)
 for entry in [["stars","Show moons and sky stars"],["guides","Show lane dividers"],["banners","Run-start hints"],["bigcues","Bigger action words"],["softercreep","Softer Shadow dimming"],["cbsafe","Colorblind-friendly hazard colors"],["light","Fewer visual effects"]]:
  var key: String = entry[0]
  if key == "light":
   var motion_heading = settings_heading(list, "MOTION AND EFFECTS", settings_headings, settings_jump)
  var button = CheckButton.new()
  button.text = entry[1]
  button.button_pressed = options[key]
  button.custom_minimum_size.y = 42
  button.toggled.connect(func(on): options[key] = on; save_options(); apply_options())
  list.add_child(button)
  if key == "stars":
   var sky_note = Label.new()
   sky_note.text = "Off: hides moons and sky stars.\nMoons only: leave on and turn on Fewer visual effects.\nGuardian bonus stars still appear."
   sky_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(sky_note)
  if key == "guides":
   var guide_note = Label.new()
   guide_note.text = "Off: hides the two inner lines.\nRoad edges and controls stay."
   guide_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(guide_note)
  if key == "banners":
   var banner_note = Label.new()
   banner_note.text = "Off: the next run's tip clears faster.\nStory lines and run notices stay."
   banner_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(banner_note)
  if key == "cbsafe":
   var palette_preview := HBoxContainer.new()
   palette_preview.name = "HazardColorPreview"
   palette_preview.alignment = BoxContainer.ALIGNMENT_CENTER
   palette_preview.add_theme_constant_override("separation", 12)
   var chips: Dictionary = {}
   for cue in [["low", "JUMP"], ["beam", "SLIDE"], ["tall", "DODGE"]]:
    var pair := HBoxContainer.new()
    var chip := ColorRect.new()
    chip.custom_minimum_size = Vector2(8, 8)
    chip.size_flags_vertical = Control.SIZE_SHRINK_CENTER
    chip.mouse_filter = Control.MOUSE_FILTER_IGNORE
    pair.add_child(chip)
    chips[cue[0]] = chip
    var word := Label.new()
    word.text = cue[1]
    pair.add_child(word)
    palette_preview.add_child(pair)
   var refresh_palette := func():
    for kind in chips: chips[kind].color = hazard_color(kind)
   refresh_palette.call()
   button.toggled.connect(func(_on): refresh_palette.call())
   list.add_child(palette_preview)
   var palette_note = Label.new()
   palette_note.text = "Hazard words stay the same."
   palette_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(palette_note)
  if key == "light":
   var effects_note = Label.new()
   # C2312: the note under the toggle named only two of the three things the
   # setting now does - C2311 made it hold the scenery still as well.
   effects_note.text = "Skips camera shake and score count-up.\nHolds the scenery still too."
   effects_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(effects_note)
 # C2233: the dropdowns were 39px tall while every button around them is 44 -
 # under the 44px touch-target size the rest of the settings already meet.
 var motion_choice = OptionButton.new()
 motion_choice.custom_minimum_size.y = 44
 for label in ["Motion: system preference","Motion: full","Motion: reduced"]: motion_choice.add_item(label)
 motion_choice.selected = 0 if options.motion_system else 2 if options.motion else 1
 motion_choice.item_selected.connect(func(i):
  options.motion_system = i == 0
  options.motion = i == 2
  if OS.has_feature("web"): JavaScriptBridge.eval("try{localStorage.setItem('neonrush_godot_motion','%s')}catch(e){}" % ["system","full","reduced"][i],true)
  save_options()
  apply_options()
 )
 list.add_child(motion_choice)
 var motion_note = Label.new()
 motion_note.name = "MotionStatusNote"
 motion_note.text = motion_status_text()
 motion_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(motion_note)
 var stats_heading = settings_heading(list, "RUN STATS", settings_headings, settings_jump)
 var stats_preview = Label.new()
 stats_preview.name = "RunStatsPreview"
 # C2038: C2018 tightened the live distance cell ("268m"), but this preview
 # still showed "48 m" - the sample has to read like the HUD it previews.
 stats_preview.text = "Preview: CLASSIC  120 pts\n48m  3 treats  12s"
 stats_preview.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 var update_stats_preview := func():
  stats_preview.add_theme_color_override("font_color",hud.get_theme_color("font_color"))
  stats_preview.add_theme_font_size_override("font_size",14 if options.compact else 17)
 for entry in [["contrast","Yellow run stats text"],["compact","Smaller run stats text"]]:
  var key: String = entry[0]
  var button = CheckButton.new()
  button.text = entry[1]
  button.button_pressed = options[key]
  button.custom_minimum_size.y = 42
  button.toggled.connect(func(on):
   options[key] = on
   save_options()
   apply_options()
   update_stats_preview.call()
  )
  list.add_child(button)
  if key == "contrast":
   var contrast_note = Label.new()
   contrast_note.text = "Off: white. On: pale yellow.\nOnly the run stats change."
   contrast_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(contrast_note)
 list.add_child(stats_preview)
 var stats_note = Label.new()
 stats_note.text = "The same counters, in smaller text.\nChase, Shadow Comet and Guardian fights already use the smaller size."
 stats_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(stats_note)
 var touch_heading = settings_heading(list, "TOUCH LAYOUT", settings_headings, settings_jump)
 for entry in [["buttons","Movement buttons"],["large","Taller touch buttons"],["tap","Tap to jump"]]:
  var key: String = entry[0]
  var button = CheckButton.new()
  button.text = entry[1]
  button.button_pressed = options[key]
  button.custom_minimum_size.y = 42
  button.toggled.connect(func(on):
   options[key] = on
   save_options()
   apply_options()
   if key == "buttons":
    if running and paused and discard_pending.is_empty():
     var summary := ""
     if mode == "mission": summary = pause_mission_summary()
     elif playable_sea_exit(): summary = story_crossing_pause_summary()
     elif mode == "story" and level == 5: summary = story_guardian_pause_summary()
     if not summary.is_empty():
      # C2400ds: this rebuild is a pause card too, so it follows the same rule
      # the card follows when it opens (C2400bm) - on a touch device it names
      # only the controls the player has.
      message.text = touch_hint_text(summary, touch_hints())
      adapt_layout()
    elif mode == "mission" and not running and opening_card.visible:
     message.text = illustrated_menu_text()
     adapt_layout()
  )
  list.add_child(button)
  if key == "buttons":
   var movement_note = Label.new()
   movement_note.text = "Off: swipes and keys still work.\nGuardian fights: tap FIRE or press F."
   movement_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(movement_note)
  if key == "large":
   var size_note = Label.new()
   size_note.text = "Buttons get taller, not wider.\nFIRE gets taller on its own too."
   size_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(size_note)
  if key == "tap":
   var tap_note = Label.new()
   tap_note.text = "On: tap between the top and bottom controls to jump on release.\nOff: swipe up still jumps."
   tap_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
   list.add_child(tap_note)
 var hand = OptionButton.new()
 hand.custom_minimum_size.y = 44
 for title in ["Button position: centered","Button position: left","Button position: right"]: hand.add_item(title)
 hand.selected = ["center","left","right"].find(options.hand)
 hand.item_selected.connect(func(i): options.hand = ["center","left","right"][i]; save_options(); apply_options())
 list.add_child(hand)
 var hand_note = Label.new()
 hand_note.name = "HandPositionNote"
 hand_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(hand_note)
 var refresh_hand_note := func():
  # A move of less than one 24px icon width from center is easy to miss.
  var space := get_viewport().get_visible_rect().size.x - TOUCH_SIDE_WIDTH - 2.0 * TOUCH_EDGE
  hand_note.text = "Movement buttons have little room to shift here.\nFIRE still shifts when shown on its own." if space < 48.0 else "Bring buttons to either side.\nFIRE follows with Movement buttons off."
 refresh_hand_note.call()
 # The note width follows the popup through the same breakpoint.
 hand_note.resized.connect(refresh_hand_note)
 var sensitivity = OptionButton.new()
 sensitivity.custom_minimum_size.y = 44
 for label in ["Lane change: short swipe","Lane change: standard swipe","Lane change: long swipe"]: sensitivity.add_item(label)
 sensitivity.selected = [30,45,65].find(int(options.swipe))
 sensitivity.item_selected.connect(func(i): options.swipe = [30,45,65][i]; save_options())
 list.add_child(sensitivity)
 var swipe_note = Label.new()
 swipe_note.text = "Short: less finger travel. Long: fewer accidental lane changes.\nLift your finger after one lane. Jump and slide swipes stay the same."
 swipe_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(swipe_note)
 var runner_heading = settings_heading(list, "RUNNER APPEARANCE", settings_headings, settings_jump)
 var colors = OptionButton.new()
 colors.custom_minimum_size.y = 44
 for key in ["pink", "mint", "violet"]:
  var swatch := Image.create_empty(16, 16, false, Image.FORMAT_RGBA8)
  swatch.fill_rect(Rect2i(1, 0, 14, 16), RUNNER_TINTS[key])
  swatch.fill_rect(Rect2i(0, 1, 16, 14), RUNNER_TINTS[key])
  colors.add_icon_item(ImageTexture.create_from_image(swatch), "Runner tint: " + key)
 colors.selected = ["pink","mint","violet"].find(options.color)
 colors.item_selected.connect(func(i): options.color = ["pink","mint","violet"][i]; save_options(); apply_options())
 list.add_child(colors)
 var tint_note = Label.new()
 tint_note.name = "GoldTintNote"
 tint_note.text = "Your tint stays selected under Gold. Turn off Gold accents to see it."
 tint_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 var refresh_tint_note := func():
  tint_note.visible = gold_unlocked and options.gold and options.shape in ["sphere", "diamond"]
 refresh_tint_note.call()
 list.add_child(tint_note)
 var shape_choice = OptionButton.new()
 shape_choice.custom_minimum_size.y = 44
 for label in ["Runner: Moon Rabbit","Runner: Sphere","Runner: Diamond"]: shape_choice.add_item(label)
 shape_choice.selected = ["rabbit","sphere","diamond"].find(options.shape)
 shape_choice.item_selected.connect(func(i):
  options.shape = ["rabbit","sphere","diamond"][i]
  save_options()
  apply_options()
  refresh_tint_note.call()
 )
 list.add_child(shape_choice)
 var shape_note = Label.new()
 shape_note.text = "Runner shape changes the look, not how you move or take hits."
 shape_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(shape_note)
 var gold = CheckButton.new()
 gold.text = "Gold accents" if gold_unlocked else "Gold accents (locked)"
 gold.disabled = not gold_unlocked
 gold.button_pressed = options.gold and gold_unlocked
 gold.toggled.connect(func(on):
  options.gold = on
  save_options()
  apply_options()
  refresh_tint_note.call()
 )
 list.add_child(gold)
 if not gold_unlocked:
  var gold_hint = Label.new()
  var gold_context := "Modes: CHILL, CLASSIC, RUSH or CHASE."
  if running and paused and mode in ["easy", "normal", "hard", "chase"]:
   var remaining := gold_remaining_text(maxi(0, 250 - int(distance)), maxi(0, 10 - collected))
   if not remaining.is_empty(): gold_context = "This run: %s to go." % remaining
  gold_hint.text = "In one run: reach 250m and collect 10 treats.\n%s\nGold turns on while you're still running. You can turn it off here after unlocking it." % gold_context
  gold_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  list.add_child(gold_hint)
 else:
  var gold_note = Label.new()
  gold_note.text = "Moon Rabbit: gold eyes only.\nSphere or Diamond: all gold."
  gold_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  list.add_child(gold_note)
 var back_to_top := Button.new()
 back_to_top.name = "SettingsBackToTop"
 back_to_top.text = "BACK TO TOP"
 back_to_top.custom_minimum_size.y = 44
 back_to_top.pressed.connect(func():
  settings_scroll.scroll_vertical = 0
  settings_jump.grab_focus()
 )
 list.add_child(back_to_top)
 var footer = Button.new()
 footer.text = return_label
 footer.custom_minimum_size.y = 44
 footer.pressed.connect(func(): list.get_parent().get_parent().queue_free())
 list.add_child(footer)
 var safe_space = Control.new()
 safe_space.custom_minimum_size.y = 24
 list.add_child(safe_space)
 NeonHudTheme.style_popup(list)
 NeonHudTheme.style_hud(stats_preview)
 update_stats_preview.call()
 watch_popup_fit(list)

func settings_heading(list: VBoxContainer, text: String, headings: Array, jump: OptionButton) -> Label:
 var heading := Label.new()
 heading.text = text
 heading.add_theme_font_size_override("font_size", 18)
 list.add_child(heading)
 headings.append(heading)
 if jump != null:
  jump.add_item(text)
  jump.visible = headings.size() > 1
 return heading

func mode_records_text(key: String, record: Dictionary) -> String:
 var name := display_mode(key)
 var lines := PackedStringArray([name])
 var attempts := int(record.get("runs", 0))
 var best := int(record.get("best", 0))
 var longest := int(record.get("distance", 0))
 var most_treats := int(record.get("treats", 0))
 var longest_time := int(record.get("seconds", 0))
 # Old saves can have a standalone score or distance record with no attempt
 # count. Their other zeroes are defaults, not recorded measurements.
 if attempts > 0 or best > 0: lines.append("Best score: %s pts" % format_result_number(best))
 if attempts > 0 or longest > 0: lines.append("Longest distance: %sm" % format_result_number(longest))
 if attempts > 0 or most_treats > 0: lines.append("Most treats: %s" % format_result_number(most_treats))
 if attempts > 0 or longest_time > 0: lines.append("Longest time: %s" % format_hud_elapsed(longest_time))
 if attempts > 0:
  lines.append("Recorded %s: %s" % ["level attempts" if key == "story" else "attempts", format_result_number(attempts)])
 var text := "\n".join(lines)
 # W26 cycle 165: the daily's last clear and streak only showed on the picker
 # and the clear beat - the stats record now names them too. Display only.
 if key == "story" and int(record.get("reunions",0)) > 0:
  text += "\nJourneys completed: %s" % format_result_number(int(record.get("reunions",0)))
 if key in ["easy","normal","hard","chase"] and int(record.get("near_best",0)) >= 3:
  text += "\nBest near-miss streak: x%s" % format_result_number(int(record.get("near_best",0)))
 # C2037: the results card and the picker call these "gold runs"; the records
 # block called them "gold goals met" - one count, one name.
 # C2201: the gold count and the fastest gold are one fact about one goal, so
 # they share a line instead of adding a ninth line to a busy mode block.
 var gold_runs := int(record.get("golds",0))
 var gold_fastest := int(record.get("gold_fastest",0))
 if key in ["easy","normal","hard","chase"] and gold_runs > 0:
  text += "\nGold runs: %s" % format_result_number(gold_runs)
  if gold_fastest > 0: text += " · fastest %s" % format_hud_elapsed(gold_fastest)
 elif key in ["easy","normal","hard","chase"] and gold_fastest > 0:
  text += "\nFastest gold: %s" % format_hud_elapsed(gold_fastest)
 if key == "mission" and int(record.get("completions",0)) > 0:
  text += "\nMissions completed: %s" % format_result_number(int(record.get("completions",0)))
 if key == "chase" and float(record.get("closest",0.0)) > 0.0:
  text += "\nClosest Shadow survived: %.1fm" % shadow_gap_readout(float(record.get("closest",0.0)))
 if key == "mission" and int(record.get("fastest",0)) > 0:
  text += "\nFastest clear: %s" % format_hud_elapsed(int(record.get("fastest",0)))
 if key == "daily":
  var last_clear := str(stats.get("daily_last_date", ""))
  var streak := int(stats.get("daily_streak", 0)) if last_clear != "" else 0
  var best_streak := int(record.get("best_streak", 0))
  if last_clear != "":
   text += "\nLast clear: " + friendly_run_date(last_clear)
   var yesterday := date_days_ago(1)
   var active_streak := last_clear in [daily_date(), yesterday]
   if streak > 0:
    var days_text := "1 day" if streak == 1 else "%d days" % streak
    text += "\n%s: %s" % ["Current streak" if active_streak else "Streak at last clear", days_text]
    # C2083: name the best streak the player has reached when it beats the live one.
    if best_streak > streak:
     text += "\nLongest streak: %d days" % best_streak
    if last_clear < yesterday:
     text += "\nClear %dm today to restart at day 1." % DAILY_GOAL
    elif last_clear == yesterday:
     var next_day := format_result_number(streak + 1)
     if best_streak == streak + 1:
      text += "\nClear today to match your %s-day record." % next_day
     elif best_streak == streak:
      text += "\nClear today for a new %s-day record." % next_day
     else:
      text += "\nClear today to reach day %s." % next_day
  if streak <= 0 and best_streak > 0:
   # A saved personal best is still a record without a last-clear date.
   text += "\nLongest streak: %s" % ("1 day" if best_streak == 1 else "%d days" % best_streak)
  elif last_clear == "" and best_streak <= 0 and attempts > 0:
   text += "\nNo clear yet. Reach %dm for day 1." % DAILY_GOAL
 return "%s: No records yet" % name if text == name else text

# W26 cycle 104: tracked playtime read as raw seconds ("152340 seconds")
# - format it as h/m so the totals line stays readable as it grows.
func fmt_playtime(sec: int) -> String:
 if sec < 60: return "%ds" % sec
 if sec < 3600: return "%dm %02ds" % [sec / 60, sec % 60]
 return "%dh %02dm" % [sec / 3600, (sec % 3600) / 60]

func open_stats(focus_export: bool = false):
 # C1930: the stats popup is all wrapped paragraphs (recent runs, records,
 # export note); the wide frame keeps those lines from wrapping.
 var list = popup_frame("THIS BROWSER STATS", true)
 var history_jump: Button
 var scroll := list.get_parent() as ScrollContainer
 var close := list.get_child(1) as Button
 var show_stats_overview := func():
  close.grab_focus()
  scroll.scroll_vertical = 0
 storage_warning_label(list)
 var totals_label = Label.new()
 totals_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 var no_totals: bool = totals.runs == 0 and totals.distance == 0 and totals.treats == 0 and totals.seconds == 0
 if no_totals:
  # C2399en: a player whose old-build runs were imported has history but no
  # engine totals, so the old line ("no run totals yet, finish a run") sat right
  # above a populated RECENT RUNS list and read as if the runs below were lost.
  if history.is_empty():
   totals_label.text = "No run totals yet. Finish a run to start tracking them."
  else:
   totals_label.text = "Run totals start with your next run. Earlier runs still appear below."
 else:
  var attempts := "1 recorded attempt" if totals.runs == 1 else "%s recorded attempts" % format_result_number(totals.runs)
  var scope_label := str(totals_scope)
  if scope_label == "Legacy totals + new engine attempts":
   scope_label = "Includes totals from before the game update"
  elif scope_label == "Tracked from this engine update":
   var since_text := totals_since_text()
   if since_text != "": scope_label = "Totals tracked since %s" % since_text
   elif totals.has("since"): scope_label = "Tracking start date unavailable"
   else: scope_label = "Totals tracked since the game update"
  # C1936: the first line already names the scope, so the run-time line said
  # "since the game update" a second time in the same block.
  totals_label.text = "%s\n%s\n%sm · %s\nRun time: %s" % [scope_label,attempts,format_result_number(totals.distance),treat_count_text(int(totals.treats), "\u00a0"),fmt_playtime(totals.seconds)]
 # C2205: the overview named lifetime totals and per-mode records but never
 # how today went, so a player could not tell a strong session from an old one.
 # The newest rows are always in the saved history, so today is never truncated.
 var today_runs: Array = []
 for row in history:
  if not row is Dictionary: continue
  if history_run_stamp(str(row.get("completed_at", ""))).begins_with("today"): today_runs.append(row)
 if not today_runs.is_empty():
  var today_best := 0
  for row in today_runs: today_best = maxi(today_best, int(row.get("score", 0)))
  var today_count := "%d run" % today_runs.size() if today_runs.size() == 1 else "%s runs" % format_result_number(today_runs.size())
  totals_label.text += "\nToday: %s · best %s pts" % [today_count, format_result_number(today_best)]
 list.add_child(totals_label)
 # W26 cycle 85: recent-run history - the last 5 recorded attempts up top,
 # so the popup shows how runs are trending, not only lifetime records.
 if not history.is_empty():
  var recent = Label.new()
  recent.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  recent.add_theme_font_size_override("font_size",15)
  var recent_lines: PackedStringArray = []
  for entry in history.slice(0, 5):
   if not entry is Dictionary: continue
   # C1931: the compact recent-runs list dropped when each run happened, so a
   # player had to open the full history to tell a fresh run from an old one.
   var when := history_run_stamp(str(entry.get("completed_at","")))
   # C1954: a story row in the compact list named no level, so two runs of
   # different chapters looked identical at a glance.
   var mode_tag := display_mode(str(entry.get("mode","")))
   if str(entry.get("mode","")) == "story" and entry.has("level"):
    mode_tag += " L%d" % clampi(int(entry.get("level",1)), 1, LEVEL_NAMES.size())
    var story_outcome := str(entry.get("outcome", ""))
    if story_outcome == "level complete": mode_tag += "\u00a0CLEAR"
    elif story_outcome == "reunion": mode_tag += "\u00a0REUNION"
   elif str(entry.get("mode", "")) == "daily":
    var daily_outcome := str(entry.get("outcome", ""))
    if daily_outcome == DAILY_REPLAY_FINISH_OUTCOME or daily_outcome.begins_with(DAILY_REPLAY_HIT_PREFIX):
     mode_tag = "DAILY\u00a0REPLAY"
    elif daily_outcome in [DAILY_CLEAR_OUTCOME, DAILY_PRIOR_CLEAR_OUTCOME]:
     mode_tag = "DAILY\u00a0CLEAR"
   elif str(entry.get("mode", "")) == "mission":
    var mission_outcome := str(entry.get("outcome", ""))
    # A clear remains a clear when the player leaves optional Starlight early.
    # Mark only saved clears, never infer one from a high score or distance.
    if mission_outcome.begins_with("Mission complete! ") or mission_outcome.begins_with("Mission cleared · "):
     mode_tag = "MISSION\u00a0CLEAR"
   # C2021: these rows printed raw numbers ("4200 pts") while every other
   # readout in the game groups thousands ("4,200 pts") - same number, two
   # spellings, in the same popup as the records block below.
   var recent_best := int(stats.get(str(entry.get("mode","")), {}).get("best", 0))
   var recent_longest := int(stats.get(str(entry.get("mode","")), {}).get("distance", 0))
   # C2207: the marks and the stamp rode the end of the metrics line, so at
   # 320 a wrapped row left a bare separator hanging at the break. They
   # print on a line of their own, as the full history rows do.
   var recent_marks := PackedStringArray()
   if entry.get("gold") == true: recent_marks.append("GOLD")
   if recent_best > 0 and int(entry.get("score",0)) == recent_best: recent_marks.append("BEST")
   if recent_longest > 0 and int(entry.get("distance",0)) == recent_longest: recent_marks.append("LONGEST")
   if when != "": recent_marks.append(when)
   recent_lines.append("%s  %s" % [mode_tag, history_run_metrics(entry)])
   if not recent_marks.is_empty(): recent_lines.append(" \u00b7 ".join(recent_marks))
  # C1932: the list quietly stopped at five runs, so a player with a long
  # history could take those five for all of it. Name the cut in the heading,
  # the way the full history popup names its own ("Showing 5 of 12").
  recent.text = "RECENT RUNS\n"
  # C2207: a run can print two lines now, so count runs, not lines.
  var shown_runs := mini(5, history.size())
  if history.size() >= HISTORY_LIMIT:
   recent.text = "RECENT RUNS \u00b7 %d of latest %d\n" % [shown_runs, history.size()]
  elif history.size() > shown_runs:
   recent.text = "RECENT RUNS \u00b7 %d of %d\n" % [shown_runs, history.size()]
  for recent_line in recent_lines:
   recent.text += recent_line + "\n"
  list.add_child(recent)
  history_jump = Button.new()
  history_jump.text = "VIEW FULL RUN HISTORY"
  history_jump.custom_minimum_size.y = 44
  list.add_child(history_jump)
 var records = Label.new()
 records.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 records.text = "Independent records, not one attempt.\nStory counts level attempts, not full journeys.\n\n"
 # C1933: on a fresh browser every mode printed its own "No records yet", seven
 # near-identical lines (447px of panel) saying nothing. One line says it once;
 # the per-mode breakdown comes back the moment any mode has a record.
 var record_blocks: PackedStringArray = []
 var empty_modes: PackedStringArray = []
 for key in mode_names:
  var block := mode_records_text(key, stats.get(key,{}))
  if block == "%s: No records yet" % display_mode(key):
   empty_modes.append(display_mode(key))
  else:
   record_blocks.append(block)
 # C1934: a mode with no record used to print its own block between the modes
 # that had one, so five "No records yet" panels split the real records apart.
 # The modes that do have records come first; the rest are named on one line.
 for block in record_blocks:
  records.text += block + "\n\n"
 if record_blocks.is_empty() and not no_totals:
  records.text += "No records yet in any mode. Finish a run to set your first.\n\n"
 elif record_blocks.is_empty():
  # C1945: with no totals either, the line above already invites the first run;
  # a second "no records yet" prompt under it said the same thing twice.
  records.text = ""
 elif not empty_modes.is_empty():
  records.text += "No records yet: %s.\n\n" % ", ".join(empty_modes)
 if not record_blocks.is_empty():
  var records_jump := Button.new()
  records_jump.text = "VIEW MODE RECORDS"
  records_jump.custom_minimum_size.y = 44
  list.add_child(records_jump)
  list.move_child(records_jump, totals_label.get_index() + 1)
  var records_heading := Label.new()
  records_heading.text = "MODE RECORDS"
  records_heading.focus_mode = Control.FOCUS_CLICK
  records_heading.add_theme_font_size_override("font_size", 18)
  var heading_focus := StyleBoxFlat.new()
  heading_focus.draw_center = false
  heading_focus.border_width_bottom = 2
  heading_focus.border_color = NeonHudTheme.ACCENT
  records_heading.add_theme_stylebox_override("focus", heading_focus)
  list.add_child(records_heading)
  records_jump.pressed.connect(func():
   var target := scroll.scroll_vertical + floori(records_heading.get_global_rect().position.y - scroll.get_global_rect().position.y)
   # A focus change must not scroll to the heading's old screen position.
   var followed := scroll.follow_focus
   scroll.follow_focus = false
   records_heading.grab_focus()
   scroll.follow_focus = followed
   scroll.scroll_vertical = target
  )
 records.add_theme_font_size_override("font_size",15)
 list.add_child(records)
 var export_note = Label.new()
 var has_record_summary := not no_totals or not record_blocks.is_empty()
 var export_count := history.size()
 if export_count == 0:
  var empty_export := "No individual runs saved." if has_record_summary else "No attempts yet."
  export_note.text = "JSON: Records and totals. %s\nCSV: Column headers only." % empty_export
 elif export_count == 1:
  export_note.text = "JSON: Records, totals and 1 recorded attempt.\nCSV: The same attempt for a spreadsheet."
 else:
  var recent_attempts := "your latest %d" % export_count if export_count >= HISTORY_LIMIT else str(export_count)
  export_note.text = "JSON: Records, totals and %s recorded attempts.\nCSV: The same attempts for a spreadsheet." % recent_attempts
 export_note.text += "\nNeither restores your Story save or settings."
 export_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 list.add_child(export_note)
 var exports = HBoxContainer.new()
 # W26 cycle 110: the export buttons fired silently - name what was saved,
 # or that it failed (the non-web file write can).
 var export_status = Label.new()
 export_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 for kind in ["JSON","CSV"]:
  var button = Button.new()
  button.text = "EXPORT " + kind
  button.custom_minimum_size.y = 44
  button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
  button.pressed.connect(func():
   var filename = "neon-rush-stats." + kind.to_lower()
   export_status.add_theme_color_override("font_color", NeonHudTheme.TEXT_MAIN)
   if not export_stats(kind):
    export_status.add_theme_color_override("font_color", NeonHudTheme.ACCENT)
    export_status.text = "%s export failed. No new file saved.\n" % kind + "Check free space and write access to the game data folder, then retry."
   else:
    if OS.has_feature("web"):
     export_status.text = "Download requested: " + filename
    else:
     export_status.text = "Saved %s in the game data folder." % filename
    var attempt_count := history.size()
    if attempt_count > 0:
     export_status.text += "\n%d recorded %s included." % [attempt_count, "attempt" if attempt_count == 1 else "attempts"]
    elif kind == "CSV":
     export_status.text += "\nNo individual runs saved. The CSV has only column headers." if has_record_summary else "\nNo recorded attempts yet. The CSV has only column headers."
    else:
     export_status.text += "\nNo recorded attempts included."
   reveal_export_result(scroll, exports, export_status)
  )
  exports.add_child(button)
 list.add_child(exports)
 export_status.add_theme_font_size_override("font_size",14)
 list.add_child(export_status)
 var history_top: Button
 if history_jump != null or focus_export:
  history_top = Button.new()
  history_top.text = "BACK TO STATS OVERVIEW"
  history_top.custom_minimum_size.y = 44
  history_top.pressed.connect(show_stats_overview)
  list.add_child(history_top)
 # C2044: the filter, sort and show-all controls sat above the only "RUN
 # HISTORY" text, which was inside the row list - the controls came before
 # the heading they belong to. The heading is its own line above them now.
 var history_heading := Label.new()
 history_heading.text = "RUN HISTORY"
 history_heading.add_theme_font_size_override("font_size", 18)
 list.add_child(history_heading)
 var filter = OptionButton.new()
 filter.custom_minimum_size.y = 44 # C2234: same 44px touch target as the settings rows
 filter.add_item("History: all modes")
 # An empty history gives every mode the same answer. Skip the no-op picker.
 filter.visible = not history.is_empty()
 var history_counts := {}
 for row in history:
  var key := str(row.get("mode", ""))
  history_counts[key] = int(history_counts.get(key, 0)) + 1
 for key in mode_names:
  filter.add_item("%s (%d)" % [display_mode(key), int(history_counts.get(key, 0))])
 list.add_child(filter)
 if history_jump != null:
  history_jump.pressed.connect(func():
   filter.grab_focus()
   scroll.scroll_vertical = int(history_top.position.y)
  )
 var order = OptionButton.new()
 order.custom_minimum_size.y = 44 # C2234: same 44px touch target as the settings rows
 for title in ["Newest","Top score","Longest distance","Most treats","Longest survival"]: order.add_item(title)
 list.add_child(order)
 # Both pickers keep control of Back and shoulders while their menus are open.
 var stats_popup := scroll.get_parent()
 stats_popup.set_meta("controller_page_pickers", [filter, order])
 stats_popup.set_meta("controller_menu_back", true)
 stats_popup.set_meta("controller_visible_page_focus", true)
 stats_popup.set_meta("keyboard_visible_page_focus", true)
 enable_popup_reading_focus(scroll)
 var limit = CheckButton.new()
 list.add_child(limit)
 var history_label = Label.new()
 history_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 history_label.add_theme_font_size_override("font_size",14)
 list.add_child(history_label)
 var clear_filter = Button.new()
 clear_filter.text = "SHOW RUNS FROM ALL MODES"
 clear_filter.custom_minimum_size.y = 44
 list.add_child(clear_filter)
 var refresh = func(reset_view := false):
  var rows = history.duplicate()
  if filter.selected > 0: rows = rows.filter(func(r): return r.mode == mode_names[filter.selected-1])
  # Sorting has no effect with zero or one match. Keep the selected
  # order so it comes back when the player returns to a longer list.
  var can_sort: bool = rows.size() > 1
  if not can_sort and order.has_focus(): filter.grab_focus()
  order.visible = can_sort
  if can_sort and order.selected > 0:
   var key = ["","score","distance","treats","seconds"][order.selected]
   # Godot's sort is not stable. Order equal metrics by their position in
   # the newest-first history, even if older saves have no reliable date.
   var ranked: Array = range(rows.size())
   ranked.sort_custom(func(a, b):
    var first = rows[a].get(key, 0)
    var second = rows[b].get(key, 0)
    return first > second if first != second else a < b
   )
   rows = ranked.map(func(index): return rows[index])
  limit.visible = rows.size() > 5
  limit.text = "Show all %d runs" % rows.size()
  var shown = rows if limit.button_pressed else rows.slice(0,5)
  # A mode filter searches the same recent window, not the mode's lifetime.
  var retention := "Only the last %d runs across all modes are kept." % HISTORY_LIMIT if history.size() >= HISTORY_LIMIT else ""
  history_label.text = ""
  if not shown.is_empty():
   history_label.text += "Showing %d of %d %s\n" % [shown.size(),rows.size(),"matching runs" if filter.selected > 0 else "saved runs"] if rows.size() != 1 else "Showing 1 run\n"
   if not retention.is_empty(): history_label.text += retention + "\n"
   history_label.text += shown_average(shown)
  for rank in range(shown.size()):
   var r = shown[rank]
   # C2208: a sorted list said nothing about the order it was in - the top row
   # of Top score looked like any other row. Number the rows while a sort is on.
   var row_name := display_mode(r.mode)
   if order.selected > 0: row_name = "#%d %s" % [rank + 1, row_name]
   # C1953: a story row said only "Level 2" - name the level too, so a player can
   # tell which chapter an attempt belongs to without counting.
   var story_level := clampi(int(r.get("level",1)), 1, LEVEL_NAMES.size())
   # C2399dw: the stored token was printed verbatim, so a story row read
   # "Level 1 · Neon Meadow · level complete" and a discard "discarded" -
   # lowercase internal tokens in a player-facing list, sitting next to the
   # written-out outcomes the other modes save. Display only: the stored value,
   # the CSV export and the RECENT RUNS tags keep the exact token.
   var outcome_text: String = display_outcome(str(r.get("outcome", "attempt")))
   var details = "Level %d · %s · %s\n" % [story_level, LEVEL_NAMES[story_level - 1], outcome_text] if r.mode == "story" and r.has("level") else (outcome_text + "\n" if str(r.get("outcome","")) != "" else "")
   # Show the same precision as the live timer, including seconds past an hour.
   # W26 cycle 121: rows printed the raw save timestamp ("2026-12-11T20:41:00");
   # recent runs read better as "today" / "yesterday" / "N days ago".
   # C1935: a run took three lines (score/distance, treats/time, when) - four
   # with the blank separator - so five runs pushed everything else far down the
   # scroll. The metrics share one line now that the popup is wide.
   # C2025: reviewing history, a player could not tell which of these runs was
   # the record - the rows carried no mark for it. Tag the row that still holds
   # the mode's best score.
   var mode_best := int(stats.get(r.mode, {}).get("best", 0))
   var mode_longest := int(stats.get(r.mode, {}).get("distance", 0))
   # C2026: the distance record is the other record a run can hold - mark it too.
   # C2203: the tags print on their own line. Appended to the metrics line
   # they wrapped at 320 and left a bare separator hanging at the break.
   var record_tags := PackedStringArray()
   if r.get("gold") == true: record_tags.append("GOLD")
   if mode_best > 0 and int(r.score) == mode_best: record_tags.append("BEST")
   if mode_longest > 0 and int(r.distance) == mode_longest: record_tags.append("LONGEST")
   var mode_most_treats := int(stats.get(r.mode, {}).get("treats", 0))
   if mode_most_treats > 0 and int(r.treats) == mode_most_treats: record_tags.append("MOST\u00a0TREATS")
   var record_tag := (" \u00b7 ".join(record_tags) + "\n") if not record_tags.is_empty() else ""
   var stamp := history_run_stamp(str(r.get("completed_at", "")))
   if order.selected == 4:
    var mode_time := int(stats.get(r.mode, {}).get("seconds", 0))
    if mode_time > 0 and int(r.seconds) == mode_time:
     stamp += (" \u00b7 " if not stamp.is_empty() else "") + "LONGEST\u00a0TIME"
   history_label.text += "%s %s\n%s%s%s\n\n" % [row_name,history_run_metrics(r, false),record_tag,details,stamp]
  clear_filter.visible = filter.selected > 0 and not history.is_empty()
  if rows.is_empty():
   if clear_filter.visible:
    var mode_key: String = mode_names[filter.selected - 1]
    var name_for_mode := display_mode(mode_key)
    if mode_records_text(mode_key, stats.get(mode_key, {})) != "%s: No records yet" % name_for_mode:
     history_label.text = "No recent runs for %s. Your records are still in the stats overview." % name_for_mode
    else:
     history_label.text = "No saved runs for %s." % name_for_mode
   else:
    history_label.text = "No individual runs saved. Check the overview for your records and totals." if has_record_summary else "No saved runs yet."
   if not retention.is_empty(): history_label.text += "\n" + retention
 clear_filter.pressed.connect(func():
  filter.select(0)
  refresh.call()
  filter.grab_focus()
  # With Show all on, the reset button can be many rows below the picker.
  scroll.ensure_control_visible.call_deferred(filter)
 )
 # C2204: a new filter or sort kept the old pixel offset, so a long list
 # jumped to the middle of a differently ordered set. Return to the top.
 var reselect = func(_i):
  refresh.call(true)
  scroll.set_deferred("scroll_vertical", int(history_top.position.y))
 filter.item_selected.connect(reselect)
 order.item_selected.connect(reselect)
 limit.toggled.connect(func(_on): refresh.call())
 refresh.call()
 if history_jump != null:
  var back_to_top = Button.new()
  back_to_top.text = "BACK TO TOP"
  back_to_top.custom_minimum_size.y = 44
  list.add_child(back_to_top)
  back_to_top.pressed.connect(show_stats_overview)
 NeonHudTheme.style_popup(list)
 if focus_export:
  # The warning sends the player here to export, not to reread the records.
  # Follow the export control with keyboard focus; do not trigger a download.
  focus_stats_export.call_deferred(scroll, exports)

func focus_stats_export(scroll: ScrollContainer, row: HBoxContainer) -> void:
 if not is_instance_valid(scroll) or popup_stack.is_empty() or popup_stack.back() != scroll.get_parent(): return
 row.get_child(0).grab_focus()
 # A long, wrapping history can move the export row after focus auto-scrolls.
 reveal_export_result(scroll, row, row)

func reveal_export_result(scroll: ScrollContainer, row: HBoxContainer, bottom: Control) -> void:
 # Let text wrap and the container finish layout before measuring.
 var focus := get_viewport().gui_get_focus_owner()
 await get_tree().process_frame
 if not is_instance_valid(scroll) or popup_stack.is_empty() or popup_stack.back() != scroll.get_parent(): return
 if get_viewport().gui_get_focus_owner() != focus: return
 var frame := scroll.get_global_rect()
 var above := floori(row.get_global_rect().position.y - frame.position.y)
 var below := ceili(bottom.get_global_rect().end.y - frame.end.y)
 # Scroll only as far as needed, keeping both retry buttons in view.
 if above < 0: scroll.scroll_vertical += above
 elif below > 0: scroll.scroll_vertical += mini(above, below)

# W26 cycle 121: friendly date for history rows - "today" / "yesterday" /
# "N days ago" for the last week, the plain date beyond that, raw text when the
# saved value is missing or not a date.
func totals_since_text() -> String:
 # "2026-12-11" -> "Dec 11, 2026", or "" when the save predates the record.
 var raw := str(totals.get("since","")).strip_edges()
 if raw.length() != 10: return ""
 var bits := raw.split("-")
 if bits.size() != 3: return ""
 for b in bits:
  if not b.is_valid_int(): return ""
 var month := int(bits[1])
 var day := int(bits[2])
 var year := int(bits[0])
 if year < 2000 or bits[0] != "%04d" % year or bits[1] != "%02d" % month or bits[2] != "%02d" % day: return ""
 if not valid_calendar_date(year, month, day): return ""
 var names := ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"]
 return "%s %d, %d" % [names[month - 1], day, year]

func valid_calendar_date(year: int, month: int, day: int) -> bool:
 if year < 1 or month < 1 or month > 12 or day < 1: return false
 var leap := year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)
 var month_lengths := [31,29 if leap else 28,31,30,31,30,31,31,30,31,30,31]
 return day <= month_lengths[month - 1]

func friendly_run_date(ts: String) -> String:
 var raw := str(ts).strip_edges()
 if raw.length() < 10: return raw
 var date_part := raw.substr(0, 10)
 var bits := date_part.split("-")
 if bits.size() != 3: return raw
 for b in bits:
  if not b.is_valid_int(): return raw
 var year := int(bits[0])
 var month := int(bits[1])
 var day := int(bits[2])
 if not valid_calendar_date(year, month, day): return raw
 var run_noon := {"year": year, "month": month, "day": day, "hour": 12, "minute": 0, "second": 0}
 var t := Time.get_date_dict_from_system()
 var today_noon := {"year": t.year, "month": t.month, "day": t.day, "hour": 12, "minute": 0, "second": 0}
 var days := int(round((Time.get_unix_time_from_datetime_dict(today_noon) - Time.get_unix_time_from_datetime_dict(run_noon)) / 86400.0))
 if days < 0: return date_part
 if days == 0: return "today"
 if days == 1: return "yesterday"
 if days < 7: return "%d days ago" % days
 # C2399ad: older rows printed the raw ISO date ("2026-12-16"), which is exact
 # but reads as data next to "yesterday" and "3 days ago". Name the month and
 # keep the year only when it is not this one.
 const MONTHS := ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
 var older := "%d %s" % [day, MONTHS[month - 1]]
 if year != t.year: older += " %d" % year
 return older

func history_run_stamp(ts: String) -> String:
 var day := friendly_run_date(ts)
 var saved := ts.strip_edges()
 # Local attempts use the 19-character, zone-free engine timestamp. Some
 # imported attempts use UTC or offsets, so do not show those as local times.
 if day not in ["today", "yesterday"] or saved.length() != 19 or saved[10] != "T" or saved[16] != ":": return day
 var clock := saved.substr(11, 5)
 if clock[2] != ":" or not clock.left(2).is_valid_int() or not clock.right(2).is_valid_int(): return day
 var hour := int(clock.left(2))
 var minute := int(clock.right(2))
 if hour < 0 or hour >= 24 or minute < 0 or minute >= 60: return day
 return "%s · %02d:%02d" % [day, hour, minute]

func history_run_metrics(row: Dictionary, keep_short_time_together := true) -> String:
 var points := int(row.get("score", 0))
 var seconds := int(row.get("seconds", 0))
 var duration := format_hud_elapsed(seconds)
 if keep_short_time_together or seconds >= 3600: duration = duration.replace(" ", "\u00a0")
 var line := "%s %s / %sm / %s / %s" % [format_result_number(points), "pt" if points == 1 else "pts", format_result_number(int(row.get("distance", 0))), treat_count_text(int(row.get("treats", 0))), duration]
 return line

func shown_average(rows: Array) -> String:
 # A single result already names those values in the attempt row.
 if rows.size() < 2: return ""
 var sums = {"score":0.0,"distance":0.0,"treats":0.0,"seconds":0.0}
 for row in rows:
  for metric in sums: sums[metric] += float(row.get(metric,0))
 # C2021: the average line grouped no thousands either.
 return "Shown average (%d runs):\n%s pts / %sm / %.1f treats / %s\n\n" % [rows.size(),format_result_number(roundi(sums.score/rows.size())),format_result_number(roundi(sums.distance/rows.size())),sums.treats/rows.size(),format_hud_elapsed(roundi(sums.seconds/rows.size()))]

# W26 cycle 163: name the real start state - a first journey is BEGIN, a
# saved checkpoint is RESUME, endless modes START their mode. Before, a
# first-ever launch read "BEGIN / RESUME JOURNEY" and re-picking Story with
# a saved checkpoint read "START STORY".
# C1889: every dropdown in a popup should stay inside a short screen, not just
# the mode list on the menu.
func watch_popup_fit(node: Node) -> void:
 for child in node.get_children():
  if child is OptionButton:
   var pm: PopupMenu = child.get_popup()
   if pm != null:
    pm.about_to_popup.connect(func(): clamp_popup_on_screen.call_deferred(pm))
  watch_popup_fit(child)

func clamp_popup_on_screen(pm: PopupMenu) -> void:
 if pm == null or not is_instance_valid(pm) or not pm.visible: return
 var screen: Vector2 = get_viewport().get_visible_rect().size
 pm.position = Vector2i(pm.position.x, mini(pm.position.y, maxi(4, int(screen.y - pm.size.y - 4))))

func story_encounter_goal(chapter: int) -> String:
 return {1: "lift the lantern", 2: "help the firefly", 3: "meet the turtle", 4: "offer a mochi"}[chapter]

# C2087: the goal sentence for one story chapter, shared by the resume card
# (C2084) and the reunion card so both describe a chapter the same way.
func chapter_goal_text(chapter: int, brief := false) -> String:
 if chapter >= 5: return "reunite the moons." if brief else "Calm the Guardian to reunite the moons."
 if chapter == 0: return "Collect %d dew drops, then take the vial." % MEADOW_DEW_GOAL
 var piece_goal := story_encounter_goal(chapter)
 # On a clear card, keep the preview short enough to leave the encounter visible.
 if brief: return piece_goal + "."
 return "Survive %ds, then %s." % [STORY_DURATIONS[chapter], piece_goal]

func illustrated_menu_text() -> String:
 # C2079: a finished journey fell through to the first-run card ("save your
 # first piece"), so the menu never acknowledged the reunion it had recorded.
 if mode == "story" and level == 0 and int(stats.get("story", {}).get("reunions", 0)) > 0:
  var journey_best := int(stats.get("story", {}).get("best", 0))
  var reunion := "You reunited the moons."
  if journey_best > 0: reunion = "You reunited the moons · best %s pts." % format_result_number(journey_best)
  # C2087: the reunion card offered a new journey without saying what its first
  # chapter asks, so a returning player began Level 1 blind.
  return "Mochi and the Moon Bridge\n\n%s\nBegin a new journey in Neon Meadow.\nLevel 1 of %d: %s\nFinish a level to save its piece again." % [reunion, LEVEL_NAMES.size(), chapter_goal_text(0)]
 if mode == "story" and level > 0 and level < LEVEL_NAMES.size():
  # C2084: a returning player saw the checkpoint and the pieces but not what
  # the chapter asks, and the pause card's version of that goal is not visible
  # from the menu. Name the chapter goal under the saved pieces.
  return "Mochi and the Moon Bridge\n\nResume Level %d of %d: %s.\n%d of %d bridge pieces saved.\n%s" % [level + 1, LEVEL_NAMES.size(), LEVEL_NAMES[level], pieces.size(), PIECES.size(), chapter_goal_text(level)]
 if mode == "mission":
  var obstacle_input := "Low block: JUMP. Arch: SLIDE." if options.buttons else "Low block: swipe up. Arch: swipe down."
  return "Mochi and the Moon Bridge\n\nGather 6 mochi to open Frost Crossing.\n%s\nSurvive %ds to face the Guardian." % [obstacle_input, int(FROST_CROSSING_SECONDS)]
 if mode == "daily":
  var last_clear := str(stats.get("daily_last_date", ""))
  var streak := int(stats.get("daily_streak", 0))
  if last_clear == daily_date():
   var replay_best := int(stats.get("daily", {}).get("best", 0))
   if streak > 0:
    var replay_goal := "Beat %s pts" % format_result_number(replay_best) if replay_best > 0 else "Set a score"
    return "Mochi and the Moon Bridge\n\n%s · %d-day streak safe.\nA crash won’t erase today’s clear.\nReplay today's %dm route until midnight." % [replay_goal, streak, DAILY_GOAL]
   if replay_best > 0:
    return "Mochi and the Moon Bridge\n\nReplay goal: beat %s pts.\nA crash won’t erase today’s clear.\nReplay today's %dm route until midnight." % [format_result_number(replay_best), DAILY_GOAL]
   return "Mochi and the Moon Bridge\n\nReplay goal: set your first score.\nA crash won’t erase today’s clear.\nReplay today's %dm route until midnight." % DAILY_GOAL
  var goal := "Reach %dm to clear the Daily Ritual." % DAILY_GOAL
  var yesterday := date_days_ago(1)
  if last_clear == yesterday:
   if streak == 1: goal = "Reach %dm for a 2-day streak." % DAILY_GOAL
   elif streak > 1: goal = "Reach %dm to make it %d days in a row." % [DAILY_GOAL, streak + 1]
  elif streak > 0 and not last_clear.is_empty() and last_clear < yesterday:
   goal = "Reach %dm to restart at streak day 1." % DAILY_GOAL
  elif last_clear.is_empty() and streak == 0:
   goal = "Reach %dm for day 1 of your streak." % DAILY_GOAL
  return "Mochi and the Moon Bridge\n\n%s\nOne hit ends the run.\nThe route changes at local midnight." % goal
 if mode == "chase":
  # C1830: the picker named hits and treats but not the clock - a player could
  # not tell why the gap closed while they played safe (the banner says it, but
  # the menu is where Chase is chosen).
  return "Mochi and the Moon Bridge\n\nTreats repel Shadow. It gains 1.1m a second.\nEach lost heart draws it in 4.5m.\nA catch ends the run.\nGold goal: 250m and 10 treats."
 if mode in ["easy", "normal", "hard"]:
  var pace: String = {"easy": "gentle", "normal": "standard", "hard": "fast"}[mode]
  # C1831: close dodges are the mode's second scoring route and the picker
  # never named them (Help did).
  return "Mochi and the Moon Bridge\n\nGold: 250m + 10 treats in one run.\n%s pace. One unshielded hit ends it.\nGrab a mint bubble to block one hit.\nClose dodges earn +15." % pace.capitalize()
 return illustrated_menu_default

func start_action_label() -> String:
 if mode == "story": return "RESUME JOURNEY" if level > 0 else "BEGIN JOURNEY"
 # W26 cycle 185: a cleared ritual replays the same seed - say REPLAY like
 # the pause card (c157) and the results button (c160), not START.
 if mode == "daily" and str(stats.get("daily_last_date", "")) == daily_date(): return "REPLAY DAILY"
 return "START " + display_mode(mode)

func display_mode(key: String) -> String:
 return {"easy":"CHILL","normal":"CLASSIC","hard":"RUSH","story":"STORY","mission":"MISSION","chase":"CHASE"}.get(key,key.to_upper())

func csv_cell(value) -> String:
 var text = str(value)
 return "\"" + text.replace("\"","\"\"") + "\"" if text.contains(",") or text.contains("\"") or text.contains("\n") or text.contains("\r") else text

func stats_csv() -> String:
 var text = "mode,score,distance_m,treats,seconds,completed_at,story_level,outcome,gold\n"
 for row in history:
  var cells = [row.mode,row.score,row.distance,row.treats,row.seconds,row.get("completed_at",""),row.get("level","") if row.mode == "story" else "",row.get("outcome",""),"1" if row.get("gold") == true else "0"]
  var escaped: PackedStringArray = []
  for value in cells: escaped.append(csv_cell(value))
  text += ",".join(escaped) + "\n"
 return text

func export_stats(kind: String) -> bool:
 var text = JSON.stringify({"game":"Mochi and the Moon Bridge","format_version":2,"scope":"This browser only; history last 20 attempts, totals scope labeled separately","records":stats,"history":history,"totals":totals,"totals_scope":totals_scope},"  ")
 if kind == "CSV":
  text = stats_csv()
 if OS.has_feature("web"):
  JavaScriptBridge.download_buffer(text.to_utf8_buffer(),"neon-rush-stats."+kind.to_lower(),"text/csv" if kind == "CSV" else "application/json")
  return true
 # Verify the replacement before touching the last good export. A direct
 # write truncates the old copy before we know the new one is complete.
 return save_file_text("user://neon-rush-stats." + kind.to_lower(), text)

func import_legacy_data():
 if not OS.has_feature("web") or FileAccess.file_exists("user://legacy-imported") or browser_restore("stats") is Dictionary: return
 # Import only validated saved data from the earlier game on this same origin.
 var raw = JavaScriptBridge.eval("(()=>{try{return JSON.stringify({best:localStorage.getItem('neonrush_best'),easy:localStorage.getItem('neonrush_best_easy'),hard:localStorage.getItem('neonrush_best_hard'),chase:localStorage.getItem('neonrush_best_chase'),mission:localStorage.getItem('neonrush_best_mission'),story:localStorage.getItem('neonrush_best_story'),journey:localStorage.getItem('neonrush_story'),stats:localStorage.getItem('neonrush_stats'),gold:localStorage.getItem('neonrush_gold')})}catch(e){return null}})()",true)
 if raw is String:
  var data = JSON.parse_string(raw)
  if data is Dictionary:
   for key in mode_names:
    var n = str(data.get("best" if key == "normal" else key,"0"))
    if n.is_valid_int() and int(n) >= 0 and int(n) < 1e12:
     var record: Dictionary = stats.get(key,{"best":0,"distance":0,"treats":0,"seconds":0,"runs":0})
     record.best = maxi(int(record.best),int(n))
     stats[key] = record
   var old_stats = JSON.parse_string(data.stats if data.get("stats") is String else "null")
   if old_stats is Dictionary:
    var records = old_stats.get("records",{})
    for key in mode_names:
     var r = records.get(key,{}) if records is Dictionary else {}
     if r is Dictionary:
      var rec: Dictionary = stats.get(key,{"best":0,"distance":0,"treats":0,"seconds":0,"runs":0})
      for mapping in [["distance","distance"],["orbs","treats"],["seconds","seconds"]]:
       var n = r.get(mapping[0],0)
       if (n is int or n is float) and n >= 0 and n < 1e12: rec[mapping[1]] = maxi(int(rec.get(mapping[1],0)),int(n))
      stats[key] = rec
    var hist = old_stats.get("history",[])
    if hist is Array and history.is_empty():
     for r in hist.slice(0,HISTORY_LIMIT):
      if r is Dictionary and r.get("mode","") in mode_names and r.get("score") is float:
       history.append({"mode":r.mode,"score":maxi(0,int(r.score)),"distance":maxi(0,int(r.get("distance",0))),"treats":maxi(0,int(r.get("orbs",0))),"seconds":maxi(0,int(r.get("seconds",0))),"completed_at":legacy_date(r.get("completedAt",""))})
   var journey = JSON.parse_string(data.journey if data.get("journey") is String else "null")
   if valid_legacy_journey(journey) and not FileAccess.file_exists("user://journey.json"):
    var f = FileAccess.open("user://journey.json",FileAccess.WRITE)
    if f: f.store_string(JSON.stringify(journey))
   gold_unlocked = gold_unlocked or data.get("gold") == "1"
   save_stats()
   save_options()
 var mark = FileAccess.open("user://legacy-imported",FileAccess.WRITE)
 if mark: mark.store_string("1")

func legacy_date(value) -> String:
 var text = str(value)
 if (value is int or value is float or text.is_valid_float()) and text != "":
  var stamp = float(value)
  if stamp > 0 and stamp < 1e14:
   return Time.get_datetime_string_from_unix_time(int(stamp / 1000.0)) + "Z"
  return ""
 return text if text.contains("T") else ""

func valid_legacy_journey(value) -> bool:
 if not value is Dictionary: return false
 var n = value.get("level",-1)
 if not (n is float or n is int) or n != int(n) or n < 0 or n > 5: return false
 var p = value.get("pieces",null)
 if not p is Array or p.size() != int(n): return false
 for i in range(p.size()):
  if p[i] != PIECES[i]: return false
 return true

func mapped_legacy_options(value: Dictionary) -> Dictionary:
 var result = {}
 for pair in [["quality","light"],["buttons","buttons"],["large","large"],["contrast","contrast"],["tapJump","tap"],["stars","stars"],["laneGuides","guides"],["compactHud","compact"],["banners","banners"],["goldTrim","gold"],["motion","motion"]]:
  if value.get(pair[0]) is bool: result[pair[1]] = value[pair[0]]
 if value.get("motion") is bool: result.motion_system = false
 if value.get("mode") in mode_names: result.last_mode = value.mode
 if value.get("hand") in ["left","center","right"]: result.hand = value.hand
 if value.get("swipe") in ["short","standard","long"]: result.swipe = {"short":30,"standard":45,"long":65}[value.swipe]
 if value.get("runnerShape") in ["cube","sphere","diamond"]: result.shape = "rabbit" if value.runnerShape == "cube" else value.runnerShape
 if value.get("runnerColor") in ["cyan","mint","violet"]: result.color = "pink" if value.runnerColor == "cyan" else value.runnerColor
 return result

func import_legacy_shape():
 if not OS.has_feature("web") or FileAccess.file_exists("user://legacy-shape-v1"): return
 var raw = JavaScriptBridge.eval("(()=>{try{let v=JSON.parse(localStorage.getItem('neonrush_godot_options_v2')||'{}');return typeof v.shape==='string' ? null : localStorage.getItem('neonrush_options')}catch(e){return null}})()",true)
 if raw is String:
  var old = JSON.parse_string(raw)
  if old is Dictionary:
   var mapped = mapped_legacy_options(old)
   if mapped.has("shape"): options.shape = mapped.shape; save_options()
 var mark = FileAccess.open("user://legacy-shape-v1",FileAccess.WRITE)
 if mark: mark.store_string("1")

func import_legacy_preferences(had_engine_options: bool):
 if not OS.has_feature("web") or FileAccess.file_exists("user://legacy-preferences-v2"): return
 # Never replace settings already saved in the engine. Old localStorage stays untouched.
 var raw = JavaScriptBridge.eval("(()=>{try{return localStorage.getItem('neonrush_options')}catch(e){return null}})()",true)
 if not had_engine_options and raw is String:
  var old = JSON.parse_string(raw)
  if old is Dictionary:
   options.merge(mapped_legacy_options(old),true)
   if not gold_unlocked: options.gold = false
   save_options()
 var changed = false
 for row in history:
  var old = row.get("completed_at","")
  if str(old).is_valid_float():
   row.completed_at = legacy_date(old)
   changed = true
 if changed: save_stats()
 var mark = FileAccess.open("user://legacy-preferences-v2",FileAccess.WRITE)
 if mark: mark.store_string("1")

func import_totals_once():
 if not OS.has_feature("web"): return
 if totals_loaded: return
 var raw = JavaScriptBridge.eval("(()=>{try{return localStorage.getItem('neonrush_stats')}catch(e){return null}})()",true)
 if raw is String:
  var old = JSON.parse_string(raw)
  if old is Dictionary: import_legacy_totals(old)
 totals_loaded = true
 save_stats()

var props_built_index := -1
# C2400a: where each prop node sat when the field was built. A reused field is
# put back here, which is exactly where a fresh deterministic build would leave
# it - the props scroll by advancing these, so this is the whole state.
var built_props_xform: Array = []
var props_built_motion := false

func capture_props_built() -> void:
 props_built_motion = options.get("motion", false)
 built_props_xform = []
 for p in scene_props:
  built_props_xform.append([p.position, p.rotation, p.scale])

func restore_props_built() -> bool:
 if built_props_xform.size() != scene_props.size(): return false
 for i in range(scene_props.size()):
  var p: Node3D = scene_props[i]
  if not is_instance_valid(p): return false
  p.position = built_props_xform[i][0]
  p.rotation = built_props_xform[i][1]
  p.scale = built_props_xform[i][2]
 return true

func reset_batched_props() -> bool:
 for b in batched_props:
  if not is_instance_valid(b) or b.is_queued_for_deletion(): return false
  if not (b is MultiMeshInstance3D): return false
  if not b.has_method("reset_to_built"): return false
  if b.followers.size() > 0: return false
 for b in batched_props:
  b.reset_to_built()
 return true

func build_level_props(index: int):
 # C2400a: a repeat run of the same level keeps the field it already built. The
 # build is deterministic, so resetting the live props to their built positions
 # is exactly what a fresh build would produce; anything that is not a plain
 # repeat (another level, a freed or changed field) falls through and rebuilds.
 # C2400b: the same reuse for every other level. Their fields are built from
 # fixed positions (no random draws), so a repeat run puts back exactly the
 # field the previous run had and the first start is unchanged.
 if index >= 0 and not options.light and index == props_built_index and not batched_props.is_empty() and props_built_motion == options.get("motion", false):
  if reset_batched_props() and restore_props_built():
   return
 for p in scene_props: p.queue_free()
 scene_props.clear()
 for b in batched_props:
  if is_instance_valid(b): b.queue_free()
 batched_props.clear()
 if festival_decor: festival_decor.clear_static()
 if index < 0 or options.light: return
 if meadow_visual and meadow_visual.build_props(self, index):
  if festival_decor: festival_decor.build(self, index)
  capture_props_built()
  props_built_index = index
  return
 var column_entries: Array = []
 var cap_entries: Array = []
 var ring_entries: Array = []
 var rock_groups: Dictionary = {}
 var lantern_entries: Array = []
 for i in range(30):
  var side = -1 if i % 2 == 0 else 1
  var at = Vector3(side * (5.2 + (i%3)*1.6),0.1,-i*4.5-8)
  if index == 0:
   var grass = MeshInstance3D.new()
   var plane = QuadMesh.new()
   plane.size = Vector2(1.8,1.4)
   grass.mesh = plane
   var gm = material(Color("c5dbad"))
   gm.albedo_texture = load("res://assets/textures/sprite_grass.png")
   gm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
   gm.cull_mode = BaseMaterial3D.CULL_DISABLED
   grass.material_override = gm
   grass.position = at+Vector3(0,0.7,0)
   add_child(grass)
   scene_props.append(grass)
  elif index in [1,4]:
   # C2399aq: three radius variants per world, all identical within a variant,
   # so each world's thirty rocks draw as three multi-meshes.
   var variant := i % 3
   var rock_radius := 0.6 + variant*0.3
   var key := "%d_%d" % [index,variant]
   if not rock_groups.has(key):
    rock_groups[key] = {"index": index, "radius": rock_radius, "entries": []}
   if index == 1:
    rock_groups[key]["entries"].append([at.x,0.025,at.z,Basis.from_scale(Vector3(1,0.24,1)),0.0])
   else:
    var turn := Basis.from_euler(Vector3(i*0.2,i*0.7,0.2))
    rock_groups[key]["entries"].append([at.x,rock_radius*0.4,at.z,turn,0.0])
  elif index == 3:
   # C2399ap: the thirty Storm Sea rings are one torus and one colour, so they
   # draw as one multi-mesh instead of thirty nodes.
   ring_entries.append([at.x,at.y,at.z,Basis.IDENTITY,0.0])
  elif index == 5:
   # C2399ao: the thirty columns and their sixty caps share one shaft, one box
   # and one colour each, so they draw as two multi-meshes instead of ninety
   # separate nodes.
   var column_at: Vector3 = at+Vector3(0,2,0)
   column_entries.append([column_at.x,column_at.y,column_at.z,Basis.IDENTITY,0.0])
   for y in [0.2,3.7]:
    var cap_at: Vector3 = at+Vector3(0,y,0)
    cap_entries.append([cap_at.x,cap_at.y,cap_at.z,Basis.IDENTITY,0.0])
   # C2399ar: the thirty lanterns share one sphere and one glowing material, so
   # they draw as one multi-mesh; each glow hangs off an anchor at the same point.
   var lantern_at: Vector3 = at+Vector3(0,3.3,0)
   lantern_entries.append([lantern_at.x,lantern_at.y,lantern_at.z,Basis.IDENTITY,0.0])
   var glow_anchor := Node3D.new()
   glow_anchor.position = lantern_at
   add_child(glow_anchor)
   add_glow(glow_anchor,Color(1.0,0.66,0.30,0.25),0.028)
   scene_props.append(glow_anchor)

 if not lantern_entries.is_empty():
  var globe_mesh := SphereMesh.new()
  globe_mesh.radius = 0.38
  globe_mesh.height = 0.70
  globe_mesh.radial_segments = 24
  globe_mesh.rings = 12
  var lantern_batch = load("res://scripts/visuals/meadow_batch.gd").new()
  lantern_batch.kind = "palace_lantern"
  add_child(lantern_batch)
  lantern_batch.setup(globe_mesh,material(Color("ffd98a"),true),lantern_entries,Callable())
  batched_props.append(lantern_batch)
 for key in rock_groups:
  var grp: Dictionary = rock_groups[key]
  var radius: float = grp["radius"]
  var mesh: Mesh
  var mat: Material
  if int(grp["index"]) == 1:
   var crater := TorusMesh.new()
   crater.inner_radius = radius * 0.65
   crater.outer_radius = radius
   crater.rings = 24
   crater.ring_segments = 12
   mesh = crater
   mat = material(Color("77728e"))
  else:
   var ball := SphereMesh.new()
   ball.radius = radius
   ball.height = radius * 1.6
   ball.radial_segments = 7
   ball.rings = 4
   mesh = ball
   mat = material(Color("403648"))
  var rock_batch = load("res://scripts/visuals/meadow_batch.gd").new()
  rock_batch.kind = "dune_crater" if int(grp["index"]) == 1 else "comet_rock"
  add_child(rock_batch)
  rock_batch.setup(mesh,mat,grp["entries"],Callable())
  batched_props.append(rock_batch)
 if not ring_entries.is_empty():
  var ring_mesh := TorusMesh.new()
  ring_mesh.inner_radius = 0.7
  ring_mesh.outer_radius = 0.85
  ring_mesh.rings = 24
  ring_mesh.ring_segments = 12
  var ring_batch = load("res://scripts/visuals/meadow_batch.gd").new()
  ring_batch.kind = "sea_ring"
  add_child(ring_batch)
  ring_batch.setup(ring_mesh,material(Color("a8dbe3")),ring_entries,Callable())
  batched_props.append(ring_batch)
 if not column_entries.is_empty():
  var shaft := CylinderMesh.new()
  shaft.top_radius = 0.20
  shaft.bottom_radius = 0.26
  shaft.height = 4.0
  var column_batch = load("res://scripts/visuals/meadow_batch.gd").new()
  column_batch.kind = "palace_column"
  add_child(column_batch)
  column_batch.setup(shaft,material(Color("9c3d34")),column_entries,Callable())
  batched_props.append(column_batch)
  var cap_mesh := BoxMesh.new()
  cap_mesh.size = Vector3(0.9,0.22,0.9)
  var cap_batch = load("res://scripts/visuals/meadow_batch.gd").new()
  cap_batch.kind = "palace_cap"
  add_child(cap_batch)
  cap_batch.setup(cap_mesh,material(Color("c9a24e")),cap_entries,Callable())
  batched_props.append(cap_batch)
 # C2400b: record where this level's field was built so a repeat run can put it
 # back instead of rebuilding it.
 capture_props_built()
 props_built_index = index

func build_stars():
 sky_stars = MultiMeshInstance3D.new()
 var mesh = SphereMesh.new()
 mesh.radius = 0.07
 mesh.height = 0.14
 mesh.radial_segments = 8
 mesh.rings = 4
 var mm = MultiMesh.new()
 mm.transform_format = MultiMesh.TRANSFORM_3D
 mm.mesh = mesh
 mm.instance_count = 140
 var star_rng = RandomNumberGenerator.new()
 star_rng.seed = 2896
 for i in range(140):
  var pos = Vector3(star_rng.randf_range(-65,65),star_rng.randf_range(12,65),star_rng.randf_range(-110,-60))
  mm.set_instance_transform(i,Transform3D(Basis.IDENTITY,pos))
  star_data.append({"pos": pos, "phase": star_rng.randf() * TAU, "base": 2.2 if i < 12 else 1.0})
 sky_stars.multimesh = mm
 var m = material(Color("d5e8f9"),true)
 m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
 sky_stars.material_override = m
 add_child(sky_stars)

func card_focus_style() -> StyleBoxFlat:
 var ring := StyleBoxFlat.new()
 ring.bg_color = Color(0, 0, 0, 0)
 ring.border_color = NeonHudTheme.ACCENT
 ring.set_border_width_all(2)
 ring.set_corner_radius_all(4)
 ring.draw_center = false
 return ring

func summary_scrolls() -> bool:
 return summary_scroll != null and is_instance_valid(message) and message.get_parent() == summary_scroll

func summary_cue_style(hot: bool = false) -> StyleBoxFlat:
 var box := StyleBoxFlat.new()
 # C1890: the cue is a button, so it answers a pointer the way the card's
 # buttons do.
 box.bg_color = Color(0.10, 0.16, 0.13, 0.94) if hot else Color(0.04, 0.06, 0.05, 0.88)
 box.border_color = NeonHudTheme.ACCENT if hot else Color(NeonHudTheme.PANEL_BORDER, 0.55)
 box.set_border_width_all(1)
 box.set_corner_radius_all(4)
 box.content_margin_left = 5.0
 box.content_margin_right = 5.0
 box.content_margin_top = 1.0
 box.content_margin_bottom = 1.0
 return box

func summary_at_end() -> bool:
 if not summary_scrolls(): return true
 var bar := summary_scroll.get_v_scroll_bar()
 if bar == null: return true
 return bar.value >= bar.max_value - bar.page - 1.0

# C1875: a short screen scrolls the summary, so say so while there is more
# below. Static text, so it needs no motion gate.
func refresh_summary_cue() -> void:
 if summary_cue == null or not is_instance_valid(summary_cue): return
 # C1891: state the fact, not one gesture: the cue is tapped, clicked,
 # wheeled and pressed with a controller, so name none of them.
 summary_cue.text = "more below"
 var show_cue := summary_scrolls() and summary_scroll.visible and not summary_at_end()
 # C1895: hiding the cue while it held focus left the player with no focus at
 # all - Tab did not bring it back. Hand it to the summary they were reading.
 if not show_cue and summary_cue.visible and summary_cue.has_focus() and summary_scrolls():
  summary_scroll.grab_focus()
 summary_cue.visible = show_cue
 if not show_cue: return
 var w: float = summary_cue.get_combined_minimum_size().x
 var h: float = summary_cue.get_combined_minimum_size().y
 # Sits in the reserved strip just under the scroll window, clear of the text.
 summary_cue.position = Vector2(summary_rect.end.x - w - 6.0, summary_rect.end.y + 2.0)

# C1896: the default scrollbar is a pale grey strip that fights the ink and
# gold surfaces, so every scrolling panel takes the card's own colours.
func style_scroll_bar(bar: VScrollBar, width: float) -> void:
 if bar == null: return
 var track := StyleBoxFlat.new()
 track.bg_color = Color(0.04, 0.06, 0.05, 0.55)
 track.set_corner_radius_all(3)
 var grab := StyleBoxFlat.new()
 grab.bg_color = Color(NeonHudTheme.ACCENT, 0.72)
 grab.set_corner_radius_all(3)
 var grab_hot := StyleBoxFlat.new()
 grab_hot.bg_color = NeonHudTheme.ACCENT
 grab_hot.set_corner_radius_all(3)
 bar.add_theme_stylebox_override("scroll", track)
 bar.add_theme_stylebox_override("grabber", grab)
 bar.add_theme_stylebox_override("grabber_highlight", grab_hot)
 bar.add_theme_stylebox_override("grabber_pressed", grab_hot)
 bar.custom_minimum_size.x = width

func style_summary_scrollbar() -> void:
 # C1883: the default scrollbar is a pale grey bar that fights the ink and gold
 # card. Give it the card's own colours.
 style_scroll_bar(summary_scroll.get_v_scroll_bar(), 10.0)

# C1894: a wheel notch moved the window 16.5px against 22px text lines, so the
# top line came back sliced in half. Wheel turns and paging now land on a line
# edge, so every line in the window is whole.
func summary_line_height() -> float:
 # C1924: this returned the font height alone (22px) while the card's lines sit
 # on a 25px pitch (22 + 3 line spacing), so a wheel notch or a page landed 3px
 # into a line and left a sliver of the previous line at the window's edge.
 # Return the pitch the text actually uses.
 var fs: int = message.get_theme_font_size("font_size")
 var lh: float = message.get_theme_default_font().get_height(fs)
 return maxf(8.0, lh + float(message.get_theme_constant("line_spacing")))

func handle_card_wheel(event: InputEvent) -> void:
 if not summary_scrolls() or not summary_scroll.visible or not popup_stack.is_empty(): return
 if not event is InputEventMouseButton or not event.pressed: return
 if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
  summary_scroll_lines(1)
 elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
  summary_scroll_lines(-1)
 else:
  return
 get_viewport().set_input_as_handled()

func summary_scroll_lines(dir: int) -> void:
 if not summary_scrolls(): return
 var lh := summary_line_height()
 var cur := float(summary_scroll.scroll_vertical)
 var target: float = (floorf(cur / lh) + 1.0) * lh if dir > 0 else (ceilf(cur / lh) - 1.0) * lh
 summary_scroll.scroll_vertical = int(maxf(0.0, target))
 refresh_summary_cue.call_deferred()

func summary_page(dir: int) -> void:
 if not summary_scrolls(): return
 var lh := summary_line_height()
 var lines: float = maxf(1.0, floorf(summary_scroll.size.y * 0.85 / lh))
 # A touch drag or scrollbar can leave the first line partly clipped. Page
 # to a whole line without advancing farther than a normal page.
 var current_line := float(summary_scroll.scroll_vertical) / lh
 var start_line := floorf(current_line) if dir > 0 else ceilf(current_line)
 summary_scroll.scroll_vertical = int(maxf(0.0, (start_line + lines * float(dir)) * lh))
 refresh_summary_cue.call_deferred()

# C1893: the page keys work wherever focus is, so a keyboard player who has
# tabbed onto one of the card's buttons still pages the summary instead of
# having to find the scroll window first.
func summary_page_key(k: int) -> bool:
 if not summary_scrolls(): return false
 match k:
  KEY_PAGEDOWN: summary_page(1)
  KEY_PAGEUP: summary_page(-1)
  KEY_HOME: summary_scroll.scroll_vertical = 0
  KEY_END: summary_scroll.scroll_vertical = int(summary_scroll.get_v_scroll_bar().max_value)
  _: return false
 refresh_summary_cue.call_deferred()
 return true

func show_summary_scroll(x: float, top: float, w: float, h: float) -> void:
 # C1877: a card opens at the top of its summary. Without this the window kept
 # the previous card's scroll offset and the new card started part way down.
 var fresh := summary_top_pending or summary_scroll == null or not summary_scroll.visible or message.text != summary_scroll_last_text
 summary_scroll_last_text = message.text
 if summary_scroll == null:
  summary_scroll = ScrollContainer.new()
  summary_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
  summary_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
  summary_scroll.follow_focus = false
  # Touch drag and keyboard/controller focus both reach the scrolled summary.
  if "scroll_deadzone" in summary_scroll: summary_scroll.scroll_deadzone = 12
  summary_scroll.focus_mode = Control.FOCUS_ALL
  overlay_root.add_child(summary_scroll)
  overlay_root.move_child(summary_scroll, panel.get_index())
  style_summary_scrollbar()
  # C1885: show where focus is when a controller or keyboard player lands on
  # the scrolling summary itself, which otherwise draws nothing.
  var plain_scroll := StyleBoxEmpty.new()
  var scroll_ring := StyleBoxFlat.new()
  scroll_ring.bg_color = Color(0, 0, 0, 0)
  scroll_ring.border_color = NeonHudTheme.ACCENT
  scroll_ring.set_border_width_all(2)
  scroll_ring.set_corner_radius_all(4)
  scroll_ring.draw_center = false
  # No content margins: the ring must not nudge the text when focus arrives.
  scroll_ring.content_margin_left = 0.0
  scroll_ring.content_margin_right = 0.0
  scroll_ring.content_margin_top = 0.0
  scroll_ring.content_margin_bottom = 0.0
  summary_scroll.add_theme_stylebox_override("panel", plain_scroll)
  summary_scroll.focus_entered.connect(func(): summary_scroll.add_theme_stylebox_override("panel", scroll_ring))
  summary_scroll.focus_exited.connect(func(): summary_scroll.add_theme_stylebox_override("panel", plain_scroll))
  summary_scroll.get_v_scroll_bar().value_changed.connect(func(_v): refresh_summary_cue())
  # C1892: a focused ScrollContainer ignores the page keys and Home/End, so a
  # keyboard player could focus the summary and still not read past the window.
  # Up and Down stay with focus navigation, which is what they are for.
  summary_scroll.gui_input.connect(func(event):
   if event is InputEventKey and event.pressed and not event.echo and summary_page_key(event.keycode):
    summary_scroll.accept_event()
   elif event is InputEventMouseButton and event.pressed and (event.button_index == MOUSE_BUTTON_WHEEL_DOWN or event.button_index == MOUSE_BUTTON_WHEEL_UP):
    # C1894: the container's own wheel step is 16.5px, which cuts the top line.
    summary_scroll_lines(1 if event.button_index == MOUSE_BUTTON_WHEEL_DOWN else -1)
    summary_scroll.accept_event())
 if summary_cue == null or not is_instance_valid(summary_cue):
  # C1882: a button, so a controller player can also reach it and press it.
  summary_cue = Button.new()
  summary_cue.text = "scroll for more"
  # C1886: at 11px the cue rendered under 9 physical pixels on a 844x390
  # screen, which is too small to read comfortably on a phone.
  summary_cue.add_theme_font_size_override("font_size", 13)
  summary_cue.custom_minimum_size.y = 22.0
  summary_cue.add_theme_color_override("font_color", Color(NeonHudTheme.ACCENT, 0.92))
  summary_cue.add_theme_stylebox_override("normal", summary_cue_style())
  summary_cue.add_theme_stylebox_override("hover", summary_cue_style(true))
  summary_cue.add_theme_stylebox_override("pressed", summary_cue_style(true))
  summary_cue.add_theme_stylebox_override("focus", card_focus_style())
  summary_cue.pressed.connect(func(): summary_page(1))
  # C1876: tapping the cue pages the summary down, so a mouse or touch player
  # has a target to press instead of guessing that the window scrolls.
  summary_cue.gui_input.connect(func(event):
   if event is InputEventMouseButton and event.pressed:
    # A left click pages through the button's own pressed signal; only the
    # wheel needs passing on here.
    if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
     # C1878: the cue takes the pointer, so it passes the wheel on to the
     # summary instead of swallowing it.
     summary_scroll_lines(1)
    elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
     summary_scroll_lines(-1))
  overlay_root.add_child(summary_cue)
  overlay_root.move_child(summary_cue, panel.get_index())
 if message.get_parent() != summary_scroll:
  message.reparent(summary_scroll, false)
  message.position = Vector2.ZERO
  message.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
 # Keep wrapped text out from under the bar. FILL ignores a smaller
 # minimum width, and the gutter must be refreshed on every resize.
 var gutter := summary_scroll.get_v_scroll_bar().get_combined_minimum_size().x + 6.0
 message.custom_minimum_size = Vector2(maxf(40.0, w - gutter), 0)
 summary_scroll.visible = true
 summary_scroll.position = Vector2(x, top)
 summary_scroll.size = Vector2(w, maxf(h, 24.0))
 summary_scroll.queue_sort()
 summary_rect = Rect2(Vector2(x, top), Vector2(w, maxf(h, 24.0)))
 if fresh:
  summary_touch_index = -1
  summary_scroll.scroll_vertical = 0
  summary_top_pending = false
 refresh_summary_cue()
 call_deferred("refresh_summary_cue")

func hide_summary_scroll(x: float, top: float, w: float, h: float) -> void:
 summary_touch_index = -1
 # When a resize makes the full card fit, its scroll controls disappear.
 # Leave keyboard and controller players on the visible primary action.
 var return_focus: bool = panel.visible and action.is_visible_in_tree() and popup_stack.is_empty() and (
  (is_instance_valid(summary_scroll) and summary_scroll.has_focus()) or
  (is_instance_valid(summary_cue) and summary_cue.has_focus()))
 if summary_scrolls():
  message.reparent(overlay_root, false)
  overlay_root.move_child(message, panel.get_index())
  message.size_flags_horizontal = Control.SIZE_FILL
  message.custom_minimum_size = Vector2.ZERO
 if summary_scroll != null and is_instance_valid(summary_scroll): summary_scroll.visible = false
 if summary_cue != null and is_instance_valid(summary_cue): summary_cue.visible = false
 if return_focus: action.grab_focus()
 message.position = Vector2(x, top)
 message.size = Vector2(w, maxf(h, 24.0))
 summary_rect = Rect2(Vector2(x, top), Vector2(w, maxf(h, 24.0)))

func banner_text_height() -> float:
 # C1906: the font-metric estimate used for the banner missed the line spacing
 # (66px for a banner the label draws 72px tall), so the progress line and the
 # card backing both came up short. Ask the label itself.
 if message == null or message.text == "":
  return 0.0
 # The label's own minimum height is the text height it will draw, line
 # spacing included (72px for the three-line mission banner).
 var min_h := message.get_minimum_size().y
 var lh := float(message.get_line_height())
 var count := maxi(1, message.get_line_count())
 var metrics_h := lh * float(count) + float(message.get_theme_constant("line_spacing")) * float(count - 1)
 return maxf(min_h, metrics_h)

# C2215: the card's controls, in visual order, wherever they are nested.
func card_buttons() -> Array:
 var found: Array = []
 if not is_instance_valid(panel): return found
 for node in panel.get_children():
  if node is Button:
   found.append(node)
  elif node == secondary_grid:
   for child in node.get_children():
    if child is Button: found.append(child)
 return found

func adapt_layout(reflow_live: bool = true):
 var size = get_viewport().get_visible_rect().size
 if not is_instance_valid(panel): return
 var compact = size.y < 650
 if not panel.visible: summary_top_pending = true
 # The shared label belongs to the scroll window only while a short card
 # is on screen. Retry and Resume must restore it before placing the HUD.
 if (not compact or not panel.visible) and summary_scrolls():
  hide_summary_scroll(summary_rect.position.x, summary_rect.position.y, summary_rect.size.x, message.size.y)
 # On a short screen the live HUD can sit under the centered pause summary.
 if running: hud.visible = not (compact and paused)
 layout_moons(size)
 # The illustrated menu sits near the right edge in landscape. Let the
 # dropdown show full labels without widening its closed button column.
 var narrow: bool = size.x < 480.0
 var fixed_menu_width: bool = narrow or (is_instance_valid(opening_card) and opening_card.visible and size.x > size.y)
 mode_select.fit_to_longest_item = not fixed_menu_width
 mode_select.clip_text = fixed_menu_width
 var panel_width: float = minf(374.0, size.x - 16.0) if narrow else 340.0
 panel.size.x = panel_width
 panel.position = Vector2((size.x-panel_width)/2,size.y-90 if pending_advance else 155 if compact else 365)
 layout_encounter(size)
 if is_instance_valid(reunion_card) and reunion_card.visible: reunion_card.arrange()
 message.position.y = 15 if compact and (not running or paused) else 100 if compact else 145
 message.size.y = 120 if compact else 170
 message.add_theme_font_size_override("font_size",15 if compact else 16)
 progress_label.position.y = 155 if compact else 200
 if summary_scrolls(): message.custom_minimum_size.x = 0.0
 message.size.x = 354.0
 message.position.x = (size.x-354)/2
 var art_card := (is_instance_valid(opening_card) and opening_card.visible) or (is_instance_valid(reunion_card) and reunion_card.visible)
 var text_result := not running and panel.visible and not pending_advance and mode_select.visible and not art_card
 # C2215: a label measures its wrapped line count a frame after its text
  # changes, so the first layout of a fresh card can think a dense summary
  # fits. Re-run once with the settled count instead of leaving the card short.
  # Only text cards need it; an extra pass while the illustrated finale card is
  # up re-frames its staged 3D scene, so that path stays untouched.
 if (text_result or paused) and message.text != summary_layout_text:
  summary_layout_text = message.text
  call_deferred("adapt_layout")
 if text_result and not narrow:
  # The mode picker's longest record can widen the result buttons. Center
  # their actual width under the result instead of the 340px default.
  var result_width := maxf(panel_width, panel.get_combined_minimum_size().x)
  panel.size.x = result_width
  panel.position.x = (size.x - result_width) * 0.5
 panel.remove_theme_constant_override("separation")
 if compact and text_result:
  message.add_theme_constant_override("line_spacing", 0)
  if size.x >= 640.0:
   # Use the spare horizontal space first, rather than letting long result
   # lines wrap and push the last button below a short landscape viewport.
   var result_font := message.get_theme_default_font()
   var result_font_size := message.get_theme_font_size("font_size")
   var line_width := 354.0
   for line in message.text.split("\n"):
    line_width = maxf(line_width, ceilf(result_font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, result_font_size).x) + 4.0)
   message.size.x = minf(line_width, 470.0)
   message.position.x = (size.x - message.size.x) * 0.5
 elif compact and size.x >= 640.0:
  message.remove_theme_constant_override("line_spacing")
  # C1916: the in-run banner kept the 354px column on a short landscape
  # screen, so a sentence wrapped mid-phrase ("Treats push it / back 1.4m")
  # and the extra line crowded the gold line below it. Use the spare width
  # first, the same way the result card does, before wrapping.
  var banner_font := message.get_theme_default_font()
  var banner_size := message.get_theme_font_size("font_size")
  var widest := 354.0
  for line in message.text.split("\n"):
   widest = maxf(widest, ceilf(banner_font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, banner_size).x) + 4.0)
  # C1918: the widest line can reach the 470px cap on a narrow landscape
  # screen (889 units at 667x375), and the banner then started inside the HUD
  # chip's column. Keep 12px clear of the chip and of the pause button.
  var banner_cap: float = 470.0
  if hud != null and is_instance_valid(hud) and hud.visible:
   var chip_right: float = hud.position.x + hud.size.x + 12.0
   var pause_left: float = pause_button.position.x - 12.0
   banner_cap = minf(banner_cap, 2.0 * minf(size.x * 0.5 - chip_right, pause_left - size.x * 0.5))
   banner_cap = maxf(banner_cap, 240.0)
  message.size.x = minf(widest, banner_cap)
  message.position.x = (size.x - message.size.x) * 0.5
 else:
  message.remove_theme_constant_override("line_spacing")
 # C2215: on a short landscape card the four secondary actions pair up, so the
 # result text keeps three more lines instead of hiding the Gold goal behind
 # the scroll cue. Every other card keeps the single column.
 if is_instance_valid(secondary_grid):
  var want_columns: int = 2 if (compact and size.x >= 640.0 and (text_result or paused)) else 1
  if secondary_grid.columns != want_columns:
   secondary_grid.columns = want_columns
   # C2215: the card's height depends on how many rows the secondary actions
   # take. Refresh both minimum sizes now, or the first layout after the
   # change still measures the old column and thinks a dense card fits.
   secondary_grid.update_minimum_size()
   panel.update_minimum_size()
 if text_result or paused:
  # Fit the card backing to its full text and reserve space before the first button.
  var font_size := message.get_theme_font_size("font_size")
  var text_height := message.get_theme_default_font().get_height(font_size) * message.get_line_count()
  var spacing := message.get_theme_constant("line_spacing") * maxi(0, message.get_line_count() - 1)
  summary_rect = Rect2(message.position, Vector2(message.size.x, text_height + spacing))
  if compact:
   # C1873: on a short screen the action column is anchored so every button
   # stays on screen, and the summary gets a fixed window above it that
   # scrolls only when the card is taller than that window.
   var panel_h: float = panel.get_combined_minimum_size().y
   var line_h: float = message.get_theme_default_font().get_height(font_size)
   var panel_top: float = minf(maxf(panel.position.y, message.position.y + text_height + spacing + 10.0), size.y - panel_h - 8.0)
   panel_top = maxf(panel_top, message.position.y + line_h * 3.0 + 12.0)
   panel.position.y = panel_top
   var room: float = panel.position.y - message.position.y - 8.0
   if text_height + spacing > room + 0.5:
    # C1875: reserve a strip under the window for the "scroll for more" cue.
    # C1884: land the window's edge between lines, so the cut text is a whole
    # line rather than glyphs sliced through the middle.
    var pitch: float = line_h + message.get_theme_constant("line_spacing")
    var window_h: float = maxf(room - 26.0, 24.0)
    if pitch > 1.0:
     var whole: float = floorf(window_h / pitch) * pitch
     if whole >= pitch: window_h = whole
    show_summary_scroll(message.position.x, message.position.y, message.size.x, window_h)
   else:
    hide_summary_scroll(message.position.x, message.position.y, message.size.x, text_height + spacing)
   if text_result and panel.position.y + panel_h + 8.0 > size.y + 0.5:
    # Even a bottom-anchored column does not fit: close the gaps as a last
    # resort rather than clipping a control.
    var overflow: float = panel.position.y + panel_h + 8.0 - size.y
    var visible_buttons := 0
    for button in card_buttons():
     if button.visible: visible_buttons += 1
    var gap: int = panel.get_theme_constant("separation")
    if visible_buttons > 1:
     panel.add_theme_constant_override("separation", maxi(1, gap - ceili(overflow / float(visible_buttons - 1))))
  elif text_result:
   # A portrait screen can be tall enough for the regular layout but still
   # too short for a dense result and its six controls at their usual anchors.
   var latest_panel_y: float = size.y - panel.get_combined_minimum_size().y - 8.0
   var text_room: float = text_height + spacing + 10.0
   message.position.y = minf(message.position.y, maxf(15.0, latest_panel_y - text_room))
   panel.position.y = maxf(message.position.y + text_room, minf(panel.position.y, latest_panel_y))
   summary_rect = Rect2(message.position, Vector2(message.size.x, text_room))
  elif paused:
   # C2198: a pause card that outgrows its slot drew its last line over the
   # Resume button (Chase at 320x568 with a guard window and a power-up made
   # ten lines and a -37px gap). Give the summary room: push the button column
   # down while the screen has space below it, then lift the text only as far
   # as the live HUD allows, and keep 8px clear either way.
   var text_need: float = text_height + spacing + 8.0
   var text_floor: float = 15.0
   if hud.visible:
    text_floor = maxf(text_floor, hud.position.y + hud.get_minimum_size().y + 8.0)
   var room_below: float = panel.position.y - text_floor
   if text_need > room_below:
    var panel_bottom: float = panel.position.y + panel.get_combined_minimum_size().y
    var push: float = minf(text_need - room_below, size.y - 8.0 - panel_bottom)
    panel.position.y += maxf(0.0, push)
   var pause_room: float = panel.position.y - 8.0 - (text_height + spacing)
   if message.position.y > pause_room:
    message.position.y = maxf(text_floor, pause_room)
    summary_rect = Rect2(message.position, Vector2(message.size.x, text_height + spacing))
  story_back.position = summary_rect.position - Vector2(4, 4)
  story_back.size = Vector2(summary_rect.size.x + 8.0, minf(summary_rect.size.y + 8.0, panel.position.y - story_back.position.y - 8.0))
  story_back.show()
 if is_instance_valid(opening_card): opening_card.arrange(self)
 pause_button.size.x = maxf(92.0, pause_button.get_combined_minimum_size().x)
 pause_button.position.x = size.x - pause_button.size.x - 12.0
 # The shorter 667x375 landscape canvas needs a slimmer center column
 # to fit beside the pulsing stats chip. Keep the live placement guard.
 var slim_header: bool = uses_raised_run_header(size) and size.x < 960.0
 var readout_width := 288.0 if slim_header else 350.0
 # The live stats chip is wider than Pause. Move the middle stack slightly
 # right on the tight canvas to leave room for its brief score pulse.
 var readout_center: float = size.x * 0.5 + (18.0 if slim_header else 0.0)
 if slim_header:
  message.size.x = readout_width
  message.position.x = readout_center - message.size.x * 0.5
 status_label.size.x = readout_width
 progress_label.size.x = readout_width
 status_label.position.x = readout_center - status_label.size.x * 0.5
 progress_label.position.x = readout_center - progress_label.size.x * 0.5
 var fire_only = not options.buttons and guardian_combat()
 var available: float = size.x - 2.0 * TOUCH_EDGE
 var width := minf(96, available) if fire_only else minf(480, available) if options.hand == "center" else minf(TOUCH_SIDE_WIDTH, available)
 var center = size.x/2 if options.hand == "center" else width/2 + TOUCH_EDGE if options.hand == "left" else size.x - width/2 - TOUCH_EDGE
 controls.anchor_left = 0
 controls.anchor_right = 0
 controls.offset_left = center-width/2
 controls.offset_right = center+width/2
 if reflow_live and running and not paused:
  # Resizes and preference changes can relayout between gameplay updates.
  # Refit the existing readouts now, without rewriting their content.
  layout_live_readouts(guardian_combat() and not finale,
   mode == "chase" and run_goal and magnet_time <= 0.0 and chain <= 0)

func layout_moons(size: Vector2):
 if moons.size() != 3: return
 var landscape = size.x > size.y
 for i in range(moons.size()):
  moons[i].scale=Vector3.ONE
  var fraction = (0.40 + i*0.10) if landscape else (0.20+i*0.25)
  var pixel_y = maxf(265.0,size.y*0.32)+(1-i)*13.0
  # Keep celestial silhouettes below the full objective text band.
  moons[i].position = camera.project_position(Vector2(size.x*fraction,pixel_y),60.0+i*15.0)
  if landscape and size.y<650 and (visual_world_index<0 or (dunes_visual and dunes_visual.active) or (sea_visual and sea_visual.active)):
   # Compact skies need satellites above the terrain, outside the text column.
   # The open Moonbridge has no scenery up there, so its moons can be larger.
   moons[i].scale=Vector3.ONE*([0.85,0.65,0.55][i] if visual_world_index<0 else [0.48,0.30,0.20][i])
   var across: float = [0.22,0.76,0.86][i] if visual_world_index<0 else [0.13,0.82,0.93][i]
   moons[i].position=camera.project_position(Vector2(size.x*across,size.y*0.30),60.0+i*15.0)

 if meadow_visual and visual_world_index==0: meadow_visual.layout_moons(size)
 if comet_visual and visual_world_index==4: comet_visual.layout_moons(size)
 if grove_visual and visual_world_index==2: grove_visual.layout_moons(size)
 if palace_visual and visual_world_index==5: palace_visual.layout_moons(size)
 if dunes_visual and visual_world_index==1: dunes_visual.layout_moons(size)
 if sea_visual and visual_world_index==3: sea_visual.layout_moons(size)

func configure_window():
 var physical = get_window().size
 if physical.x > physical.y:
  get_window().content_scale_size = Vector2i(maxi(700,physical.x),maxi(500,physical.y))
 else: get_window().content_scale_size = Vector2i(390,844)
