# W12/v59: scarf cloth volume. (1) Cross-section curl: edges lift along the
# world normal -> half-pipe read. (2) Length droop: the ribbon sags downward
# and back toward the tip so it reads as flowing cloth, not a stiff plank.
# Offsets are computed in world space (via per-vert blended skinning matrices)
# and mapped back into mesh space with the same inverse. Vertex-shader curl
# failed: too few verts across the width for smooth interpolation.
import struct, json
import numpy as np
P='assets/visuals/mochi/mochi.glb'
CURL=0.09    # world-space edge lift
DROOP=0.16   # world-space downward sag at the tip
DRAG=0.06    # world-space backward pull at the tip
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
ia=g['accessors'][skin['inverseBindMatrices']]
bv=g['bufferViews'][ia['bufferView']]
ioff=bin_start+bv.get('byteOffset',0)+ia.get('byteOffset',0)
ibms=np.frombuffer(bytes(d[ioff:ioff+ia['count']*64]),dtype='<f4').reshape(ia['count'],4,4).transpose(0,2,1)
W=np.stack([node_world(j) for j in joints])
M=W@ibms
for pi in [13,14]:
    prim=g['meshes'][0]['primitives'][pi]
    attrs=prim['attributes']
    def acc(ai):
        a=g['accessors'][ai]; bv=g['bufferViews'][a['bufferView']]
        return a, bin_start+bv.get('byteOffset',0)+a.get('byteOffset',0)
    pa,poff=acc(attrs['POSITION']); na,noff=acc(attrs['NORMAL']); ua,uoff=acc(attrs['TEXCOORD_0'])
    ja,joff=acc(attrs['JOINTS_0']); wa,woff=acc(attrs['WEIGHTS_0'])
    n=pa['count']
    pos=np.frombuffer(bytes(d[poff:poff+n*12]),dtype='<f4').reshape(n,3).copy()
    nrm=np.frombuffer(bytes(d[noff:noff+n*12]),dtype='<f4').reshape(n,3).copy()
    uv=np.frombuffer(bytes(d[uoff:uoff+n*8]),dtype='<f4').reshape(n,2)
    dt='<u2' if ja['componentType']==5123 else np.uint8
    b=2 if dt=='<u2' else 1
    jts=np.frombuffer(bytes(d[joff:joff+n*4*b]),dtype=dt).reshape(n,4)
    wts=np.frombuffer(bytes(d[woff:woff+n*16]),dtype='<f4').reshape(n,4).copy()
    # v59b: derive length/across from world-position PCA, not UVs (the scarf's
    # UV axes do not line up with its geometric axes)
    ph=np.concatenate([pos,np.ones((n,1))],axis=1)
    wp=np.zeros((n,3)); Ms=[]
    for i in range(n):
        Mv=(wts[i,0]*M[jts[i,0]]+wts[i,1]*M[jts[i,1]]+wts[i,2]*M[jts[i,2]]+wts[i,3]*M[jts[i,3]])
        Ms.append(Mv)
        wp[i]=(Mv@ph[i])[:3]
    ctr=wp.mean(axis=0)
    _,_,vt=np.linalg.svd(wp-ctr,full_matrices=False)
    laxis=vt[0]
    neck=W[[i for i,j in enumerate(joints) if g['nodes'][j].get('name')=='Neck'][0]][:3,3]
    # orient the length axis so s grows AWAY from the neck (neck end anchors at 0)
    if abs((ctr+laxis)[0]-neck[0])+abs((ctr+laxis)[1]-neck[1])+abs((ctr+laxis)[2]-neck[2]) < abs((ctr-laxis)[0]-neck[0])+abs((ctr-laxis)[1]-neck[1])+abs((ctr-laxis)[2]-neck[2]):
        pass
    s_all=(wp-ctr)@laxis
    endA=ctr+laxis*(s_all.max()); endB=ctr+laxis*(s_all.min())
    if np.linalg.norm(endA-neck)>np.linalg.norm(endB-neck):
        laxis=-laxis; s_all=(wp-ctr)@laxis
    length=(s_all-s_all.min())/max(s_all.max()-s_all.min(),1e-6)
    aaxis=vt[1]
    a_all=(wp-ctr)@aaxis
    across=(a_all-a_all.min())/max(a_all.max()-a_all.min(),1e-6)*2.0-1.0
    new=pos.copy()
    for i in range(n):
        Mv=Ms[i]
        M3=Mv[:3,:3]
        nworld=M3@nrm[i]
        nl=np.linalg.norm(nworld)
        if nl>1e-6: nworld/=nl
        s=length[i]
        droop=np.array([0.0,-DROOP*s*s,-DRAG*s])
        lift=nworld*((across[i]**2)*CURL*(1.0-0.35*s))
        delta_world=droop+lift
        delta_mesh=np.linalg.solve(M3,delta_world)
        new[i]+=delta_mesh
    d[poff:poff+n*12]=new.astype('<f4').tobytes()
    print('prim',pi,'curled+drooped',n,'verts')
open(P,'wb').write(bytes(d))
print('WROTE',P)
