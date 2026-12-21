extends SceneTree
# W9: bridge-piece payoffs visible in play. Lantern footprints (L1 unlock
# trail), blossom gate (L2 unlock gate that opens during the walk), pearl
# calm (L3 unlock slows the storm hazards and keeps the calm crossing).
func _init():call_deferred('run')
func run():
 var g=load('res://scenes/main.tscn').instantiate();root.add_child(g);await process_frame;g.set_process(false)
 # L1: lantern footprints are authored paw prints along the walk path.
 g.options.buttons=true
 g.mode='story';g.level=1;g.pieces=['a'];g.start_level()
 assert(g.controls.visible,'ordinary story movement buttons are available')
 g.begin_unlock()
 assert(not g.controls.visible and g.pause_button.visible,'scripted crossing hides inert buttons but can still pause')
 g.toggle_pause();g.toggle_pause()
 assert(not g.controls.visible,'resuming does not restore inert buttons')
 assert(g.footprints.size()==14,'fourteen footprints')
 var f0=g.footprints[0]
 assert(f0.get_node_or_null('Pad')!=null and f0.get_node_or_null('Toe0')!=null and f0.get_node_or_null('Toe1')!=null and f0.get_node_or_null('Toe2')!=null,'paw print pad and toes')
 assert(f0.get_node('Pad').material_override.emission_enabled,'prints glow')
 assert(signf(g.footprints[0].position.x)!=signf(g.footprints[1].position.x),'prints alternate sides')
 assert(g.footprints[1].position.z<g.footprints[0].position.z,'prints trail onward')
 # L2: the blossom gate crowns the crossing and opens during the walk.
 g.level=2;g.pieces=['a','a'];g.start_level();g.begin_unlock()
 g.update_hud()
 assert(g.progress_label.text=="AUTO · BLOSSOM SAVES IN 5s", "the crossing names the piece that will be saved")
 var gate=g.gate
 assert(gate.get_node_or_null('BlossomGate/Post0')!=null and gate.get_node_or_null('BlossomGate/Post1')!=null and gate.get_node_or_null('BlossomGate/Lintel')!=null and gate.get_node_or_null('BlossomGate/Bloom4')!=null,'blossom gate structure')
 var y0=gate.get_node('BlossomGate/Lintel').position.y
 for i in 180: g.update_unlock(1./60)
 var y1=gate.get_node('BlossomGate/Lintel').position.y
 assert(y1>y0+0.3,'lintel lifts as the gate opens')
 assert(gate.get_node('BlossomGate/Bloom0').material_override.emission_energy_multiplier>1.5,'blossoms brighten')
 # Other levels carry no blossom gate.
 g.level=0;g.pieces=[];g.start_level()
 g.dew=3;g.update_hud()
 assert(is_equal_approx(g.chain_bar.size.x,90.0),"the meadow meter still counts dew before crossing")
 g.dew=6;g.begin_unlock();g.update_unlock(2.5)
 assert("launch pad sends Mochi" in g.message.text,"the automatic hop is described rather than framed as a control")
 assert(g.progress_label.text=="AUTO · MOON DEW SAVES IN 3s" and is_equal_approx(g.chain_bar.size.x,90.0),"the rounded-up crossing time keeps the original bar")
 g.toggle_pause()
 assert("Bridge crossing: 3s left" in g.message.text and "No moves needed.\nMoon Dew Vial saves on arrival." in g.message.text)
 g.update_unlock(1.5)
 assert(g.unlock_time == 2.5, "pausing does not drain the crossing countdown")
 g.toggle_pause();g.update_unlock(1.51)
 assert(g.progress_label.text=="AUTO · MOON DEW SAVES IN 1s" and g.level==0)
 assert("launch pad sends Mochi" in g.message.text, "resuming restores the scripted crossing message")
 assert(g.gate.get_node_or_null('BlossomGate')==null,'no blossom gate outside the grove')
 # L3: the tide pearl calms the storm - crossing slows and storm hazards calm.
 g.level=3;g.pieces=['a','a','a'];g.start_level()
 g.pickup_feedback="HALFWAY TO THE TIDE PEARL";g.pickup_feedback_time=1.8;g.update_hud()
 assert(g.status_label.text==g.pickup_feedback, "the halfway milestone is visible before the crossing")
 g.begin_unlock()
 assert(g.speed==7,'calm crossing speed')
 assert(g.playable_sea_exit(),'playable sea exit kept')
 g.update_hud()
 assert(g.progress_label.text == "CROSSING 0% · PEARL SAVES AT EXIT" and g.pieces.size()==3, "the playable crossing says when the Pearl will save, not that the crossing is automatic")
 assert(g.controls.visible,'the playable Sea exit keeps movement buttons')
 assert(g.status_label.text==g.story_line and not g.status_label.text.is_empty(), "the crossing outro replaces the old halfway milestone")
 g.pickup_feedback="SHIELD SAVED YOU";g.pickup_feedback_time=1.8;g.update_hud()
 assert(g.status_label.text=="HIT BLOCKED · SHIELD USED", "playable crossing keeps live shield feedback")
 var calmed=0
 for hazard in g.entities:
  if hazard.get_meta('kind') in ['low','beam']:
   assert(hazard.get_meta('calm',false)==true,'exit hazards calmed')
   calmed+=1
 assert(calmed==2,'both authored exit hazards calmed')
 # Calm slows the gate arc flicker and the whirlpool spin.
 var beam
 for hazard in g.entities:
  if hazard.get_meta('kind')=='beam': beam=hazard
 var arc=beam.find_children('*','Node3D',true,false).filter(func(n): return n.get_script()!=null and n.get_script().resource_path.ends_with('sea_arc_flicker.gd'))[0]
 arc._t=0.0
 arc._process(1.0)
 var calm_t=arc._t
 arc.get_parent().set_meta('calm',false)
 arc._t=0.0
 arc._process(1.0)
 assert(arc._t>calm_t*1.5,'storm flicker runs faster without the pearl calm')
 print('BRIDGE_PAYOFFS ok')
 quit()
