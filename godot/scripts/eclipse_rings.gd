extends RefCounted
# Eclipse rings: the Guardian's second authored attack.
# Every RING_EVERY-th closed shield window from FIRST_WINDOW on, the Guardian
# telegraphs and then launches a ring that spans all three lanes. Lane dodges
# do not help; only a jump clears it, so safe ground shrinks to airborne.
# An opened shield window cancels a pending telegraph and consumes the window,
# so a ring never launches into the player's firing window by surprise.
const FIRST_WINDOW=2
# ring_every is an opt-in tuning knob (default = shipped 3).
var ring_every=3
const TELEGRAPH_SECONDS=1.2
var launched_window=-1
var telegraphing=false
var telegraph_age=0.0
func is_ring_window(window:int)->bool:
 return window>=FIRST_WINDOW and (window-FIRST_WINDOW)%ring_every==0
func reset():
 launched_window=-1
 telegraphing=false
 telegraph_age=0.0
func step(dt:float,closed:bool,window:int)->Dictionary:
 if not is_finite(dt) or dt<0 or window<0: return {"event":"invalid"}
 if not closed:
  telegraphing=false
  telegraph_age=0.0
  launched_window=window
  return {"event":"none"}
 if window<FIRST_WINDOW or (window-FIRST_WINDOW)%ring_every!=0: return {"event":"none"}
 if launched_window==window: return {"event":"none"}
 if not telegraphing:
  telegraphing=true
  telegraph_age=0.0
  return {"event":"telegraph"}
 telegraph_age+=dt
 if telegraph_age>=TELEGRAPH_SECONDS:
  telegraphing=false
  launched_window=window
  return {"event":"launch"}
 return {"event":"none"}
