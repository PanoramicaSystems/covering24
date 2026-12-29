"""Require a successful compilation and local replay of each project module.
Run only in the build tree. This check does not rely on the packaged receipts.
"""
import hashlib,json,sys
from pathlib import Path as P
if not __debug__:raise RuntimeError("run with python3 -IBS")
sys.path.insert(0,str(P(__file__).resolve().parent))
import graph
expected=json.loads(P('SOURCES.json').read_text())
names=list(expected['modules'])
assert names==list(graph.graph([expected['root']]))
assert len(names)==len({name.split('/')[-1] for name in names})
out={}
for name in names:
    log=P('logs',name.rsplit('/',1)[-1]+'.log')
    text=log.read_text()
    assert graph.done(name),name
    assert 'replaying '+name.replace('/','.')+'\n' in text,name
    assert not any(msg in text for msg in ['error:', 'sorryAx', 'declaration uses \u0060sorry\u0060',
                           'native_decide', 'leanchecker found a problem', 'Lean.ofReduceBool']),name
    out[name]=hashlib.sha256(log.read_bytes()).hexdigest()
P('new').mkdir(exist_ok=True)
P('new/currentReceipts.json').write_text(json.dumps(out,indent=1)+'\n')
print('PASS',len(out),'individual replays in this build')
