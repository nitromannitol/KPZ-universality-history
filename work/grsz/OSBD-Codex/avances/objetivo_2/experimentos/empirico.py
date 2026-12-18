"""Contrastes a desfases pequeños en un anillo con un número fijo de actualizaciones.
Las corrientes aquí usan 8192 marcas por bloque en total. No hay inferencia asintótica.
Desde el directorio del experimento, compilar empirico.cpp a empirico y correr python3 empirico.py.
"""
import numpy as np
import subprocess

def grid(initial, delay, runs, seed):
    with subprocess.Popen(["./empirico", str(initial), str(delay), str(runs), str(seed)],stdout=subprocess.PIPE) as proc:
        prev=np.zeros((16,8192))
        cg=np.zeros((4,32))
        mid=0.
        for k in range(runs//128):
            z=np.frombuffer(proc.stdout.read(128*2*8192*4),dtype=np.int32).reshape((128,2,8192)).astype(float)
            f=np.maximum(0,z[:,0])+1
            mid+=np.sum(f*f)
            x=z[:,0]-initial
            zf=np.fft.rfft(f,axis=1)
            zx=np.fft.rfft(x,axis=1)
            cg[:3]+=np.fft.irfft(np.array([zx.conj()*zx,zf.conj()*zx,zf.conj()*zf]).sum(1),axis=1)[:,:32]
            flux=z[:,1]; e=flux.mean(1,keepdims=True); flux-=e
            window=np.concatenate((prev,flux))
            prev=window[-16:].copy()
            for d in range(17):
                cg[3,d]+=np.einsum('ij,ij',flux,window[16-d:144-d])
            cg[3,17]+=f.sum()
    cg/=runs*8192
    v=cg[3,17]; cg[2]-=v*v
    print("rho=",initial,"v=",v,"M=",mid/runs/8192,flush=True)
    print(np.round(cg[:,:12],5),flush=True)
    print("v+2D:",np.round(mid/runs/8192+2*np.cumsum(cg[1,1:12]),6),flush=True)

if __name__=="__main__":
    for i in [0,-2,2,-5,5]:
        grid(i,20000,128*32,1959)

