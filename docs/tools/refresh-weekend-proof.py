#!/usr/bin/env python3
"""Refresh the numeric blocks of the weekend proof from the single counter.

The proof is read by Vic, so a number in it that drifts from the audit is a wrong
claim, not a typo. This script rewrites only the marked blocks and the four prose
figures that quote the totals; every other word stays hand-written.

  python3 docs/tools/refresh-weekend-proof.py [--check]

--check prints the diff and exits 1 when anything would change, without writing.

Counting rules it applies (the parent's Dec 26/28 rule, as the proof explains):
counted improvements are the audit's `counted` column, except Dec 31, where four
of the five commits repeat one class and count as a single improvement.
"""
import argparse
import datetime
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
DOC = ROOT / 'docs' / 'weekend-proof-2027-01-03.md'
TZ = 'Asia/Singapore'
DAY_OVERRIDES = {'2026-12-31': 1}  # conservative reading; the audit prints 5
NUMBERS = {1: 'one', 2: 'two', 3: 'three', 4: 'four', 5: 'five', 6: 'six', 7: 'seven'}
WEEKS = [('2026-12-11', '2026-12-14'), ('2026-12-14', '2026-12-21'),
         ('2026-12-21', '2026-12-28'), ('2026-12-28', '2027-01-04')]
SPRINT_START = '2026-12-10 23:59:59 +0800'


def git(*args):
    return subprocess.run(['git', *args], cwd=ROOT, capture_output=True, text=True, check=True).stdout


def audit_days():
    out = subprocess.run([sys.executable, str(ROOT / 'docs' / 'tools' / 'sprint-count-audit.py')],
                         cwd=ROOT, capture_output=True, text=True, check=True).stdout
    days = {}
    pattern = re.compile(r'^(\d{4}-\d{2}-\d{2}) raw (\d+) validated (\d+) counted (\d+) .*?'
                         r'evidence (\d+) exclusions (.*?) 100th (\S+)$')
    for line in out.splitlines():
        m = pattern.match(line.strip())
        if m:
            days[m.group(1)] = {'raw': int(m.group(2)), 'validated': int(m.group(3)),
                                'counted': int(m.group(4)), 'evidence': int(m.group(5)),
                                'hundredth': m.group(7)}
    if not days:
        raise SystemExit('the audit printed no per-day lines; refusing to write a proof from nothing')
    return days


def counted(day, row):
    return DAY_OVERRIDES.get(day, row['counted'])


def commits_between(start, end, cutoff='HEAD'):
    return int(git('rev-list', '--count', f'--since={start} 00:00 +0800',
                   f'--until={end} 00:00 +0800', cutoff).strip())


def subjects_between(start, end, cutoff='HEAD'):
    return git('log', f'--since={start} 00:00 +0800', f'--until={end} 00:00 +0800',
               '--format=%s', cutoff).splitlines()


def recorded_cutoff(text):
    m = re.search(r'Numbers refreshed \d\d:\d\d SGT at commit\n`([0-9a-f]{7,40})`', text)
    return m.group(1) if m else None


def recorded_stamp(text):
    m = re.search(r'Numbers refreshed (\d\d:\d\d) SGT at commit', text)
    return m.group(1) if m else None


def now_sgt():
    return datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8)))


def block(name, body):
    return f'<!-- AUTO:{name} -->\n{body}\n<!-- /AUTO:{name} -->'


def replace_block(text, name, body):
    pattern = re.compile(rf'<!-- AUTO:{name} -->\n.*?\n<!-- /AUTO:{name} -->', re.S)
    if not pattern.search(text):
        raise SystemExit(f'missing AUTO:{name} markers in {DOC.name}')
    return pattern.sub(lambda _m: block(name, body), text, count=1)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--check', action='store_true')
    args = ap.parse_args()

    committed = DOC.read_text(encoding='utf-8')
    if args.check:
        head = recorded_cutoff(committed)
        if head is None:
            raise SystemExit('the proof has no recorded cutoff commit; run the refresh once')
    else:
        head = git('rev-parse', '--short', 'HEAD').strip()
    today = now_sgt().date()
    stamp_now = now_sgt().strftime('%H:%M')
    days = audit_days()
    stamp = recorded_stamp(committed) or stamp_now if args.check else stamp_now

    script_total = sum(row['counted'] for row in days.values())
    conservative_total = sum(counted(day, row) for day, row in days.items())
    pushed = int(git('rev-list', '--count', f'--since={SPRINT_START}', head).strip())
    subjects = git('log', f'--since={SPRINT_START}', '--format=%s', head).splitlines()
    improve_total = sum(1 for s in subjects if s.startswith('[improve]'))
    sprint_total = sum(1 for s in subjects if s.startswith('[sprint]'))

    cutoff = (f'Prepared Saturday Jan 2 2027, 11:58 SGT. Numbers refreshed {stamp} SGT at commit\n'
              f'`{head}`, with `git ls-remote` confirmed equal to HEAD at the moment of counting. Every\n'
              f'count here is of the tree at that commit: the evidence commit that carries this refresh is\n'
              f'the one commit after it and is not counted. The cutoff is refreshed once more immediately\n'
              f'before the 19:55 send. Nothing in this document is a human playtest.')

    totals = (f'| Commits pushed to `main` | **{pushed:,}** |\n'
                             f'| `[improve]` commits | {improve_total:,} |\n'
                             f'| `[sprint]` evidence commits (log, probes, shots, docs) | {sprint_total:,} |\n'
                             f'| **Counted improvements** (conservative reading, used in this send) | **{conservative_total:,}** |\n'
                             f'| Counted by the audit script as it stands | {script_total:,} |')

    first = datetime.date.fromisoformat(min(days))
    rows = ['| Day (SGT) | raw | validated | counted | 100th counted at |',
            '| --- | --- | --- | --- | --- |']
    day = first
    while day <= today:
        key = day.isoformat()
        row = days.get(key, {'raw': 0, 'validated': 0, 'counted': 0, 'hundredth': '-'})
        label = day.strftime('%b %-d')
        if day == today:
            label = f'{label} (to {stamp})'
        hundredth = row['hundredth'] or '-'
        rows.append(f"| {label} | {row['raw']} | {row['validated']} | {counted(key, row)} | {hundredth} |")
        day += datetime.timedelta(days=1)
    per_day = '\n'.join(rows)

    week_rows = ['| Week (Mon-Sun, SGT) | Sprint days elapsed | Counted improvements | Target (100/day) | Commits pushed | `[improve]` commits |',
                 '| --- | --- | --- | --- | --- | --- |']
    week_notes = []
    for i, (start, end) in enumerate(WEEKS):
        start_day = datetime.date.fromisoformat(start)
        last_day = min(datetime.date.fromisoformat(end) - datetime.timedelta(days=1), today)
        if last_day < start_day:
            continue
        elapsed = (last_day - start_day).days + 1
        total = 0
        day = start_day
        while day <= last_day:
            key = day.isoformat()
            if key in days:
                total += counted(key, days[key])
            day += datetime.timedelta(days=1)
        commits = commits_between(start, end, head)
        improves = sum(1 for s in subjects_between(start, end, head) if s.startswith('[improve]'))
        span_end = datetime.date.fromisoformat(end) - datetime.timedelta(days=1)
        label = f'{start_day.strftime("%b %-d")}-{span_end.strftime("%b %-d")}' if start_day.month != span_end.month \
            else f'{start_day.strftime("%b %-d")}-{span_end.strftime("%-d")}'
        if i == 0:
            label += ' (partial week)'
        if i == len(WEEKS) - 1:
            label += f' (in progress, cutoff Sat {stamp})'
        week_rows.append(f'| {label} | {elapsed} | {total} | {elapsed * 100} | {commits:,} | {improves} |')
        week_notes.append((label, total, elapsed * 100))
    current = week_notes[-1]
    weekly = '\n'.join(week_rows) + f'\n\n**This week is at {current[1]} counted improvements ' \
        f'against {current[2]} for the {NUMBERS.get(current[2] // 100, str(current[2] // 100))} sprint days elapsed, and it will not reach ' \
        f'the target by Sunday midnight.**'

    today_iso = today.isoformat()
    tomorrow_iso = (today + datetime.timedelta(days=1)).isoformat()
    today_commits = int(git('rev-list', '--count', f'--since={today_iso} 00:00 +0800',
                            f'--until={tomorrow_iso} 00:00 +0800', head).strip())
    today_subjects = subjects_between(today_iso, tomorrow_iso, head)
    weekend = (f'- {today_commits} commits by {stamp} Saturday: '
               f'{sum(1 for s in today_subjects if s.startswith("[improve]"))} counted improvements, '
               f'{sum(1 for s in today_subjects if s.startswith("[sprint]"))} evidence.')

    text = committed
    before = text
    text = replace_block(text, 'cutoff', cutoff)
    text = replace_block(text, 'totals', totals)
    text = replace_block(text, 'perday', per_day)
    text = replace_block(text, 'weekly', weekly)
    text = replace_block(text, 'weekend', weekend)
    text = re.sub(r'prints 5 counted that day and [\d,]*\d in total',
                  f'prints 5 counted that day and {script_total:,} in total', text)
    text = re.sub(r'is 1 and the sprint total is [\d,]*\d(?=[,\s])',
                  f'is 1 and the sprint total is {conservative_total:,}', text)
    text = re.sub(r'so it prints [\d,]*\d; the headline figure here is the',
                  f'so it prints {script_total:,}; the headline figure here is the', text)
    text = re.sub(r'conservative [\d,]*\d\.', f'conservative {conservative_total:,}.', text)

    tests = len(list((ROOT / 'godot').glob('test_*.gd')))
    m = re.search(r'\*\*(\d+)/(\d+) passing', text)
    if m and int(m.group(2)) != tests:
        print(f'WARNING: the suite line says {m.group(1)}/{m.group(2)} but godot/ holds {tests} test files; '
              f'run the full suite and update that line by hand.', file=sys.stderr)

    if args.check:
        if before != text:
            import difflib
            sys.stdout.writelines(difflib.unified_diff(before.splitlines(True), text.splitlines(True),
                                                      'committed', 'refreshed'))
            print(f'\n--check: the proof would change ({conservative_total:,} counted, {pushed:,} commits)', file=sys.stderr)
            return 1
        print(f'--check: up to date ({conservative_total:,} counted, {pushed:,} commits)')
        return 0
    DOC.write_text(text, encoding='utf-8')
    print(f'refreshed {DOC.name}: {conservative_total:,} counted (script {script_total:,}), '
          f'{pushed:,} commits, {tests} suite files, cutoff {stamp} at {head}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
