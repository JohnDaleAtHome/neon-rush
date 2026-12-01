# W25-W26 buffer: character polish log

## Step 1: Mochi cheek tufts + ear-base work (this commit)
tools_build/build_mochi.py changes:
- Cheek fuzz: fur_tuft() existed but was never called. Now adds one tapered
  cheek tuft per side (concept silhouette), material Bunny_Main, skinned to
  the nearest head vert.
- Ear base: dropped the leftover Bunny_Secondary inner-ear blades (120 faces
  above jaw height) that were redundant with the rebuilt inner ears.
- Ear base: the rebuilt ear's base is flared (lower, wider anchor) so the ear
  attaches with a smooth white transition instead of a hard rim.
- Ear base: 447 leftover shell verts had inward-facing thin-shell normals;
  re-pointed radially outward so they light like surrounding fur.

Rendered evidence (xvfb + opengl3, 800x800): /tmp/w25_final_head.png,
/tmp/w25_final_side.png - cheek tufts read as fur, ear bases attach clean.

KNOWN REMAINING NIT (not fixed this step): dark speckled patch at the
temple/ear-base. Probes (surface overrides) show it is NOT the Bunny_Main
shell, NOT the inner ears, NOT Eye_Liner (small flecks only), NOT the nose:
it sits UNDER the white fur shell and is exposed when the shell is removed,
which means simply deleting the shell makes it worse. Next step: identify
the prim (index-shifted probe after the tuft append) and tuck or cover it;
likely candidates are the swept ear locks or a secondary-material interior
piece. Wu Gang beard/arms, Chang'e ribbons, reunion diorama size, DODGE
label overlap and the pale slab remain queued after that.

## Regression
103/103 suites pass (21+20+20+22+20).

## Step 2: temple-speckle probe round 2 (nit NOT resolved, logged)
Index-correct surface probes (tools/w25_prim_probe.gd, current 18-surface
GLB): the dark speckled arcs at the ear bases are NOT surf16 inner ears
(hiding surf16 leaves the arcs), NOT surf7 outer ears/locks/tufts, NOT
surf1 secondary remainder, NOT surf17 Eye_Liner. surf0 override colors the
head but the arcs keep their speckle, so the arcs are a second layer at the
same depth as the surf0 temple shell: either surf0's own back layer
z-fighting the front, or shadowed fur under the noise fiber texture.
Deleting position-masked shell faces (both layers) exposes dark interior
and looks worse. Widened the radial-normal re-point to the Head-skinned
temple band (449 verts total) with no visual change, which rules out a
pure lighting-normal cause.
Next step if revisited: delete ONLY the inner-radius layer of surf0 temple
faces (radial distance below the shell median) instead of both layers, or
accept the arcs as fur texture at 390px gameplay size (they are far less
visible at gameplay distance than in the 800px close-ups).
