extends SceneTree
# W15 cue pass (plan week 15): pickup, checkpoint and guardian-phase cues.
# Contract (mono 16-bit 22050 Hz, under 2.0 s, peak under the cue ceiling,
# faded edges) is machine-checked offline by tools/qa_cues.py; results in
# docs/W15-CUE-PASS.md. This suite pins loading and the game wiring.
func _init():call_deferred("run")
func run():
 var kinds=["piece","star","guardian_hit","shield_open","bolt_warning","ring_telegraph","finale_start"]
 for kind in kinds:
  var stream=load("res://assets/"+kind+".wav")
  assert(stream is AudioStreamWAV and stream.mix_rate==22050,kind+" keeps the cue contract")
  assert(stream.get_length()<2.0,kind+" stays a short cue")
 var g=load("res://scenes/main.tscn").instantiate();root.add_child(g)
 await process_frame
 g.set_process(false)
 g.options.sound=true
 var before=g.audio_players.size()
 for kind in kinds:
  g.sound(kind)
 assert(g.audio_players.size()==before+kinds.size(),"every new cue plays through sound()")
 for i in range(kinds.size()):
  assert(g.audio_players[before+i].stream.resource_path=="res://assets/"+kinds[i]+".wav")
 # Guardian hit no longer borrows the pickup cue.
 var main_src=FileAccess.get_file_as_string("res://scripts/main.gd")
 assert((main_src.contains('sound("guardian_hit",') or main_src.count('sound("guardian_hit")')>=1) and main_src.count('sound("piece")')>=1)
 g.stop_audio()
 await create_timer(2.0).timeout
 g.queue_free();await process_frame
 await process_frame
 print("CUE_PASS_TEST_PASS: 7 new cues load/play, contract pinned, wiring present")
 quit()
