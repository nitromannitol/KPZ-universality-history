# Adjacent covariance on a periodic antidiagonal

**Numerical only.** The update, weights and normalization are those of [78, Section 6](../../results/78-uniform/tex/shift.tex) on a finite cylinder. The [Suna data](../suna-profile/analysis.md) concern point-to-point profiles. Here we try to see dependence at short distances with a different initialization, over many updates. Both experiments leave the sign and rate of (B4) unresolved.

For ring size $L$ impose $H_{i+L}=H_i+Ld$. The centered array $h_i=H_i-id$ obeys
$$
 h_i(t+1)=W_i(t+1)+\max(h_i(t),h_{i-1}(t)-d)
$$
with uniform weights. Start with zeroes, or with $h$ the partial sums of i.i.d. exponentials centered by their sample mean and rescaled by $\sqrt{1.23}$ from rate one. We estimate the second and third spatial moments at lags $1,2,\ldots,256$ running through powers of two. All translates are used at each sampled time. Fixed tilt makes the spatial mean difference zero exactly. If $V(k)$ is the second moment, $C(k)=V(2k)/2-V(k)$ is the equal-length covariance and
$$
 A(k)=C(k)-C(2k)/4
$$
removes an arbitrary quadratic term in $V$. This may reduce the effect of a fixed total slope. It also leaves $3/4$ of a constant term in $C$, and changes a term proportional to $k^\gamma$ by the factor $1-2^{\gamma-2}$. It is a different statistic from $C$.

## Observations

The mean and its standard error across separate seeds are shown below. Each seed contributes one average over the entire run after the initial period. For the main experiments $L=2048$, this period is $32768$ updates and sampling is every eight updates for $131072$ further updates. There are 64 seeds per slope from the flat start and 160 from the random start at $.875$.

| $d$ | $A(4)$ | $A(8)$ | $A(16)$ | $A(32)$ |
|---|---:|---:|---:|---:|
| $0$ | $-.09256\pm.00006$ | $-.12592\pm.00025$ | $-.15996\pm.00123$ | $-.19829\pm.00554$ |
| $.4$ | $-.08744\pm.00017$ | $-.11239\pm.00073$ | $-.14153\pm.00313$ | $-.18475\pm.01553$ |
| $.8$ | $-.08098\pm.00063$ | $-.09585\pm.00239$ | $-.09934\pm.01228$ | $-.17442\pm.05560$ |
| $.875$ | $-.08002\pm.00043$ | $-.09923\pm.00179$ | $-.10002\pm.00882$ | $-.13216\pm.04087$ |
| $.9$ | $-.07909\pm.00063$ | $-.09502\pm.00315$ | $-.10900\pm.01356$ | $-.05630\pm.05652$ |

See [the complete statistics](results.out), including $C(k)$ and the paired differences $A(2k)-A(k)$. At zero slope the changes from doubling vary little over these lengths. This is consistent with a logarithmic correction. At the three steepest slopes the signal is weaker, especially for larger $k$. In the separate [coarse scan](scan.out) with common seeds, the apparent maximum of $b(d)+d/2-d^2/4$ occurs at $.85$ on the grid of step $.05$. This expression is suggested by maximizing $f(t)+(t-1/2)^2$ jointly in $t$ and the auxiliary variable $d$, using $(t-1/2)^2=\sup_d\{d(1/2-t)-d^2/4\}$. Here we used the mean growth per update as a proxy for $b(d)$. None of these numbers certifies the maximizing direction.

The standard errors omit finite size, initialization, discretization of uniform draws, numerical precision and model misspecification. In particular there is no proved mixing-time bound for the run lengths here. Even the stationary planar antidiagonal is a different observable from the axis in (B4). No estimate in the proofs uses these numbers.

## Reproduction

[The commands](run.sh) give all seeds, run sizes and compiler flags for [the C program](periodic.c). Each line of a raw file lists $L,d$, seed, initial time, measurement time, stride, initial variance parameter, observed growth rate and alternating second and third moments at increasing dyadic lags. Run [the reader](read.py) on any of these files. [The checker](verify.py) uses a separate rational computation of raw heights through time 60 on rings of size 32 for five dyadic slopes, including a negative slope. It uses direct products of adjacent sums and compares with the second differences and the C results. It also checks file sizes and numerical finiteness. Both tests passed. The four-seed pilot used size 4096. The velocity scan used 8 seeds per slope, 4096 initial and 16384 measurement updates per run, with stride 16. The predictions were recorded in the [research log](../../log.md) at 16:08 and 16:11 UTC.
