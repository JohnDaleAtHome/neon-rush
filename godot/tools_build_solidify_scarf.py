# W12/v60: give the scarf real thickness by appending underside primitives:
# same surface offset by -THICKNESS along the normal, flipped normals, shared
# joints/weights/uv/indices accessors. Appends new accessors/bufferViews and
# extends the GLB BIN chunk.
import struct, json
import numpy as np
P='assets/visuals/mochi/mochi.glb'
THICKNESS=0.00025  # mesh units = 0.025 world
d=open(P,'rb').read()
assert d[:4]==b'glTF'
total_len=struct.unpack('<I',d[8:12])[0]
jlen=struct.unpack('<I',d[12:16])[0]
g=json.loads(d[20:20+jlen])
bin_hdr=20+jlen
blen=struct.unpack('<I',d[bin_hdr:bin_hdr+4])[0]
assert d[bin_hdr+4:bin_hdr+8]==b'BIN\x00'
bin_data=bytearray(d[bin_hdr+8:bin_hdr+8+blen])
mesh=g['meshes'][0]
new_prims=[]
for pi in [13,14]:
    prim=mesh['primitives'][pi]
    attrs=prim['attributes']
    def accinfo(ai):
        a=g['accessors'][ai]; bv=g['bufferViews'][a['bufferView']]
        return a, bv.get('byteOffset',0)+a.get('byteOffset',0)
    pa,poff=accinfo(attrs['POSITION']); na,noff=accinfo(attrs['NORMAL'])
    n=pa['count']
    pos=np.frombuffer(bytes(bin_data[poff:poff+n*12]),dtype='<f4').reshape(n,3).copy()
    nrm=np.frombuffer(bytes(bin_data[noff:noff+n*12]),dtype='<f4').reshape(n,3).copy()
    under=(pos-nrm*THICKNESS).astype('<f4').tobytes()
    fnrm=(-nrm).astype('<f4').tobytes()
    def add_accessor(blob,comp,type_,count,minmax=None):
        while len(bin_data)%4: bin_data.append(0)
        off=len(bin_data)
        bin_data.extend(blob)
        g['bufferViews'].append({'buffer':0,'byteOffset':off,'byteLength':len(blob)})
        acc={'bufferView':len(g['bufferViews'])-1,'componentType':comp,'count':count,'type':type_}
        if minmax: acc.update(minmax)
        g['accessors'].append(acc)
        return len(g['accessors'])-1
    pmin=(pos-nrm*THICKNESS).min(axis=0).tolist(); pmax=(pos-nrm*THICKNESS).max(axis=0).tolist()
    pacc=add_accessor(under,5126,'VEC3',n,{'min':pmin,'max':pmax})
    nacc=add_accessor(fnrm,5126,'VEC3',n)
    np_={'attributes':{**attrs,'POSITION':pacc,'NORMAL':nacc},'material':prim['material'],'mode':prim.get('mode',4)}
    if 'indices' in prim: np_['indices']=prim['indices']
    new_prims.append(np_)
mesh['primitives'].extend(new_prims)
# re-serialize
js=json.dumps(g,separators=(',',':')).encode()
while len(js)%4: js+=b' '
while len(bin_data)%4: bin_data.append(0)
out=bytearray()
out+=d[:12]
out+=struct.pack('<I',len(js))+b'JSON'+js
out+=struct.pack('<I',len(bin_data))+b'BIN\x00'+bin_data
struct.pack_into('<I',out,8,len(out))
open(P,'wb').write(bytes(out))
print('WROTE',P,'prims now',len(mesh['primitives']),'bin',len(bin_data))
