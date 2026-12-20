import csv, collections

rows = []
with open('/home/caos/recomp-work/ghidra-functions.csv') as f:
    reader = csv.DictReader(f)
    for r in reader:
        if r['addr'].startswith('#'):
            continue
        rows.append(r)

def num(x):
    try: return int(x)
    except: return 0

total = len(rows)
incallers = sum(1 for r in rows if num(r['callers']) > 0)
extern = sum(1 for r in rows if r['external'] == 'true')
thunk = sum(1 for r in rows if r['thunk'] == 'true')
called_both = sum(1 for r in rows if num(r['callers']) > 0 and num(r['callees']) > 0)
size_ge = sum(1 for r in rows if num(r['size']) >= 100)
size_ge500 = sum(1 for r in rows if num(r['size']) >= 500)
named = sum(1 for r in rows if not r['name'].startswith('FUN_'))
print('total', total)
print('with_callers', incallers)
print('external', extern, 'thunk', thunk, 'named', named)
print('with_callers_and_callees', called_both)
print('size>=100', size_ge, 'size>=500', size_ge500)
# biggest
rows_sorted = sorted(rows, key=lambda r: -num(r['size']))[:15]
print('--- biggest 15')
for r in rows_sorted:
    print(r['addr'], r['size'], r['name'][:60], 'callers=' + r['callers'], 'callees=' + r['callees'])
# top called
print('--- most callers 15')
for r in sorted(rows, key=lambda r: -num(r['callers']))[:15]:
    print(r['addr'], r['size'], r['name'][:60], 'callers=' + r['callers'])
