# W12/v58: lengthen and sweep Mochi's ear geometry in the baked GLB (in-place vertex edits).
# Selection: fur surfaces only (Bunny_Main/Bunny_Secondary/Belly_Fur), dominant ear joint,
# max weight > 0.5, AND skinned rest position within CHAIN_DIST of the ear chain polyline.
# The chain-distance guard keeps face/eye-region verts (skinned to ear bones in this rig)
# from moving; v57 missed it and dragged the fur shell across the eyes (cyan speckle).
import struct, json
import numpy as np
P='assets/visuals/mochi/mochi.glb'
CHAIN_DIST=0.18
FADE_START=0.10  # smoothstep falloff: full move inside, zero at CHAIN_DIST (v59: no spiky cutoff at ear roots)
d=bytearray(open(P,'rb').read())
jlen=struct.unpack('<I',bytes(d[12:16]))[0]
g=json.loads(bytes(d[20:20+jlen]))
bin_start=20+jlen+8
name2idx={n.get('name'):i for i,n in enumerate(g['nodes'])}
parent={}
for i,n in enumerate(g['nodes']):
    for c in n.get('children',[]): parent[c]=i
def node_world(i):
    n=g['nodes'][i]
    t=n.get('translation',[0,0,0]); r=n.get('rotation',[0,0,0,1]); s=n.get('scale',[1,1,1])
    x,y,z,w=r
    R=np.array([[1-2*(y*y+z*z),2*(x*y-z*w),2*(x*z+y*w)],[2*(x*y+z*w),1-2*(x*x+z*z),2*(y*z-x*w)],[2*(x*z-y*w),2*(y*z+x*w),1-2*(x*x+y*y)]])
    m=np.eye(4); m[:3,:3]=R*np.array(s); m[:3,3]=t
    return m if i not in parent else node_world(parent[i])@m
skin=g['skins'][0]
joints=skin['joints']
joint_names=[g['nodes'][j].get('name') for j in joints]
ia=g['accessors'][skin['inverseBindMatrices']]
bv=g['bufferViews'][ia['bufferView']]
ioff=bin_start+bv.get('byteOffset',0)+ia.get('byteOffset',0)
ibms=np.frombuffer(bytes(d[ioff:ioff+ia['count']*64]),dtype='<f4').reshape(ia['count'],4,4).transpose(0,2,1)
W=np.stack([node_world(j) for j in joints])
M=W@ibms
def jpos(name):
    if name in joint_names: return W[joint_names.index(name)][:3,3]
    return node_world(name2idx[name])[:3,3]
Minv=np.linalg.inv(node_world(name2idx['Bunny'])[:3,:3])
slots={b:joint_names.index(b) for b in ['Ear1.L','Ear2.L','Ear3.L','Ear1.R','Ear2.R','Ear3.R']}
slotset=set(slots.values())
back=np.array([0,0,-1.0])
chains={s:np.array([jpos('Ear1.'+s),jpos('Ear2.'+s),jpos('Ear3.'+s),jpos('Ear3.'+s+'_end')]) for s in ['L','R']}
def dist_chain(wpos,chain):
    best=1e9
    for i in range(len(chain)-1):
        a,b=chain[i],chain[i+1]; ab=b-a; t=np.clip(((wpos-a)@ab)/(ab@ab),0,1)
        p=a+t*ab; best=min(best,float(np.linalg.norm(wpos-p)))
    return best
FUR={0,1,6,15,16}
total=0; maxmove=0.0; per=[]
for pi,prim in enumerate(g['meshes'][0]['primitives']):
    if pi not in FUR: continue
    attrs=prim['attributes']
    if 'JOINTS_0' not in attrs: continue
    def acc(ai):
        a=g['accessors'][ai]; bv=g['bufferViews'][a['bufferView']]
        return a, bin_start+bv.get('byteOffset',0)+a.get('byteOffset',0)
    pa,poff=acc(attrs['POSITION']); ja,joff=acc(attrs['JOINTS_0']); wa,woff=acc(attrs['WEIGHTS_0'])
    n=pa['count']
    dt='<u2' if ja['componentType']==5123 else np.uint8
    b=2 if dt=='<u2' else 1
    jts=np.frombuffer(bytes(d[joff:joff+n*4*b]),dtype=dt).reshape(n,4)
    wts=np.frombuffer(bytes(d[woff:woff+n*16]),dtype='<f4').reshape(n,4).copy()
    pos=np.frombuffer(bytes(d[poff:poff+n*12]),dtype='<f4').reshape(n,3).copy()
    ph=np.concatenate([pos,np.ones((n,1))],axis=1)
    wpos=np.zeros((n,3))
    for k in range(4):
        wpos+=wts[:,k][:,None]*np.einsum('nij,nj->ni',M[jts[:,k]],ph)[:,:3]
    dom=jts[np.arange(n),np.argmax(wts,axis=1)]
    is_ear=np.isin(dom,list(slotset))&(wts.max(axis=1)>0.5)
    ds=np.array([min(dist_chain(wpos[i],chains['L']),dist_chain(wpos[i],chains['R'])) for i in range(n)])
    sel=is_ear&(ds<CHAIN_DIST)
    if not sel.any():
        per.append((pi,0,0.0)); continue
    t=np.clip((CHAIN_DIST-ds)/(CHAIN_DIST-FADE_START),0.0,1.0)
    fade=(t*t*(3.0-2.0*t)).astype(np.float32)  # smoothstep 1 -> 0
    new=pos.copy()
    for side in ['L','R']:
        f1=jpos('Ear1.'+side); f2=jpos('Ear2.'+side); f3=jpos('Ear3.'+side); f3e=jpos('Ear3.'+side+'_end')
        sd12=f2-f1; sd23=f3-f2; sd3t=f3e-f3; seg=np.linalg.norm(sd23)
        def bw(slot):
            m=(jts==slot); return (wts*m).sum(axis=1)
        w1,w2,w3=bw(slots['Ear1.'+side]),bw(slots['Ear2.'+side]),bw(slots['Ear3.'+side])
        shift=(w1*0.30)[:,None]*sd12+(w2*0.55)[:,None]*sd23+(w3*0.85)[:,None]*sd3t
        curl=(w2*0.20+w3*0.42)[:,None]*back*seg
        delta=(shift+curl)@Minv.T
        new[sel]+=(delta[sel]*fade[sel,None])
    dm=float(np.abs(new-pos).max())
    d[poff:poff+n*12]=new.astype('<f4').tobytes()
    cnt=int(sel.sum()); total+=cnt; maxmove=max(maxmove,dm)
    per.append((pi,cnt,round(dm,6)))
print('per-prim:',per,'total',total,'max move mesh-units',round(maxmove,6))
open(P,'wb').write(bytes(d))
print('WROTE',P)
