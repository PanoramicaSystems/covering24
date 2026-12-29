"""Compare the loaded environment to the static graph and summarize dependency walks."""
import json,sys
from pathlib import Path as P
if not __debug__:raise RuntimeError("run with python3 -IBS")
sys.path.insert(0,str(P(__file__).resolve().parent))
import graph
def check(source):
    lines=P(source).read_text().splitlines()
    assert lines[-1]=='PASS'
    r,root,size=lines[0].split('\t')
    assert r=='ROOT'
    actual=[];targets={};seen={}
    for line in lines[1:-1]:
        kind,*fields=line.split('\t')
        if kind=='IMPORT':
            assert len(fields)==1
            actual.append(fields[0].replace('.','/'))
        elif kind=='DECL':
            target,n,m,axs=fields
            assert target not in targets
            assert set(axs.split(','))<={'propext','Classical.choice','Quot.sound',''}
            targets[target]=(int(n),int(m),axs)
            seen[target]=set()
        else:
            assert kind=='USES'
            target,mod=fields
            seen[target].add(mod.replace('.','/'))
    assert len(actual)==int(size)==len(set(actual))
    imported=set(actual)
    local=set(graph.graph([root]))
    pkg={l.split()[0].replace('.','/') for l in P('ids').read_text().splitlines()}
    builtin={p.relative_to('deps/lean/lib/lean').as_posix()[:-6]
             for p in P('deps/lean/lib/lean').rglob('*.olean')}
    assert not local&(pkg|builtin)
    assert not (imported-(local|pkg|builtin)),sorted(imported-(local|pkg|builtin))[:7]
    assert local<=imported,sorted(local-imported)[:8]
    assert targets
    print('root',root,'total',size,'project',len(local),'library',len(imported&pkg),'toolchain',len(imported&builtin))
    print('declaration\tconstants\tmodules\tproject_subset\taxioms')
    for name,(count,m,axs) in targets.items():
        assert seen[name]<=imported and len(seen[name])==m
        print(name,count,m,len(seen[name]&local),axs,sep='\t')
    if root=='Complete24':
        assert set(P('targets').read_text().split())==set(targets)
        mapping=dict(line.split() for line in P('controls.map').read_text().splitlines())
        assert list(mapping)==P('negative').read_text().split()
        assert len(mapping)==len(set(mapping.values()))==24
        assert set(mapping.values())<=set(targets)
        diagnostics={'ChangedLinks','ChangedJoins','ChangedSearch','ChangedEnd',
            'ThreeControls','DetectMissing','Mismatch','OrbitCount','PartnerView',
            'StampOrder','EssentialLinks','EssentialPartners','TurnInk1','TurnSummary'}
        assert set(json.load(open('SOURCES.json'))['modules'])==local
        # These direct statements should use the host and the checked final elimination.
        for name in ['Cover24.lower','Cover24.lowerDirect','Cover24.transfer','Cover24.minimum',
                     'Cover24.equality','Cover24.explicitMinimum']:
            assert {'EndCase','FrontTrack','NoSix','NoSeven','LinkInventory',
                    'LeapsInBounds/Statements/CoveringDesign'}<=seen[name],name
            assert not diagnostics&seen[name],name
        assert 'BelicUpper' in seen['Cover24.minimum']
        assert 'BelicUpper' not in seen['Cover24.lowerDirect']
        assert {'PartnerView','StampOrder'}<=seen['Cover24.Frame.Partners.countPartners']
        assert {'TurnInk0','TurnInk1','TurnCheck','TurnMeasure','TurnRecord','TurnQuotient',
                'PartnerCount','StampOrder'}<=seen['Cover24.Frame.Turns.namedCount']
        assert 'TurnLimit' in seen['Cover24.Frame.Turns.namedCeiling']
        assert 'TurnProfile' in seen['Cover24.Frame.markedFamilyBound']
        assert {'PartnerCount','OrbitCount','Victory','Final24'}<=seen['Cover24.formal24']
    print('PASS')
check(sys.argv[1])
