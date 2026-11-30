# W12: lengthen and sweep Mochi's ear geometry in the baked GLB (in-place vertex edits).
import struct, json, sys
import numpy as np
P='assets/visuals/mochi/mochi.glb'
d=bytearray(open(P,'rb').read())
jlen=struct.unpack('<I',bytes(d[12:16]))[0]
gltf=json.loads(bytes(d[20:20+jlen]))
bin_start=20+jlen+8
def node_world(idx, parent=None):
    n=gltf['nodes'][idx]
    t=n.get('translation',[0,0,0]); r=n.get('rotation',[0,0,0,1]); s=n.get('scale',[1,1,1])
    m=np.eye(4)
    x,y,z,w=r
    R=np.array([[1-2*(y*y+z*z),2*(x*y-z*w),2*(x*z+y*w)],[2*(x*y+z*w),1-2*(x*x+z*z),2*(y*z-x*w)],[2*(x*z-y*w),2*(y*z+x*w),1-2*(x*x+y*y)]])
    m[:3,:3]=R*np.array(s); m[:3,3]=t
    return m if parent is None else parent@m
# build parent map and world transforms
name2idx={n.get('name'):i for i,n in enumerate(gltf['nodes'])}
parent={}
for i,n in enumerate(gltf['nodes']):
    for c in n.get('children',[]): parent[c]=i
world={}
def W(i):
    if i not in world:
        world[i]=node_world(i, W(parent[i]) if i in parent else None)
    return world[i]
def jpos(name):
    m=W(name2idx[name]); return m[:3,3]
e1=jpos('Ear1.L'); e2=jpos('Ear2.L'); e3=jpos('Ear3.L'); e3e=jpos('Ear3.L_end')
print('L joints',e1,e2,e3,e3e)
# skin joint indices for ear bones
skin=gltf['skins'][0]
joint_names=[gltf['nodes'][j].get('name') for j in skin['joints']]
ear_bones={b:joint_names.index(b) for b in ['Ear1.L','Ear2.L','Ear3.L','Ear1.R','Ear2.R','Ear3.R']}
print('ear joint slots',ear_bones)
# accessors for the Bunny mesh (mesh 0, primitive 0)
mesh=gltf['meshes'][0]
prim=mesh['primitives'][0]
def acc_info(ai):
    a=gltf['accessors'][ai]; bv=gltf['bufferViews'][a['bufferView']]
    off=bin_start+bv.get('byteOffset',0)+a.get('byteOffset',0)
    return a,bv,off
pa,pbv,poff=acc_info(prim['attributes']['POSITION'])
ja,jbv,joff=acc_info(prim['attributes']['JOINTS_0'])
wa,wbv,woff=acc_info(prim['attributes']['WEIGHTS_0'])
n=pa['count']
pos=np.frombuffer(bytes(d[poff:poff+n*12]),dtype='<f4').reshape(n,3).copy()
jts=np.frombuffer(bytes(d[joff:joff+n*ja['componentType']//5126*4]) if False else bytes(d[joff:joff+n*4]),dtype=np.uint8).reshape(n,4)
wts=np.frombuffer(bytes(d[woff:woff+n*16]),dtype='<f4').reshape(n,4).copy()
print('verts',n,'joints dtype ok',jts.shape)
d12=e2-e1; d23=e3-e2; d3t=e3e-e3
seg=np.linalg.norm(d23)
print('seg23',seg)
back=np.array([0,0,-1.0])
new=pos.copy()
for b,(stage,vec,amt) in {'Ear1':(1,d12,0.30),'Ear2':(2,d23,0.55),'Ear3':(3,d3t,0.85)}.items():
    for side in ['L','R']:
        slot=ear_bones['%s.%s'%(b,side)]
        w=wts[np.arange(n)[:,None],:][np.arange(n)[:,None]==np.arange(n)[:,None]] if False else None
for side in ['L','R']:
    s1,s2,s3=ear_bones['Ear1.'+side],ear_bones['Ear2.'+side],ear_bones['Ear3.'+side]
    w1=np.where(jts==s1,1,0).astype(np.float32)@wts.T.diagonal() if False else np.zeros(n)
# simpler: weight of a bone at vertex = sum over the 4 slots where joint==slot of weights
def bw(slot):
    m=(jts==slot)
    return (wts*m).sum(axis=1)
# v57 fix: per-side direction vectors. v56 reused the LEFT chain directions for
# both sides, which pushed the right ear along +X (sideways flare) instead of
# mirroring it; compute the chain direction from each side's own joints.
for side in ['L','R']:
    f1=jpos('Ear1.'+side); f2=jpos('Ear2.'+side); f3=jpos('Ear3.'+side); f3e=jpos('Ear3.'+side+'_end')
    sd12=f2-f1; sd23=f3-f2; sd3t=f3e-f3
    w1,w2,w3=bw(ear_bones['Ear1.'+side]),bw(ear_bones['Ear2.'+side]),bw(ear_bones['Ear3.'+side])
    shift=(w1*0.30)[:,None]*sd12+(w2*0.55)[:,None]*sd23+(w3*0.85)[:,None]*sd3t
    curl=(w2*0.20+w3*0.42)[:,None]*back*seg
    new+= (shift+curl)
print('ear verts',int(( (bw(ear_bones['Ear1.L'])+bw(ear_bones['Ear2.L'])+bw(ear_bones['Ear3.L'])+bw(ear_bones['Ear1.R'])+bw(ear_bones['Ear2.R'])+bw(ear_bones['Ear3.R']))>0.2).sum()))
print('max move',float(np.abs(new-pos).max()))
d[poff:poff+n*12]=new.astype('<f4').tobytes()
open(P,'wb').write(bytes(d))
print('WROTE',P)
