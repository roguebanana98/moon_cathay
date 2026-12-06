"""Small PFH5 reader/writer. Reference packs are opened read-only."""
import struct, hashlib, csv, subprocess
from pathlib import Path
CLI=Path('D:/Test/tooling/rpfm/rpfm_cli.exe')
SCHEMA=Path('D:/Test/tooling/rpfm-schema-wh3/schema_wh3.ron')
GAME=Path('H:/SteamLibrary/steamapps/common/Total War WARHAMMER III')
ROOT=Path(__file__).resolve().parents[1]
def index(path):
    path=Path(path)
    with path.open('rb') as f:
        assert f.read(4)==b'PFH5'
        flags,dc,ds,n,isz,stamp=struct.unpack('<6I',f.read(24))
        deps=f.read(ds); raw=f.read(isz); at=0; offset=28+ds+isz; result={}
        for _ in range(n):
            size,comp=struct.unpack_from('<IB',raw,at);at+=5
            end=raw.index(0,at);name=raw[at:end].decode().replace('\\','/');at=end+1
            assert name not in result
            result[name]=(path,offset,size,comp);offset+=size
        assert at==len(raw) and offset==path.stat().st_size
    return {'flags':flags,'deps':[x.decode() for x in deps.split(b'\0') if x],'stamp':stamp},result
def read(e):
    path,offset,size,comp=e;assert not comp
    with path.open('rb') as f:f.seek(offset);return f.read(size)
def write(path,payloads,deps=()):
    names=sorted(payloads);deps=list(deps)
    dr=b''.join(s.encode()+b'\0' for s in deps)
    ix=b''.join(struct.pack('<IB',len(payloads[n]),0)+n.replace('/','\\').encode()+b'\0' for n in names)
    with Path(path).open('wb') as f:
        f.write(b'PFH5'+struct.pack('<6I',3,len(deps),len(dr),len(names),len(ix),0)+dr+ix)
        for n in names:f.write(payloads[n])
def cli(*args):
    r=subprocess.run([str(CLI),'-g','warhammer_3',*map(str,args)],capture_output=True,text=True,encoding='utf-8')
    if r.returncode:raise RuntimeError(r.stdout+r.stderr)
    return r.stdout
def tsv(p):
    with Path(p).open(encoding='utf-8-sig',newline='') as f:r=list(csv.reader(f,delimiter='\t',quoting=csv.QUOTE_NONE))
    return r[:2],[dict(zip(r[0],row)) for row in r[2:]]
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(8*1024*1024),b''):h.update(b)
    return h.hexdigest()
