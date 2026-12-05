"""Draw the geometric arguments for the critical law and the pinned midpoint."""
from pathlib import Path
import os
ROOT = Path(__file__).resolve().parent
for key in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","VECLIB_MAXIMUM_THREADS","MKL_NUM_THREADS"):
    os.environ[key]="1"
os.environ["MPLCONFIGDIR"] = str(ROOT/".build/mpl")
os.environ["XDG_CACHE_HOME"] = str(ROOT/".build/cache")
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

def main():
    fig,axes=plt.subplots(1,3,figsize=(10,3.7),constrained_layout=True)
    left=np.array([0,-1,-2,-1,-2,-3,-2,-3,-4,-3,-4,-5,-4])
    right=np.array([0,1,2,1,2,3,2,3,4,3,4,5,6])
    second=np.array([-6,-5,-4,-3,-2,-1,0,1,0,-1,0,1,0,1,0])
    ax=axes[0]
    ax.plot(left,range(13),color="#246578",lw=1.8)
    ax.plot(right,range(13),color="#246578",lw=1.8,label="$r$-open arms")
    ax.plot(second,range(15),color="#a34230",lw=2,label="$q$-open path")
    ax.plot([0,-2,0],[0,4,12],"o",ms=5,color="#2e2e2e")
    ax.annotate("crossing",(-2,4),xytext=(-5.6,5.6),arrowprops={"arrowstyle":"-","color":"#444"},fontsize=8)
    ax.text(.5,12,"$z$",va="center"); ax.set_ylabel("Directed level"); ax.set_xlabel("Transverse position")
    ax.legend(loc="upper left",fontsize=8,frameon=False); ax.set_ylim(-.6,17)
    ax.set_title("Reaching a $q$-open path",fontsize=10)
    for ax,v,end,title in [(axes[1],.65,0.,"Interior direction"),(axes[2],.65,1.3,"Boundary direction")]:
        t=np.linspace(0,2,201)
        low=np.maximum(-v*t,end-v*(2-t))
        high=np.minimum(v*t,end+v*(2-t))
        ax.fill_betweenx(t,low,high,where=low<=high,color="#c6deda")
        ax.plot(-v*t,t,color="#548985",lw=1); ax.plot(v*t,t,color="#548985",lw=1)
        ax.plot(end+v*(2-t),t,color="#548985",lw=1,ls="--"); ax.plot(end-v*(2-t),t,color="#548985",lw=1,ls="--")
        ax.plot([0,end],[0,2],color="#444",lw=1,ls=":")
        if end==0.:
            ax.plot([0,.36,end],[0,1,2],color="#a34230",lw=2)
            ax.scatter(.36,1,color="#a34230",s=18)
        else:
            ax.plot([0,end],[0,2],color="#a34230",lw=2)
        ax.scatter([0,end],[0,2],s=22,color="#2e2e2e",zorder=4)
        ax.set_xlim(-1.37,1.45 if end==0 else 2.66); ax.set_ylim(-.07,2.08)
        ax.set_xlabel("Transverse position / length"); ax.set_title(title,fontsize=10)
        ax.set_ylabel("Directed level / length"); ax.set_yticks([0,1,2])
    for ax in axes:
        ax.spines["top"].set_visible(False); ax.spines["right"].set_visible(False)
    fig.savefig(ROOT/"figures/geometry.png",dpi=160); plt.close(fig)

if __name__=="__main__": main()
