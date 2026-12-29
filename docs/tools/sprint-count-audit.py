import collections, datetime, pathlib, re, subprocess, sys
from zoneinfo import ZoneInfo
z=ZoneInfo('Asia/Singapore')
run=lambda *args: subprocess.check_output(args,text=True)
remote=run('git','ls-remote','git@github.com:JohnDaleAtHome/neon-rush.git','refs/heads/main').strip().split()[0]
assert remote == run('git','rev-parse','HEAD').strip(), 'Remote main differs from HEAD'
print('remote', remote, 'as of',datetime.datetime.now(z).isoformat(timespec='seconds'))
# A follow-up fix that completes an already-counted improvement is real work
# but not an independent improvement: it is listed here so the day's counted
# total does not double-count one player-facing change across several commits.
# C2337 counting rule (parent, Dec 28): an entry that only completes, extends
# or rewrites a fix already counted is a follow-up even when its own log entry
# never says so. Read the entry against the rest of the day: the first fix in a
# class counts, every later cycle in that same class is a follow-up. Applied
# conservatively - C2307 (copy rewritten because of C2400), C2323 and C2324
# (the caption-placement class opened by C2322) are follow-ups on that reading.
# Dec 29, applying the same reading to today's own commits: C2399ey completes the
# separator class C2399ew opened, and C2399fd and C2399fg extend the guide-gap class
# C2399fc opened (the guide naming an on-screen notice it did not explain). All three
# are real work and real evidence, but they are follow-ups, not independent cycles.
followup={ '2026-12-29': ['3c24ae49','2c7561d5','6a07662e'], '2026-12-26': ['53372b81','2ad00696','16a83fa7','8fdf9de3','26f91393','69a23eda'], '2026-12-27': ['c19d9085','cfd01e70','30773401','161c42ab','3b74e0bc','c5d6f503'], '2026-12-28': ['57d54b26','26570287','42f7e6f7','27920dcf','2599a040','c57a0f73','b0907e4f','2b1abf57','22553994','0110d593','8859c75c','36baf470','5000e54a','e3ea9722','a9ce9472','cc8554b6'] }
# Dec 29: C2399fp (3709344b) carried an [improve] subject but its change was reverted in
# 86083355 before anything shipped - it broke a cue the tests lock - so it does not count.
exclude={ '2026-12-29': ['3709344b'], '2026-12-11': ['4de1849','1a0850d'], '2026-12-12': ['7428f49','0094744','c7546d3'], '2026-12-16': ['76384b0','b9f71bf','f405378','d254636','575d10e','8b19cc1'], '2026-12-20':['88734eca'], '2026-12-21':['a7571a0b','b42a27fe'], '2026-12-25':['ab775ebe','10debf36','913e2676','79579abd'] }
# The initial Story goal cards gave incorrect objectives before the 7c1b4615 fix.
exclude['2026-12-26']=['185a1342','bbb474b9']
log=run('git','show',f'{remote}:docs/sprint-log.md')
for line in log.splitlines():
 if line.startswith('### Cycle 901 '):
  import re
  m=re.search(r'\(([\da-f]{7,})\)',line)
  if m: exclude['2026-12-17']=[m.group(1)]
assert '2026-12-17' in exclude
raw=collections.defaultdict(list); evidence=collections.Counter()
for row in run('git','log',remote,'--since=2026-12-10T23:59:59+08:00','--format=%H%x09%ct%x09%s').splitlines():
 h,epoch,s=row.split('\t',2)
 d=datetime.datetime.fromtimestamp(int(epoch),z).date().isoformat()
 # A cycle commit is counted when its subject carries the [improve] prefix, or
 # when it opens with its cycle id (C1916 ...) or the plain 'improve: ' variant
 # - a cycle that forgot the bracket form is still a real cycle commit, and the
 # report prints which form matched. C2019 (c33f2bf2) is the 'improve: ' case.
 if s.startswith('[improve]') or re.match(r'^C[0-9]{4} ',s) or s.startswith('improve: '): raw[d].append((h,s,datetime.datetime.fromtimestamp(int(epoch),z)))
 if s.startswith('[sprint]'): evidence[d]+=1
for d,rows in sorted(raw.items()):
 if not '2026-12-11' <= d <= datetime.datetime.now(z).date().isoformat(): continue
 xs=exclude.get(d,[])
 assert all(sum(h.startswith(x) for h,*_ in rows)==1 for x in xs),(d,xs)
 fs=followup.get(d,[])
 assert all(sum(h.startswith(x) for h,*_ in rows)==1 for x in fs),(d,fs)
 good=[r for r in rows if not any(r[0].startswith(x) for x in xs)]
 unmatched=[(h[:8],s) for h,s,_ in good if h[:7] not in log]
 counted=[r for r in good if not any(r[0].startswith(f) for f in fs)]
 print(d, 'raw',len(rows),'validated',len(good),'counted',len(counted),'followups',','.join(fs),'evidence',evidence[d],'exclusions',','.join(xs),'100th',counted[-100][2].strftime('%H:%M:%S') if len(counted)>=100 else '-')
 if d >= '2026-12-17' and unmatched: print('  unmatched: ',unmatched)
 # C2320: the follow-up dict is hand-maintained and has already drifted once
 # (a follow-up commit left out of it counts as an independent improvement).
 # Flag any commit whose own log entry calls itself a follow-up but is not in
 # the dict, so the drift shows up here instead of in the number.
 heads=re.findall(r'^## (C[0-9]{4}[a-z]?) - ([^\n]*)$', log, re.M)
 follow_words=set()
 for cid, title in heads:
  if 'follow-up' in title.lower(): follow_words.add(cid)
 drifting=[]
 for h,s,_ in counted:
  m=re.match(r'\[improve\] .*\((C[0-9]{4}[a-z]?)', s)
  if m and m.group(1) in follow_words: drifting.append((h[:8], m.group(1)))
 if drifting: print('  maybe_followup: ', drifting)
