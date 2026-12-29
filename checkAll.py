"""Require the compiled project graph to be the one named by the sources.
Only run after inspecting the independent kernel replay.
"""
from pathlib import Path as P
import sys,collections
if not __debug__:raise RuntimeError('run with python3 -IBS')
sys.path.insert(0,str(P(__file__).resolve().parent))
import graph
def report(path):
    lines=P(path).read_text().splitlines()
    assert lines[-1]=='PASS'
    kind,root,tot=lines[0].split('\t')
    assert kind=='ROOT'
    g=graph.graph([root])
    modules={};edges=collections.defaultdict(list);axioms=set();visited=None;unsafe=collections.defaultdict(list);partial=collections.defaultdict(list)
    for line in lines[1:-1]:
        entry,*v=line.split('\t')
        if entry=='EDGE':
            a,b=[s.replace('.','/') for s in v]
            edges[a].append(b)
        elif entry=='MODULE':
            name=v[0].replace('.','/')
            assert name not in modules
            n,p,a,u,c=map(int,v[1:])
            assert p<=n and a==0,(name,p,n,a)
            modules[name]=(n,p,a,u,c)
        elif entry=='UNSAFE':
            a,b=v
            unsafe[a.replace('.','/')].append(b)
        elif entry=='PARTIAL':
            a,b=v
            partial[a.replace('.','/')].append(b)
        elif entry=='VISITED':
            assert visited is None
            visited=tuple(map(int,v))
        elif entry=='USES':
            assert len(v)==1 and v[0] not in axioms
            axioms.add(v[0])
        else:raise ValueError(line[:136])
    assert set(g)==set(modules)
    assert set(edges)<=set(g)
    for m,l in g.items():
        assert list(dict.fromkeys(edges[m]))==l,(m,l,edges[m])
        assert len(unsafe[m])==modules[m][3],m
        assert len(partial[m])==modules[m][4],m
    assert set(unsafe)|set(partial)<=set(g)
    assert visited and visited[0]>=1
    assert axioms<={'Classical.choice','Quot.sound','propext'}
    print('root',root,'environment',tot)
    print('project modules',len(g),'direct local edges',sum(len(x) for x in g.values()))
    print('compiled declarations',sum(n for n,p,a,u,c in modules.values()))
    print('theorem records',sum(p for n,p,a,u,c in modules.values()))
    print('axiom declarations',sum(a for n,p,a,u,c in modules.values()))
    print('unsafe records',sum(u for n,p,a,u,c in modules.values()))
    print('partial records',sum(c for n,p,a,u,c in modules.values()))
    for mod,names in sorted(unsafe.items()):
        if names: print('outside theorem dependency closure',mod,', '.join(sorted(names)))
    if sum(map(len,partial.values())):
        print('partial records outside theorem closure, see PARTIAL entries for names')
    print('theorems and transitive dependencies' ,visited[0],'in',visited[1],'modules')
    print('reachable axioms',', '.join(sorted(axioms)))
    print('PASS compiled imports and collective theorem dependencies')
report(sys.argv[1])
