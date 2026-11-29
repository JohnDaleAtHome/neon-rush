extends RefCounted
# Star storm: the falling-stars finale after the Guardian is calmed.
# A short, non-lethal celebration window: stars rain onto the track and can
# be caught for bonus score; missing one costs nothing. The fight is already
# won, so the storm never hurts and never gates the reunion.
const DURATION=5.0
const SPAWN_EVERY=0.35
var age=0.0
var spawn_clock=0.0
func reset():
 age=0.0
 spawn_clock=0.0
func step(dt:float)->Dictionary:
 if not is_finite(dt) or dt<0: return {"event":"invalid"}
 age+=dt
 spawn_clock+=dt
 if spawn_clock>=SPAWN_EVERY:
  spawn_clock-=SPAWN_EVERY
  return {"event":"spawn","done":false}
 return {"event":"none","done":age>=DURATION}
