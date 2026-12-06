"""Minimal PFH5 read-only access and project-report JSON output for asset audits."""
import json,struct
from pathlib import Path

def index(path):
    path=Path(path)
    with path.open('rb') as f:
        assert f.read(4)==b'PFH5','Expected PFH5 pack'
        flags,dc,ds,n,iz,stamp=struct.unpack('<6I',f.read(24));deps=f.read(ds);raw=f.read(iz)
    at=0;offset=28+ds+iz;entries={}
    for _ in range(n):
        size=struct.unpack_from('<I',raw,at)[0];at+=4
        if flags & 0x40:at+=4
        compressed=raw[at];at+=1;end=raw.index(0,at)
        name=raw[at:end].decode('utf-8').replace('\\','/');at=end+1
        assert name not in entries;entries[name]=(offset,size,compressed);offset+=size
    assert at==len(raw) and offset==path.stat().st_size,'Invalid pack index or truncated file'
    return (flags,dc,deps,stamp,28+ds+iz),entries

def read(path,entry):
    offset,size,compressed=entry;assert not compressed,'Payload decompression is not implemented'
    with Path(path).open('rb') as f:f.seek(offset);result=f.read(size)
    assert len(result)==size;return result

def save(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
