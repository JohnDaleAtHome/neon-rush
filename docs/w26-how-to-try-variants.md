# How to try the tuning variants (Dec 9 changelog note)

Nothing is deployed. The shipped game is unchanged; both variants default off
and only exist in the repo. Vic does not need to do anything for the default
game to stay exactly as it is.

The two variants, both optional:
- "Easier L4" (l4_ease): Shadow Comet hazards come ~30% less often (1.7s ->
  2.2s spacing). The level is proven fair as-is, this is purely a feel choice.
- "Spicier finale" (l5_intense): the guardian's aimed bolts warn 0.3s faster
  and eclipse rings come every 2nd shield window instead of every 3rd. Bots
  still dodge everything, so it should add tension without unfairness.

What Vic would need to approve to try them:
1. A local test build with the flags on (machine-built, no store/upload) - or
2. Turning either flag on by default in the repo, which changes the real game
   and ships with the next approved release.
Both are his call; nothing changes without his yes. Per standing rules there
is no deployment to staging or live, and no new spending.

If he wants to try them, the fastest path is: he says yes to a test build, we
build locally, he plays L4 and the finale, and tells us which feel to keep.
