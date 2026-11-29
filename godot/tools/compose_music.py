#!/usr/bin/env python3
"""Compose an original, longer Neon Rush music loop.

Same asset contract as the legacy 3.84 s loop: 22050 Hz mono 16-bit WAV,
peak near -12 dBFS, gentle pentatonic character (C major pentatonic, matching
the legacy motif C-E-D / E-G / D-C-A). Perfect seam by construction: the
6-bar chord cycle repeats exactly, 24 bars = 4 cycles, and the release tail
of bar 24 is folded onto the head (bar 25 harmony == bar 1 harmony).
"""
import math, struct, wave

SR = 22050
BPM = 125.0
BEAT = 60.0 / BPM            # 0.48 s
BAR = 4 * BEAT               # 1.92 s
CYCLE_BARS = 6
CYCLES = 4
BARS = CYCLE_BARS * CYCLES   # 24 bars = 46.08 s
TAIL = 2.4                   # release tail folded onto the head

NOTE = {n: 440.0 * 2 ** ((m - 69) / 12) for m, n in
        [(m, 'C C# D D# E F F# G G# A A# B'.split()[m % 12] + str(m // 12 - 1)) for m in range(24, 108)]}

def freq(name):
    names = 'C C# D D# E F F# G G# A A# B'.split()
    octave = int(name[-1])
    midi = names.index(name[:-1]) + (octave + 1) * 12
    return 440.0 * 2 ** ((midi - 69) / 12)

# Harmony: one chord per bar, 6-bar cycle. (root, triad)
CHORDS = [
    ('C3', ['C4', 'E4', 'G4']),
    ('A2', ['A3', 'C4', 'E4']),
    ('F2', ['F3', 'A3', 'C4']),
    ('G2', ['G3', 'B3', 'D4']),
    ('F2', ['F3', 'A3', 'C4']),
    ('C3', ['C4', 'E4', 'G4']),
]

# Lead phrases: three 2-bar groups per 6-bar cycle, eighth-note grid
# (1 = eighth, 2 = quarter, ...); each group sums to 8 units = 2 bars.
# Derived from the legacy motif, resolved over 6 bars.
PHRASES = [
    # cycle 1: statement
    [[('C5',1),('E5',1),('D5',1),('E5',1),('G5',2),('E5',2)],
     [('D5',1),('E5',1),('C5',2),('A4',2),('C5',2)],
     [('D5',2),('E5',2),('C5',4)]],
    # cycle 2: rise
    [[('E5',1),('G5',1),('A5',1),('G5',1),('E5',2),('D5',2)],
     [('E5',1),('G5',1),('A5',2),('G5',1),('E5',1),('D5',2)],
     [('C5',2),('D5',2),('E5',4)]],
    # cycle 3: answer
    [[('A5',1),('G5',1),('E5',1),('G5',1),('A5',2),('G5',2)],
     [('E5',1),('D5',1),('C5',2),('D5',2),('E5',2)],
     [('G5',2),('E5',2),('D5',4)]],
    # cycle 4: resolve home
    [[('E5',1),('D5',1),('C5',1),('D5',1),('E5',2),('C5',2)],
     [('A4',1),('C5',1),('D5',2),('E5',2),('G4',2)],
     [('C5',4),('A4',2),('C5',2)]],
]
EIGHTH = BEAT / 2  # grid unit used above (1 = eighth, 2 = quarter, ...)

def env(t, dur, attack=0.006, release=0.09):
    if t < 0 or t > dur:
        return 0.0
    a = min(1.0, t / attack)
    r = min(1.0, max(0.0, (dur - t)) / release)
    return a * r

def lead_tone(f, t):
    # triangle-ish: fundamental + soft 3rd harmonic
    return math.sin(2*math.pi*f*t) + 0.18 * math.sin(2*math.pi*3*f*t)

def bass_tone(f, t):
    return math.sin(2*math.pi*f*t) + 0.08 * math.sin(2*math.pi*2*f*t)

def pad_tone(f, t, det=1.003):
    return 0.5 * (math.sin(2*math.pi*f*t) + math.sin(2*math.pi*f*det*t))

def bell_tone(f, t):
    return math.sin(2*math.pi*f*t) * math.exp(-t * 6.0)

total = BARS * BAR
N = int(round(total * SR))
tailN = int(round(TAIL * SR))
sig = [0.0] * (N + tailN)

def add(start_s, dur_s, gain, fn):
    i0 = int(round(start_s * SR))
    i1 = min(len(sig), int(round((start_s + dur_s) * SR)))
    for i in range(i0, i1):
        t = (i - i0) / SR
        sig[i] += gain * fn(t)

for cycle in range(CYCLES):
    for bar_in_cycle, (root, triad) in enumerate(CHORDS):
        bar = cycle * CYCLE_BARS + bar_in_cycle
        t0 = bar * BAR
        # bass: root whole note
        add(t0, BAR, 0.34, lambda t, f=freq(root): bass_tone(f, t) * env(t, BAR, 0.01, 0.3))
        # pad: triad half notes
        for note in triad:
            f = freq(note)
            add(t0, BAR, 0.10, lambda t, f=f: pad_tone(f, t) * env(t, BAR, 0.4, 0.6))
        # bell sparkle at each cycle start (story bell motif)
        if bar_in_cycle == 0:
            add(t0, 1.2, 0.14, lambda t, f=freq('C6'): bell_tone(f, t))

    # lead phrase for this cycle: 3 groups of 2 bars each
    t = cycle * CYCLE_BARS * BAR
    for group in PHRASES[cycle]:
        for name, units in group:
            dur = units * EIGHTH
            if name:
                f = freq(name)
                add(t, dur, 0.5, lambda tt, f=f, d=dur: lead_tone(f, tt) * env(tt, d))
            t += dur

# fold the tail onto the head for an exact seam (bar 25 == bar 1 harmony)
for i in range(tailN):
    sig[i] += sig[N + i]
sig = sig[:N]

# normalize to the legacy loop's loudness (RMS -30.5 dBFS), preserving the
# existing music/cue balance; peak lands where the material puts it
rms_raw = math.sqrt(sum(x * x for x in sig) / len(sig))
target_rms = 10 ** (-30.5 / 20)
scale = target_rms / rms_raw
pcm = [int(max(-32768, min(32767, round(x * scale * 32767)))) for x in sig]

with wave.open('/downloads/music-new.wav', 'wb') as w:
    w.setnchannels(1)
    w.setsampwidth(2)
    w.setframerate(SR)
    w.writeframes(struct.pack('<%dh' % len(pcm), *pcm))

# seam report
print('seconds', len(pcm) / SR, 'samples', len(pcm))
print('seam: last', pcm[-3:], 'first', pcm[:3])
rms = math.sqrt(sum(x * x for x in pcm) / len(pcm))
print('rms_db', round(20 * math.log10(rms / 32767), 2), 'peak_db', round(20 * math.log10(max(abs(x) for x in pcm) / 32767), 2))
