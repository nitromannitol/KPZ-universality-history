# Power-law lower bounds on non-random fluctuations in non-integrable planar last-passage percolation

Verdict. Work in progress. This file is created early per rule 7 of `PROMPT.md` and will be updated continuously as proofs, conditional reductions, obstructions, and numerical checks are established. No result is claimed final yet.

## 1. Setting and notation

Let $\Omega:=\mathbb R^{\mathbb Z^2}$ carry the product Borel $\sigma$-algebra $\mathcal F$ and product measure $\mathbb P:=F^{\otimes\mathbb Z^2}$ for a nondegenerate probability distribution $F$ supported on a bounded interval $[a,b]$ with range $M_0:=b-a>0$, mean $m_0:=\mathbb E[\omega_0]$, variance $\sigma_0^2:=\operatorname{Var}(\omega_0)>0$, and $\mathbb P(\omega_0=b)<p_c$, where $p_c:=\vec p_{c,\mathrm{site}}(\mathbb Z^2)$ is the critical probability of oriented site percolation on $\mathbb Z^2$. For $u\le v$ in $\mathbb Z^2$, let $\Pi_{u,v}$ be the set of up-right lattice paths from $u$ to $v$, define $G_{u,v}:=\max_{\pi\in\Pi_{u,v}}\sum_{z\in\pi}\omega_z$ and $G'_{u,v}:=G_{u,v}-\omega_v$, let $g:\mathbb R_{\ge 0}^2\to\mathbb R$ be the concave, positively $1$-homogeneous, symmetric limit shape, and define the non-random fluctuation $D(u):=g(u)-\mathbb E[G'_{0,u}]\ge 0$ for every $u\in\mathbb Z_{\ge 0}^2\setminus\{0\}$.

## 2. Active routes under investigation

1. Direct doubling and middle-antidiagonal crossing comparison: testing both the Alexandrov $\sqrt{\log n}$ mechanism, the power-law threshold $\chi < 1/2$, and whether finite-volume anti-diagonal averaging or multi-waypoint optimization removes the single-direction upper-regularity bottleneck.
2. Line-exit identity and Busemann fluctuations: analyzing the exact gap between the unconditional two-scale Busemann lower bound on $\mathcal E_{\mathrm{curv}}(F)$ from `../power-variance/REPORT.md` and the $C^{1,\alpha}$ upper-contact requirement of `../brownian-limit/REPORT.md`, Theorem 1.
3. Midpoint-avoidance perturbations in directed LPP, near-axis regimes, and special bounded non-integrable laws.
4. Sharp obstructions and conditional reductions strictly weaker than existing hypotheses on disk, if the unconditional fixed-direction all-$n$ power-law target cannot be closed.
