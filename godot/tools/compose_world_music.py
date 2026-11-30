#!/usr/bin/env python3
"""W14: per-moon variations of the 46.08 s Neon Rush loop.

Same asset contract as the 29 Nov base track (tools/compose_music.py):
22050 Hz mono 16-bit WAV, RMS normalized to -30.5 dBFS, gentle C major
pentatonic character, exact seam by construction (6-bar chord cycle x 4,
release tail folded onto the head). Each world varies tempo, register,
phrase order, timbre and bell pitch while keeping the chord cycle and the
pentatonic lead vocabulary of the base track.

Usage: python3 tools/compose_world_music.py <out_dir>
Writes music_meadow.wav, music_dunes.wav, music_grove.wav, music_sea.wav,
music_comet.wav, music_palace.wav into <out_dir>.
"""
import math, struct, sys, wave

SR = 22050
EIGHTH_UNIT = 0.5           # in beats
CYCLE_BARS = 6
CYCLES = 4
BARS = CYCLE_BARS * CYCLES  # 24 bars
TAIL = 2.4

# Base track material (from tools/compose_music.py).
CHORDS = [
    ('C3', ['C4', 'E4', 'G4']),
    ('A2', ['A3', 'C4', 'E4']),
    ('F2', ['F3', 'A3', 'C4']),
    ('G2', ['G3', 'B3', 'D4']),
    ('F2', ['F3', 'A3', 'C4']),
    ('C3', ['C4', 'E4', 'G4']),
]
PHRASES = [
    [[('C5',1),('E5',1),('D5',1),('E5',1),('G5',2),('E5',2)],
     [('D5',1),('E5',1),('C5',2),('A4',2),('C5',2)],
     [('D5',2),('E5',2),('C5',4)]],
    [[('E5',1),('G5',1),('A5',1),('G5',1),('E5',2),('D5',2)],
     [('E5',1),('G5',1),('A5',2),('G5',1),('E5',1),('D5',2)],
     [('C5',2),('D5',2),('E5',4)]],
    [[('A5',1),('G5',1),('E5',1),('G5',1),('A5',2),('G5',2)],
     [('E5',1),('D5',1),('C5',2),('D5',2),('E5',2)],
     [('G5',2),('E5',2),('D5',4)]],
    [[('E5',1),('D5',1),('C5',1),('D5',1),('E5',2),('C5',2)],
     [('A4',1),('C5',1),('D5',2),('E5',2),('G4',2)],
     [('C5',4),('A4',2),('C5',2)]],
]

def freq(name):
    names = 'C C# D D# E F F# G G# A A# B'.split()
    octave = int(name[-1])
    midi = names.index(name[:-1]) + (octave + 1) * 12
    return 440.0 * 2 ** ((midi - 69) / 12)

def transpose_note(name, semis):
    names = 'C C# D D# E F F# G G# A A# B'.split()
    midi = names.index(name[:-1]) + (int(name[-1]) + 1) * 12 + semis
    return names[midi % 12] + str(midi // 12 - 1)

def transpose_phrases(phrases, semis):
    return [[[ (transpose_note(n, semis), u) if n else (n, u) for n, u in group] for group in cycle] for cycle in phrases]

def env(t, dur, attack=0.006, release=0.09):
    if t < 0 or t > dur:
        return 0.0
    a = min(1.0, t / attack)
    r = min(1.0, max(0.0, (dur - t)) / release)
    return a * r

def lead_tone(f, t, bright=0.18):
    return math.sin(2*math.pi*f*t) + bright * math.sin(2*math.pi*3*f*t)

def flute_tone(f, t):
    # soft breathy lead: sine with gentle vibrato
    vib = 1.0 + 0.004 * math.sin(2*math.pi*5.2*t)
    return math.sin(2*math.pi*f*vib*t) + 0.06 * math.sin(2*math.pi*2*f*t)

def bass_tone(f, t):
    return math.sin(2*math.pi*f*t) + 0.08 * math.sin(2*math.pi*2*f*t)

def pad_tone(f, t, det=1.003):
    return 0.5 * (math.sin(2*math.pi*f*t) + math.sin(2*math.pi*f*det*t))

def bell_tone(f, t, decay=6.0):
    return math.sin(2*math.pi*f*t) * math.exp(-t * decay)

# Per-moon variation knobs.
WORLDS = {
    # Meadow Moon: the base statement, unchanged material.
    'meadow': dict(bpm=125.0, phrase_order=[0,1,2,3], shift=0, lead='tri', bright=0.18,
                   bell='C6', bell_every=6, pad_det=1.003, bass_gain=0.34),
    # Silver Dunes: slower, lower register, warm and sparse.
    'dunes':  dict(bpm=112.0, phrase_order=[0,3,1,2], shift=-2, lead='tri', bright=0.12,
                   bell='A5', bell_every=6, pad_det=1.004, bass_gain=0.38),
    # Cinnamon Grove: flute-like lead, answered phrase order, higher bell.
    'grove':  dict(bpm=121.0, phrase_order=[0,2,1,3], shift=0, lead='flute', bright=0.0,
                   bell='E6', bell_every=3, pad_det=1.002, bass_gain=0.32),
    # Storm Sea: driving tempo, wider pad swell, deeper bell.
    'sea':    dict(bpm=132.0, phrase_order=[1,2,3,0], shift=0, lead='tri', bright=0.22,
                   bell='G5', bell_every=6, pad_det=1.006, bass_gain=0.40),
    # Shadow Comet: darkest - low lead, subdued pad, rare slow bell.
    'comet':  dict(bpm=118.0, phrase_order=[3,2,1,0], shift=-4, lead='tri', bright=0.10,
                   bell='C6', bell_every=6, pad_det=1.005, bass_gain=0.36),
    # Guanghan Palace: ceremonial - stately tempo, octave-bright lead, bell every 3 bars.
    'palace': dict(bpm=108.0, phrase_order=[0,1,2,3], shift=2, lead='tri', bright=0.26,
                   bell='G6', bell_every=3, pad_det=1.002, bass_gain=0.34),
}

def render(world, out_path):
    w = WORLDS[world]
    beat = 60.0 / w['bpm']
    bar = 4 * beat
    eighth = beat * EIGHTH_UNIT
    total = BARS * bar
    n = int(round(total * SR))
    tail_n = int(round(TAIL * SR))
    sig = [0.0] * (n + tail_n)

    def add(start_s, dur_s, gain, fn):
        i0 = int(round(start_s * SR))
        i1 = min(len(sig), int(round((start_s + dur_s) * SR)))
        for i in range(i0, i1):
            t = (i - i0) / SR
            sig[i] += gain * fn(t)

    phrases = transpose_phrases(PHRASES, w['shift'])
    chords = [(transpose_note(r, w['shift']), [transpose_note(x, w['shift']) for x in tri]) for r, tri in CHORDS]
    for cycle in range(CYCLES):
        for bar_in_cycle, (root, triad) in enumerate(chords):
            bar_i = cycle * CYCLE_BARS + bar_in_cycle
            t0 = bar_i * bar
            add(t0, bar, w['bass_gain'], lambda t, f=freq(root): bass_tone(f, t) * env(t, bar, 0.01, 0.3))
            for note in triad:
                f = freq(note)
                add(t0, bar, 0.10, lambda t, f=f: pad_tone(f, t, w['pad_det']) * env(t, bar, 0.4, 0.6))
            if bar_in_cycle % w['bell_every'] == 0:
                add(t0, 1.2, 0.14, lambda t, f=freq(w['bell']): bell_tone(f, t))
        t = cycle * CYCLE_BARS * bar
        for group in phrases[w['phrase_order'][cycle]]:
            for name, units in group:
                dur = units * eighth
                if name:
                    f = freq(name)
                    if w['lead'] == 'flute':
                        add(t, dur, 0.5, lambda tt, f=f, d=dur: flute_tone(f, tt) * env(tt, d))
                    else:
                        add(t, dur, 0.5, lambda tt, f=f, d=dur: lead_tone(f, tt, w['bright']) * env(tt, d))
                t += dur

    for i in range(tail_n):
        sig[i] += sig[n + i]
    sig = sig[:n]

    rms_raw = math.sqrt(sum(x * x for x in sig) / len(sig))
    scale = (10 ** (-30.5 / 20)) / rms_raw
    pcm = [int(max(-32768, min(32767, round(x * scale * 32767)))) for x in sig]
    with wave.open(out_path, 'wb') as wav:
        wav.setnchannels(1)
        wav.setsampwidth(2)
        wav.setframerate(SR)
        wav.writeframes(struct.pack('<%dh' % len(pcm), *pcm))
    rms = math.sqrt(sum(x * x for x in pcm) / len(pcm))
    peak = 20 * math.log10(max(abs(x) for x in pcm) / 32767)
    print('%s: seconds %.2f rms_db %.2f peak_db %.2f' % (world, len(pcm) / SR, 20 * math.log10(rms / 32767), peak))

if __name__ == '__main__':
    out_dir = sys.argv[1]
    for world in WORLDS:
        render(world, out_dir.rstrip('/') + '/music_%s.wav' % world)
