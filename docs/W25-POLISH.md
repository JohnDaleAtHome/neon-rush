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
