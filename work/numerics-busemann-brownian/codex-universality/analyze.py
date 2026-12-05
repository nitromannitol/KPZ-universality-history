"""Analyze local experiments, make PNGs and refresh marked tables in REPORT.md."""
import argparse
import itertools
import json
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent
for name in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[name] = "1"
os.environ["MPLCONFIGDIR"] = str(ROOT / ".build/mpl")
os.environ["XDG_CACHE_HOME"] = str(ROOT / ".build/cache")
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from ringlib import load_run, spectrum_from_R, V_from_R
from point_runs import SIZES, LAWS
from ring_runs import SLOPES
from bern_runs import SETTINGS
from tw import F2

PC = .70548522
BANDS = [16, 32, 64, 128, 256, 512, 1024, 2048, 4096]
LAGS = [8, 16, 32, 64, 128, 256]
NAMES = {"ptail5": "Exp bulk, tail 5", "ptail6": "Exp bulk, tail 6",
         "pareto5.5": "Pareto 5.5", "pareto6": "Pareto 6", "weib0.5": "Weibull 1/2",
         "exp": "Exponential", "geom": "Geometric", "unif": "Uniform", "mixture": "Bernoulli + uniform",
         "bern0.8": "Bernoulli 0.80", "bern0.5": "Bernoulli 0.50", "bern0.70548522": "Bernoulli 0.70548522"}
COLORS = dict(zip(SLOPES, ["#a2383a", "#cf7848", "#413780", "#3866a1", "#27857f", "#454545"]))

def ring_values(total, length, mu):
    r = total[:-4] / total[-4]
    r0 = r[0]
    spec = spectrum_from_R(r, length) / r0
    wins = V_from_R(r, length) / r0
    nu = total[-3] / total[-4]
    out = dict(single=r0, r1=r[1]/r0, residual=nu-mu, zero=spec[0])
    # Fourier mode m has wavelength L/m. Half-open wavelength bands do not overlap.
    for b in BANDS:
        modes = np.arange(length//(2*b)+1, length//b+1)
        if len(modes):
            out[f"S{b}"] = spec[modes].mean()
            if b//2 in BANDS:
                out[f"D{b}"] = out[f"S{b}"] - out[f"S{b//2}"]
        if b <= length//2:
            out[f"V{b}"] = wins[b-1] / b
            out[f"Q{b}"] = out[f"V{b}"] / (1.-b/length)
    for lag in LAGS:
        out[f"K{lag}"] = lag*(r[lag:2*lag].mean() - r[2*lag:4*lag].mean())/r0
    for a,b in ((16,64), (32,128), (64,256)):
        out[f"K{a}-{b}"] = out[f"K{a}"] - out[f"K{b}"]
    for b in (256,512,1024,2048):
        out[f"D{b}-128"] = out[f"D{b}"] - out["D128"]
    out["Dlarge"] = (out["S4096"] - out["S512"]) / 3.
    out["variance_gain"] = (1024*out["V1024"]-128*out["V128"])/3.
    out["spectral_decay"] = np.log2(out["S128"]/out["S1024"])/3.
    m = np.arange(1,9)
    out["intercept"] = np.polyfit(m, spec[m], 1)[1]
    out["low"] = spec[2:9].mean()
    out["low_abs"] = out["low"]*r0
    return out

def estimates(units, statistic):
    total = units.sum(axis=0)
    value = statistic(total)
    loo = [statistic(total-x) for x in units]
    n = len(units)
    return {key: [float(v), float(np.std([y[key] for y in loo])*np.sqrt(n-1))]
            for key,v in value.items()}

def ring_group(files, parent=False):
    runs = [load_run(str(p)[:-len("_meta.json")]) for p in files]
    length, mu = runs[0]["L"], runs[0]["meta"]["mu"]
    assert all(x["L"] == length and x["meta"]["mu"] == mu for x in runs)
    values = lambda total: ring_values(total, length, mu)
    blocks = np.array([np.column_stack([x["R"], x["J"]]) for x in runs])
    units = blocks.sum(axis=1)
    metrics = estimates(units, values)
    if parent:
        # Five original blocks per half-trajectory, in two independent trajectories.
        halves = blocks.reshape(2*len(blocks), blocks.shape[1]//2, -1).sum(axis=1)
        alt = estimates(halves, values)
        for key in metrics:
            metrics[key][1] = max(metrics[key][1], alt[key][1])
    # Difference first half to last half within each trajectory, with paired errors.
    pairs = np.column_stack([blocks[:,:blocks.shape[1]//2].sum(axis=1),
                             blocks[:,blocks.shape[1]//2:].sum(axis=1)])
    def half_diff(t):
        early, late = (values(x) for x in np.split(t, 2))
        keys = ("S256", "S512", "S1024", "S2048", "S4096", "Dlarge", "K64",
                "low", "residual", "variance_gain", "spectral_decay")
        return {k: late[k] - early[k] for k in keys}
    drift = estimates(pairs, half_diff)
    starts = {}
    if not parent and len(runs) >= 4:
        for name, rows in itertools.groupby(sorted(zip(runs, units), key=lambda item: item[0]["meta"]["init"]),
                                             key=lambda item: item[0]["meta"]["init"]):
            starts[name] = estimates(np.array([u for _,u in rows]), values)
    def window_values(s):
        results = {}
        for n in (16,119,455):
            i = list(runs[0]["lags"]).index(n)
            c, a2, a3, a4, dd = s[i, :5]
            results[f"skew{n}"] = a3/c/(a2/c)**1.5
            results[f"excess{n}"] = (a4/c)/(a2/c)**2 - 3
            results[f"adj{n}"] = dd/a2
        results["skewdrop"] = results["skew16"]-results["skew455"]
        return results
    windows = estimates(np.array([x["mom"].sum(axis=0) for x in runs]),window_values)
    return dict(L=length, mu=mu, reps=len(runs), metrics=metrics, windows=windows,
                max_mass_error=float(max(np.max(abs(x["snap"].sum(axis=1)-length*mu)) for x in runs)),
                fractional=[int(np.sum(abs(x["snap"][-1]-np.rint(x["snap"][-1]))>1e-7)) for x in runs],
                rejected=sum(x["meta"]["unstable_rows"] for x in runs), starts=starts, drift=drift)

def point_values(raw, n, law):
    t, left, right = raw.T
    sd = t.std()
    res = dict(sd=sd/n**(1./3), skew=np.mean(((t-t.mean())/sd)**3), span=np.mean(right-left)/n,
               wide=np.mean(right > .1*n), ties=np.mean(left!=right))
    if law.startswith("bern"):
        res.update(hit=np.mean(t==2*n-1), deficit=(2*n-1)-np.mean(t))
    if law=="geom":
        g = 2*(.5+np.sqrt(.5))/.5
        c = .5**(1./6)*(1+np.sqrt(.5))**(4./3)/.5
        res.update(cdf0=np.mean(t <= g*n), zmean=(t.mean()-g*n)/(c*n**(1./3)))
    return res

def points():
    records = {}
    for name, jitter in LAWS:
        tag = name if not jitter else "mixture"
        records[tag] = {}
        for n,samples in SIZES:
            path = ROOT / f"data/point/{tag}_n{n}.bin"
            raw = np.fromfile(str(path)).reshape(-1,3)
            assert len(raw)==samples
            stats = point_values(raw,n,tag)
            batches = np.array_split(raw, 32)
            lvals = [point_values(np.concatenate(batches[:i]+batches[i+1:]), n, tag) for i in range(32)]
            records[tag][n]={k:[float(v),float(np.std([b[k] for b in lvals])*np.sqrt(31))]
                             for k,v in stats.items()}
    return records

def form(pair,digits=3):
    if 0 < pair[1] < .5*10**(-digits):
        digits=min(8,max(digits,int(np.ceil(-np.log10(pair[1])))))
    return f"{pair[0]:.{digits}f} ± {pair[1]:.{digits}f}"

def table(head, rows):
    return "\n".join(["| "+" | ".join(head)+" |","|"+"|".join(["---"]*len(head))+"|"] +
                     ["| "+" | ".join(row)+" |" for row in rows])

def save_table(name, header, rows, insert, introduction=""):
    compiled = table(header, rows)
    standalone = introduction + "\n\n" + compiled if introduction else compiled
    (ROOT / "data" / (name+".md")).write_text(standalone+"\n")
    if insert:
        report = ROOT / "REPORT.md"
        content = report.read_text()
        begin, end = f"<!-- {name} -->", f"<!-- /{name} -->"
        a, remainder = content.split(begin)
        _, b = remainder.split(end)
        report.write_text(a+begin+"\n\n"+compiled+"\n\n"+end+b)

def save_diagnostics(heavy, bern):
    rows = []
    def record(law, length, test, key, value, error):
        if error > 0 and abs(value) > 3 * error:
            rows.append([law, str(length), test, key, form((value, error), 5), f"{value/error:.1f}"])

    for groups, is_bern in ((heavy, False), (bern, True)):
        previous = {}
        for full_name, group in sorted(groups.items(), key=lambda item: item[1]["L"]):
            law, _ = full_name.rsplit("_", 1)
            length = group["L"]
            base_keys = (["low", "intercept", "variance_gain", "spectral_decay"] if is_bern
                         else ["D128", "D256", "D512", "D1024-128", "K16-64", "K32-128"])
            keys = base_keys + [f"S{b}" for b in (64, 128, 256, 512, 1024, 2048, 4096)
                                if b <= length // 8]
            if length == 32768:
                keys.append("Dlarge")
            starts = group["starts"]
            if starts:
                rough = starts["integer" if is_bern else "iid"]
                for key in keys:
                    a, sa = starts["flat"][key]
                    b, sb = rough[key]
                    record(law, length, "flat minus rough", key, a-b, np.hypot(sa, sb))
            for key, (value, error) in group["drift"].items():
                if key in keys:
                    record(law, length, "late minus early", key, value, error)
            if law in previous:
                smaller = previous[law]
                for b in (64, 128, 256, 512, 1024, 2048):
                    if b <= smaller["L"] // 8:
                        key = f"S{b}"
                        a, sa = group["metrics"][key]
                        c, sc = smaller["metrics"][key]
                        record(law, f"{length} minus {smaller['L']}", "matched wavelength",
                               key, a-c, np.hypot(sa, sc))
            previous[law] = group
    description = ("Numerical. Rows show comparisons exceeding three estimated standard errors. "
                   "The flat and rough starts here have independent future environments. Late minus early "
                   "is a paired difference within a trajectory. Size comparisons use the same physical "
                   "wavelength and include bands ending at or below one quarter of the smaller ring. "
                   "S is normalized spectral power, D is its octave gain, and K is the direct lag contrast. "
                   "Dlarge is the mean gain from wavelength band 512 through 4096. The Bernoulli variance "
                   "gain is the raw window variance increase per octave from 128 to 1024 in one-site "
                   "variance units. Spectral decay is the positive effective power between the same bands. "
                   "A suffix of tuned denotes an adjusted tilt and one denotes the unit-tilt Bernoulli control.")
    save_table("diagnostics", ["Law", "Ring length", "Comparison", "Statistic",
                              "Difference ± one SE", "Difference / SE"], rows, False, description)

def paired_marginal(partial):
    root = ROOT / "data/paired"
    if partial and len(list(root.glob("*_meta.json"))) < 6:
        return None
    length = 32768
    slope = json.loads((ROOT / "data/refined_slopes.json").read_text())["ptail5"]
    def totals(run):
        return np.column_stack((run["R"], run["J"])).sum(axis=0)
    def metrics(total):
        return ring_values(total, length, slope)
    def contrast(total):
        flat, rough = [metrics(x) for x in np.split(total, 2)]
        return {k: flat[k] - rough[k] for k in ("Dlarge", "S4096", "K256")}

    rows, records, means, pairs = [], [], [], []
    for pair in range(3):
        flat, rough = [load_run(str(root / f"ptail5_L32768_pair{pair}_{init}"))
                       for init in ("flat", "iid")]
        seed = flat["meta"]["row_seed"]
        assert seed == rough["meta"]["row_seed"] == 980000 + pair
        for run in (flat, rough):
            assert run["meta"]["mu"] == slope and run["meta"]["L"] == length
            assert run["meta"]["unstable_rows"] == 0
        a, b = totals(flat), totals(rough)
        f, r = metrics(a)["Dlarge"], metrics(b)["Dlarge"]
        gap = np.max(abs(flat["snap"] - rough["snap"]), axis=1)
        rows.append([str(seed), f"{f:.6f}", f"{r:.6f}", f"{f-r:.6g}",
                     f"{max(gap):.3g}", f"{gap[-1]:.3g}"])
        records.append(dict(seed=seed, flat=f, rough=r, difference=f-r,
                            snapshot_maxima=gap.tolist()))
        means.append((a+b)/2)
        pairs.append(np.concatenate((a, b)))
    original = [totals(load_run(str(ROOT / f"data/rings/ptail5_L32768_r{rep}")))
                for rep in range(4)]
    description = ("Numerical. Each row uses one independent future environment for the fifth-power "
                   "Exp-bulk law at circumference 32768. The gain is the mean increase in normalized "
                   "spectral power per octave from band 512 through 4096. The last two columns compare "
                   "horizontal increments at identical sites and row times.")
    save_table("paired", ["Future row seed", "Flat gain", "Rough gain", "Flat minus rough",
                          "Maximum difference in four snapshots", "Last snapshot difference"], rows, False,
               description)
    return dict(environments=records, paired_difference=estimates(np.array(pairs), contrast),
                three_environments=estimates(np.array(means), metrics),
                seven_environments=estimates(np.array(original + means), metrics))

def style():
    plt.rcParams.update({"font.size": 9, "axes.spines.top": False, "axes.spines.right": False,
                         "axes.grid":True, "axes.axisbelow":True, "grid.color":"#e6e5e2",
                         "grid.linewidth":.65, "legend.frameon":False, "savefig.dpi":180})

def line(ax,x,metrics,keys,**kwargs):
    est, se = np.array([metrics[k] for k in keys]).T
    ax.errorbar(x,est,yerr=2*se,ms=3.5,capsize=2,**kwargs)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--partial", action="store_true", help="Skip incomplete ring groups.")
    parser.add_argument("--report", action="store_true", help="Replace all the marked tables.")
    args=parser.parse_args()
    root = ROOT / "data/rings"
    heavy, bern = {},{}
    grid = [(law,8192,6) for law in SLOPES]+[(law,16384,6) for law in ("ptail5","ptail6","pareto5.5")]
    grid += [("ptail5",32768,4)]
    grid += [(law+"_tuned",8192,4) for law in SLOPES if law!="exp"]
    grid += [("bern"+p+("_one" if idx>=5 else ""),8192,4) for idx,(p,_) in enumerate(SETTINGS)]
    grid += [("bern0.70548522",16384,4),("bern0.7045",16384,4)]
    for law,length,count in grid:
        folder=ROOT/"data/bern_large" if law.startswith("bern") and length==16384 else root
        files=sorted(folder.glob(f"{law}_L{length}_r*_meta.json"))
        if args.partial and len(files)!=count: continue
        assert len(files)==count, f"{law} {length}"
        target = bern if law.startswith("bern") else heavy
        target[f"{law}_{length}"] = ring_group(files)
    for p in ("0.6","0.65","0.68","0.7"):
        parents = ROOT.parent / "data/scan"
        files = sorted(parents.glob(f"L4096_bern{p}_e0.0_r*_meta.json"))
        assert len(files)==2
        bern[f"bern{p}_4096"] = ring_group(files, parent=True)
    pt=points()
    paired = paired_marginal(args.partial)
    save_diagnostics(heavy, bern)
    out = ROOT / "data"
    (out / "estimates.json").write_text(json.dumps(dict(heavy=heavy,bern=bern,point=pt,paired=paired,
                                      tw_cdf0=F2(0.)),indent=1)+"\n")
    rows, covrows, tuning=[],[],[]
    for key, group in heavy.items():
        law,length=key.rsplit("_",1)
        m=group["metrics"]
        if law.endswith("_tuned"):
            original=law[:-len("_tuned")]
            before=heavy[original+"_8192"]
            delta=[m["S256"][0]-before["metrics"]["S256"][0],
                   np.hypot(m["S256"][1],before["metrics"]["S256"][1])]
            tuning.append([NAMES[original],f"{before['mu']:.7f}",f"{group['mu']:.7f}",
                           form(before["metrics"]["residual"],5),form(m["residual"],5),form(delta)])
            continue
        title = "Exp bulk, tail 5, four environments" if int(length) == 32768 else NAMES[law]
        rows.append([title,length]+[form(m[k]) for k in ("S256","D128","D256","D512","Q256")])
        covrows.append([title,length]+[form(m[k],4) for k in ("K16","K32","K64","K128")]+
                       [form(m["D1024-128"])])
    if paired:
        title = "Exp bulk, tail 5, seven environments"
        values = paired["seven_environments"]
        rows.append([title,"32768"]+[form(values[k]) for k in ("S256","D128","D256","D512","Q256")])
        covrows.append([title,"32768"]+[form(values[k],4) for k in ("K16","K32","K64","K128")]+
                       [form(values["D1024-128"])])
    save_table("spectra",["Law","$L$","$S_{256}$","$D_{128}$","$D_{256}$","$D_{512}$","$Q_{256}$"],rows,args.report)
    save_table("lags",["Law","$L$","$K_{16}$","$K_{32}$","$K_{64}$","$K_{128}$","$D_{1024}-D_{128}$"],covrows,args.report)
    save_table("retuning",["Law","Original slope","Adjusted slope","Original residual","Adjusted residual","Change in $S_{256}$"],tuning,False)
    brows=[]
    for key,group in sorted(bern.items(),key=lambda i:(i[1]["L"],float(i[0].split("_")[0][4:]),i[0])):
        m=group["metrics"]
        brows.append([key.split("_")[0][4:],str(group["L"]),f"{group['mu']:.8f}",
                      form(m["r1"],4),form(m["low"],5),form(m["intercept"],5),form(m["S512"],5)])
    save_table("bernoulli",["$p$","$L$","$\\mu$","$R(1)/R(0)$","Modes 2 to 8","Intercept","$S_{512}$"],brows,args.report)
    prows = [[NAMES[tag]]+[form(pt[tag][n]["sd"]) for n,_ in SIZES]+[form(pt[tag][1024]["skew"]),
             form(pt[tag][1024]["span"])] for tag in pt]
    save_table("onepoint",["Law","$s_{128}$","$s_{512}$","$s_{1024}$","Skewness, 1024","Mean tie span / 1024"],prows,args.report)
    style()
    fig,axes = plt.subplots(1,3,figsize=(13,4.2),constrained_layout=True)
    for name in SLOPES:
        candidates = [g for k,g in heavy.items() if k.rsplit("_",1)[0]==name]
        if not candidates: continue
        group = max(candidates,key=lambda g:g["L"])
        m=paired["seven_environments"] if name=="ptail5" and paired else group["metrics"]
        kw=dict(color=COLORS[name],label=NAMES[name],fmt="o-",lw=1)
        bands = [b for b in BANDS if b<=group["L"]//8]
        line(axes[0],bands,m,["S"+str(b) for b in bands],**kw)
        line(axes[1],bands[1:],m,["D"+str(b) for b in bands[1:]],**kw)
        line(axes[2],LAGS,m,["K"+str(b) for b in LAGS],**kw)
    for ax in axes: ax.set_xscale("log",base=2)
    axes[0].axhline(1,color="#555",lw=.6); axes[0].set_ylabel("Spectral power / increment variance")
    axes[1].set_ylabel("Increase in normalized power per octave")
    axes[2].set_ylabel(r"Lag-band contrast $K_a$")
    for ax in axes[1:]: ax.axhline(0,color="#555",lw=.6)
    for ax in axes[:2]: ax.set_xlabel("Lower wavelength in band, sites")
    axes[2].set_xlabel("First lag in band, sites")
    axes[0].legend(fontsize=8)
    fig.savefig(ROOT/"figures/positive.png"); plt.close(fig)
    fig,axes=plt.subplots(1,3,figsize=(12.8,4.1),constrained_layout=True)
    for length,color,marker in ((4096,"#3b6790","s"),(8192,"#ab463c","o"),(16384,"#258274","D")):
        items=sorted((float(k.split("_")[0][4:]),g["metrics"]) for k,g in bern.items()
                     if g["L"]==length and "_one" not in k)
        if not items: continue
        p=np.array([i[0] for i in items]); low=np.array([i[1]["low"] for i in items])
        axes[0].errorbar(p,low[:,0],yerr=2*low[:,1],fmt=marker+"-",color=color,label=f"L = {length}",capsize=2,ms=4)
        below=p<PC
        axes[1].errorbar((PC-p)[below],low[below,0],yerr=2*low[below,1],fmt=marker+"-",
                         color=color,capsize=2,ms=4)
    axes[0].axvline(PC,ls=":",color="#555"); axes[0].set_xlabel("Bernoulli probability")
    axes[0].legend(); axes[1].set_xscale("log"); axes[1].set_yscale("log")
    axes[1].set_xlabel("Distance below the estimated site threshold")
    for ax in axes[:2]: ax.set_ylabel("Normalized power, modes 2 to 8")
    for p,color in (("0.7","#353b78"),("0.7045","#227f84"),("0.70548522","#c06b30"),("0.72","#5b5b5b")):
        candidates = [g for k,g in bern.items() if k.rsplit("_",1)[0]=="bern"+p]
        if not candidates: continue
        group=max(candidates,key=lambda g:g["L"])
        bands=[n for n in BANDS if n<=group["L"]//4]
        vals=np.array([group["metrics"]["V"+str(n)] for n in bands])*np.array(bands)[:,None]
        axes[2].errorbar(bands,vals[:,0],yerr=2*vals[:,1],fmt="o-",color=color,capsize=2,ms=3,label=p)
    axes[2].set_xscale("log",base=2); axes[2].set_xlabel("Window length, sites")
    axes[2].set_ylabel("Window variance / one-site variance"); axes[2].legend(fontsize=8)
    fig.savefig(ROOT/"figures/bernoulli.png"); plt.close(fig)
    fig,axes=plt.subplots(1,2,figsize=(9,4.2),constrained_layout=True)
    for tag,records in pt.items():
        ns, data=zip(*records.items())
        for ax,k in zip(axes,("sd","span")):
            vals=np.array([x[k] for x in data])
            ax.errorbar(ns,vals[:,0],yerr=2*vals[:,1],fmt="o-",lw=1,capsize=2,ms=4,label=NAMES[tag])
    for ax in axes:
        ax.set_xlabel("Side length"); ax.set_xscale("log",base=2); ax.set_xticks([128,512,1024]); ax.set_xticklabels([128,512,1024])
    axes[0].set_yscale("log"); axes[0].set_ylabel(r"Passage time standard deviation / $n^{1/3}$")
    axes[1].legend(fontsize=8, loc="center")
    axes[1].set_ylabel(r"Mean optimal midpoint span in $x-y$, divided by $n$")
    fig.savefig(ROOT/"figures/point.png"); plt.close(fig)

if __name__=="__main__":
    main()
