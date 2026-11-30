#!/usr/bin/env python3
"""W15 cue pass: short synthesized cues for pickup, checkpoint and guardian
phases. Same asset contract as the legacy cues: 22050 Hz mono 16-bit WAV,
under 2.0 s, peak under -12 dBFS. Original synthesis, no third-party audio.

Usage: python3 tools/compose_cues.py <out_dir>
"""
import math, struct, sys, wave

SR = 22050

def freq(name):
    names = 'C C# D D# E F F# G G# A A# B'.split()
    octave = int(name[-1])
    midi = names.index(name[:-1]) + (octave + 1) * 12
    return 440.0 * 2 ** ((midi - 69) / 12)

def env(t, dur, attack=0.005, release=0.08):
    if t < 0 or t > dur:
        return 0.0
    return min(1.0, t / attack) * min(1.0, max(0.0, dur - t) / release)

def sine(f, t):
    return math.sin(2 * math.pi * f * t)

def bell(f, t, decay=7.0):
    return (sine(f, t) + 0.35 * sine(f * 2.01, t)) * math.exp(-t * decay)

def clang(f, t):
    # inharmonic metallic hit for the guardian
    return (sine(f, t) + 0.5 * sine(f * 2.76, t) + 0.3 * sine(f * 5.4, t)) * math.exp(-t * 9.0)

def render(path, dur, parts):
    n = int(round(dur * SR))
    sig = [0.0] * n
    for start, gain, fn in parts:
        i0 = int(round(start * SR))
        for i in range(i0, n):
            t = (i - i0) / SR
            sig[i] += gain * fn(t)
    peak = max(abs(x) for x in sig)
    scale = (10 ** (-16.0 / 20)) / peak   # cue peak target -16 dBFS, under the -12 ceiling
    pcm = [int(max(-32768, min(32767, round(x * scale * 32767)))) for x in sig]
    with wave.open(path, 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(struct.pack('<%dh' % len(pcm), *pcm))
    print('%s: %.2fs peak -16.0 dBFS' % (path.split('/')[-1], dur))

CUES = {
    # Bridge piece banked at a checkpoint: bright rising chime.
    'piece': (0.9, [
        (0.00, 0.9, lambda t: bell(freq('E5'), t) * env(t, 0.9, 0.004, 0.5)),
        (0.12, 0.9, lambda t: bell(freq('G5'), t) * env(t, 0.78, 0.004, 0.5)),
        (0.24, 1.0, lambda t: bell(freq('C6'), t) * env(t, 0.66, 0.004, 0.55)),
    ]),
    # Starlight catch in the finale: high soft twinkle.
    'star': (0.7, [
        (0.00, 0.8, lambda t: bell(freq('G6'), t, 9.0) * env(t, 0.7, 0.003, 0.4)),
        (0.07, 0.6, lambda t: bell(freq('C7'), t, 10.0) * env(t, 0.63, 0.003, 0.4)),
    ]),
    # Guardian hit: low metallic clang (replaces the reused coin).
    'guardian_hit': (1.1, [
        (0.00, 1.0, lambda t: clang(freq('A3'), t) * env(t, 1.1, 0.003, 0.6)),
        (0.00, 0.5, lambda t: sine(freq('A2'), t) * env(t, 0.35, 0.004, 0.2)),
    ]),
    # Shield opens: short rising two-note "ready".
    'shield_open': (0.6, [
        (0.00, 0.85, lambda t: sine(freq('D5'), t) * env(t, 0.18, 0.006, 0.10)),
        (0.16, 0.95, lambda t: sine(freq('A5'), t) * env(t, 0.44, 0.006, 0.30)),
    ]),
    # Guardian aim warning: urgent double ping.
    'bolt_warning': (0.65, [
        (0.00, 0.9, lambda t: sine(freq('F#5'), t) * env(t, 0.16, 0.004, 0.08)),
        (0.20, 0.9, lambda t: sine(freq('F#5'), t) * env(t, 0.16, 0.004, 0.08)),
        (0.40, 0.7, lambda t: sine(freq('D5'), t) * env(t, 0.25, 0.004, 0.15)),
    ]),
    # Eclipse ring telegraph: low swelling tone.
    'ring_telegraph': (1.4, [
        (0.00, 0.9, lambda t: sine(freq('G3'), t) * env(t, 1.4, 0.35, 0.7)),
        (0.00, 0.5, lambda t: sine(freq('D4'), t) * env(t, 1.4, 0.45, 0.7)),
    ]),
    # Finale start: bell arpeggio answering the checkpoint chime.
    'finale_start': (1.8, [
        (0.00, 0.9, lambda t: bell(freq('C5'), t) * env(t, 1.8, 0.004, 1.0)),
        (0.16, 0.9, lambda t: bell(freq('E5'), t) * env(t, 1.64, 0.004, 1.0)),
        (0.32, 0.9, lambda t: bell(freq('G5'), t) * env(t, 1.48, 0.004, 1.1)),
        (0.48, 1.0, lambda t: bell(freq('C6'), t) * env(t, 1.32, 0.004, 1.2)),
    ]),
}

if __name__ == '__main__':
    out_dir = sys.argv[1].rstrip('/')
    for name, (dur, parts) in CUES.items():
        render('%s/%s.wav' % (out_dir, name), dur, parts)
