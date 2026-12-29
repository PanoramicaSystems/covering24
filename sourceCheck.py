"""Check the exact dependency order, sources and binary literals used by the project."""
import hashlib,json,os,sys
from pathlib import Path as P
sys.path.insert(0,str(P(__file__).resolve().parent))
import graph
if not __debug__:raise RuntimeError("run with python3 -IBS")
def sha(path):
    h=hashlib.sha256()
    with path.open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def model(include_bits):
    data=graph.graph(['Complete24'])
    entries={}
    for name,deps in data.items():
        src=P('src',name+'.lean')
        info={'source':sha(src),'imports':deps}
        if include_bits:
            b=P('src',name+'.bits')
            if b.exists():info.update(bits=sha(b),size=b.stat().st_size)
            elif b'bits! ' in src.read_bytes() and name!='ByteReader':
                raise ValueError('missing literal data for '+name)
        entries[name]=info
    controls={}
    for m in P('negative').read_text().split():
        assert m not in entries
        src=P('src',m+'.lean')
        assert all(x in entries for x in graph.imports(src))
        controls[m]=sha(src)
    sizes={k:len(graph.graph([k])) for k in ('Victory','OrbitCount','PartnerCount','Local24','Named24','Final24','Review24','Complete24')}
    return {'root':'Complete24','sizes':sizes,'modules':entries,'controls':controls}
def main():
    if sys.argv[1:]==['--write']:
        print(json.dumps(model(True),indent=1))
        return
    if sys.argv[1:] not in [[],['--source']]:raise RuntimeError('usage: python3 -IBS sourceCheck.py [--source]')
    include_bits=len(sys.argv)==1
    given=json.loads(P('SOURCES.json').read_text())
    data=model(include_bits)
    if not include_bits:
        for m,v in given['modules'].items():
            v.pop('size',None);v.pop('bits',None)
    if given!=data:
        changes=sorted(k for k in given['modules'].keys()|data['modules'].keys()
                       if given['modules'].get(k)!=data['modules'].get(k))
        raise RuntimeError(('closure mismatch',changes[:25]))
    assert list(given['modules'])==list(data['modules']),'order mismatch'
    already=set()
    for m,v in data['modules'].items():
        assert set(v['imports'])<=already,m
        already.add(m)
    print('checked',data['sizes'],'negative sources',len(data['controls']))
    if include_bits:
        bits=[v['size'] for v in data['modules'].values() if 'bits' in v]
        print('literal files',len(bits),'nonempty',sum(bool(x) for x in bits),'bytes',sum(bits))
    print('PASS')
if __name__=='__main__':main()
