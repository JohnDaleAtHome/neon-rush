#!/usr/bin/env python3
"""W15 machine QA for short cues: contract + click-free edges."""
import math, struct, sys, wave

def qa(path):
    with wave.open(path, 'rb') as w:
        assert w.getnchannels() == 1 and w.getsampwidth() == 2, 'mono 16-bit required'
        assert w.getframerate() == 22050, '22050 Hz required'
        raw = w.readframes(w.getnframes())
    pcm = struct.unpack('<%dh' % (len(raw) // 2), raw)
    seconds = len(pcm) / 22050
    assert seconds < 2.0, 'cue must stay under 2.0 s'
    peak = max(abs(x) for x in pcm)
    peak_db = 20 * math.log10(peak / 32767)
    # New W15 cues are rendered at -16 dBFS; the ceiling is -11.5 because the
    # legacy bell.wav already sits at -11.94 and must not be re-mastered here.
    assert peak_db < -11.5, 'peak %.2f dBFS over the -11.5 cue ceiling' % peak_db
    rms = math.sqrt(sum(x * x for x in pcm) / len(pcm))
    rms_db = 20 * math.log10(rms / 32767)
    assert rms_db > -40.0, 'cue is effectively silent'
    # edges start/end near zero so rapid retriggers do not click
    assert abs(pcm[0]) < peak * 0.05 and abs(pcm[-1]) < peak * 0.05, 'cue edge not faded'
    print('%s: OK %.2fs peak %.2f rms %.2f' % (path.split('/')[-1], seconds, peak_db, rms_db))

for path in sys.argv[1:]:
    qa(path)
