# Near-axis fluctuations in one-sided ballistic deposition

**Revised working draft** · 31 October 2026

[Índice de las notas](00_Indice_OSBD.md)

---

## Abstract

We study one-sided ballistic deposition near the axis. For $k=t^{a+o(1)}$ with $0<a<9/13$, its height fluctuations converge to the GUE Tracy–Widom distribution, with centering $t+2\sqrt{tk}$ and scale $\sqrt t\,k^{-1/6}$. The associated space-time field converges to the directed landscape in the hypograph topology for $a<9/13$, and uniformly on compact sets for $a<3/5$. These field limits hold for the seed kernel and for fields obtained by restarting any sequence of profiles between seed and flat. In the full range $a<9/13$, optimal deposition paths between deterministic rescaled endpoints converge in the Hausdorff topology to the corresponding landscape geodesics. For semi-discrete Poisson last-passage percolation, we obtain uniform convergence on compact sets for every $0<a<1$. The comparison between OSBD initial conditions also holds throughout this near-axis regime: their heights differ by at most $C(\log t)^5$ with probability tending to one. We compare both models in the same environment by repairing last-passage paths. The loss is controlled through row deletion, Charlier repulsion and survival estimates for ordered particles. Compact convergence uses Charlier log-concavity for the Poisson field and a two-scale chaining argument for OSBD.

## Contents

- [1 Introduction](#sec-1)
  - [1.1 The model](#sec-1-1)
  - [1.2 Main results](#sec-1-2)
  - [1.3 Strategy of the proof](#sec-1-3)
  - [1.4 Organization and conventions](#sec-1-4)
- [2 Models, path representations and the common coupling](#sec-2)
  - [2.1 OSBD on the half-line](#sec-2-1)
  - [2.2 Poisson LPP and admissible paths](#sec-2-2)
  - [2.3 Reflection and initial conditions](#sec-2-3)
  - [2.4 Global kernels and the graphical coupling](#sec-2-4)
- [3 Quantitative results and external inputs](#sec-3)
  - [3.1 Statements](#sec-3-1)
  - [3.2 External inputs](#sec-3-2)
- [4 Inserting a row](#sec-4)
  - [4.1 RSK and the Charlier process](#sec-4-1)
- [5 Gap estimates for the Charlier ensemble](#sec-5)
  - [5.1 Stationary comparison](#sec-5-1)
  - [5.2 Log-concavity and cubic repulsion](#sec-5-2)
  - [5.3 The gap in a deterministic time window](#sec-5-3)
- [6 Stationary domination of profile increments](#sec-6)
- [7 Ordered bridges and the Weyl chamber](#sec-7)
- [8 Disintegration at the selected maximizer](#sec-8)
- [9 Good data and acceptance](#sec-9)
- [10 Localization of the maximizer](#sec-10)
- [11 The dyadic scheme and deletion control](#sec-11)
- [12 Path repair and the flat comparison](#sec-12)
  - [12.1 Regularity and the repair construction](#sec-12-1)
  - [12.2 Inserting several rows into the same environment](#sec-12-2)
  - [12.3 A leader and several followers](#sec-12-3)
  - [12.4 The block estimate](#sec-12-4)
  - [12.5 Proof of Theorem 3.2](#sec-12-5)
- [13 Comparison of initial conditions for all $a<1$](#sec-13)
  - [13.1 Joining the path to the last row](#sec-13-1)
  - [13.2 Terminal boxes](#sec-13-2)
  - [13.3 Localization within a box](#sec-13-3)
  - [13.4 Nested terminal boxes](#sec-13-4)
  - [13.5 The final box and the proof of Theorem 3.3](#sec-13-5)
- [14 Tracy–Widom fluctuations and the directed landscape](#sec-14)
  - [14.1 Proof of Theorem 1.1](#sec-14-1)
  - [14.2 The directed landscape and the hypograph topology](#sec-14-2)
  - [14.3 Proof of Theorem 14.3](#sec-14-3)
  - [14.4 Convergence of optimal paths](#sec-14-4)
  - [14.5 Compact convergence of the Poisson reference field](#sec-14-5)
  - [14.6 Compact convergence of the deposition fields](#sec-14-6)
- [15 Further questions](#sec-15)
- [References](#references)

<a id="sec-1"></a>

## 1 Introduction

<a id="sec-1-1"></a>

### 1.1 The model

One-sided ballistic deposition (OSBD) was introduced in [[7](#ref-7)] as a directed version of the classical ballistic deposition model. Its columns are indexed by $r\in\mathbb{N}=\{1,2,\ldots\}$. Blocks fall on each column at the times of a rate-one Poisson process, independently across columns. A block falling on column $r\ge2$ sticks either to the top of that column or to the upper right corner of column $r-1$, whichever it reaches first. On the first column, blocks simply pile up. Thus, when a block arrives at time $s$, the height of the affected column is updated according to

$$
h(s,1)=h(s-,1)+1,\qquad
h(s,r)=1+\max\{h(s-,r-1),h(s-,r)\}\quad(r\ge2).
$$

The remaining heights do not change.

We consider initial conditions $G:\mathbb{N}\to[-\infty,\infty)$ between the seed profile $S$, given by $S(1)=0$ and $S(r)=-\infty$ for $r\ge2$, and the flat profile $F\equiv0$. Write

$$
\mathcal{I}=\{G:S\le G\le F\},
$$

and let $h_G(t,k)$ denote the height of column $k$ at time $t$ started from $G$.

The graphical construction gives a useful path representation: $h_G(t,k)$ is the maximum weight of directed paths that collect Poisson marks while moving through the columns. This makes it natural to compare OSBD with semi-discrete Poisson last-passage percolation (LPP). Its value $L(t,k)$ is the largest number of marks in the first $k$ columns and in the time interval $[0,t]$ that can be ordered with increasing times and nondecreasing column indices. An OSBD path may change columns only at an arrival mark; an LPP path has no such restriction. Constructing both models from the same Poisson processes therefore gives, simultaneously for all $G\in\mathcal{I}$,

$$
h_S(t,k)\le h_G(t,k)\le h_F(t,k)\le L(t,k).
\tag{1.1}
$$

In the near-axis regime $1\ll k\ll t$, the fluctuations of $L(t,k)$ around $t+2\sqrt{tk}$ have scale $\sqrt t\,k^{-1/6}$ and converge to the GUE Tracy–Widom law. The same limit was obtained for OSBD in [[7](#ref-7)] when $k\to\infty$ and $k=o(t^{3/7}(\log t)^{-6/7})$. That work also treats fixed $k$, in which case the limiting law is that of the largest eigenvalue of a $k\times k$ GUE matrix. The comparison errors in (1.1) determine how far the Tracy–Widom limit can be transferred from LPP to OSBD. Here we obtain sharper bounds on these errors.

<a id="sec-1-2"></a>

### 1.2 Main results

For $t\ge2$ and $2\le k\le t$, set

$$
\ell=\frac tk,\qquad \Lambda=\log(2kt),\qquad
\sigma_{t,k}=\sqrt t\,k^{-1/6}.
\tag{1.2}
$$

The parameter $\ell$ is the characteristic time per column. Throughout, the heights $h_G$, $G\in\mathcal{I}$, and $L$ are constructed using the graphical coupling of Section 2, so that (1.1) holds almost surely.

<a id="theorem-1-1"></a>

#### Theorem 1.1 (Tracy–Widom GUE fluctuations)

Let $k=k(t)=t^{a+o(1)}$, where $0<a<9/13$. Under the graphical coupling,

$$
\frac{\sup_{G\in\mathcal{I}}\{L(t,k)-h_G(t,k)\}}
{\sqrt t\,k^{-1/6}}\xrightarrow{\mathbb{P}}0
\qquad(t\to\infty).
$$

Consequently, for every sequence of initial conditions $G=G_t\in\mathcal{I}$,

$$
\frac{h_G(t,k)-t-2\sqrt{tk}}{\sqrt t\,k^{-1/6}}
\Longrightarrow \mathrm{TW}_{\mathrm{GUE}}.
$$

<a id="theorem-1-2"></a>

#### Theorem 1.2 (Comparison of initial conditions)

There is a universal constant $C$ such that, if $k=t^{a+o(1)}$ with $0<a<1$, then

$$
\lim_{t\to\infty}\mathbb{P}\left(
\sup_{G\in\mathcal{I}}\{h_F(t,k)-h_G(t,k)\}>C\Lambda^5
\right)=0.
$$

Theorem 3.3 gives a quantitative version of Theorem 1.2. It extends the comparison in Proposition 2.3 of [[7](#ref-7)] to every $a<1$. Since $\Lambda^5=o(\sigma_{t,k})$ in this regime, all the profiles in $\mathcal{I}$ have the same fluctuations on the scale $\sigma_{t,k}$ whenever a limit on that scale exists. The restriction $a<9/13$ in Theorem 1.1 comes from the comparison of $h_F$ with $L$, given in Theorem 3.2.

Our next results concern the field of heights between pairs of space-time points and its optimal paths. For $z=(u,i)$ and $z'=(v,j)$ with $u<v$ and $i\le j$, let $B_Q(z,z')$ be the height at $z'$ produced by a seed at $z$. Section 2.4 constructs this kernel and the dominating Poisson kernel $P_Q$ on one environment. Section 14.2 defines their centered, rescaled fields $B_n$ and $P_n$, and the field $B_n^G$ obtained by restarting the translated profile $G$ at each initial point. Write $U=\{(x,s;y,t)\in\mathbb{R}^4:s<t\}$. Compact convergence below means uniform convergence on every compact subset of $U$.

<a id="theorem-1-3"></a>

#### Theorem 1.3 (Convergence to the directed landscape)

Let $T_n\to\infty$ and $K_n=T_n^{a+o(1)}$, and use the scaling (14.5)–(14.6).

**1.** If $0<a<9/13$, then, for every deterministic sequence $G_n\in\mathcal{I}$, the closed hypographs of $B_n^{G_n}$ converge in distribution to the hypograph of the directed landscape $\mathcal{L}$, jointly with evaluations at any finite family of deterministic points of $U$.

**2.** If $0<a<3/5$, then, under the graphical coupling, for every compact $C\subset U$,

$$
\sup_{G\in\mathcal{I}}\sup_{z\in C}\{P_n(z)-B_n^G(z)\}
\xrightarrow{\mathbb{P}}0.
$$

There is a coupling with $\mathcal{L}$, preserving the graphical joint law at each $n$, in which

$$
\sup_{G\in\mathcal{I}}\sup_{z\in C}|B_n^G(z)-\mathcal{L}(z)|
\xrightarrow{\mathbb{P}}0
\qquad\text{for every compact }C\subset U.
$$

The first part follows from Theorem 14.3 and Corollary 14.4; the second is proved in Theorem 14.16. Its uniformity in $G$ includes the seed and flat profiles and follows from $B_n\le B_n^G\le P_n$. These are restarted fields, rather than evolutions from arbitrary macroscopic initial profiles for the KPZ fixed point.

<a id="theorem-1-4"></a>

#### Theorem 1.4 (Compact convergence of Poisson LPP)

Let $T_n\to\infty$ and $K_n=T_n^{a+o(1)}$ with $0<a<1$. With the scaling (14.5)–(14.8), there is a coupling of the Poisson fields $P_n,\widetilde P_n$ and a directed landscape $\mathcal{L}$, preserving the joint law of $(P_n,\widetilde P_n)$ at each $n$, such that, almost surely, for every compact $C\subset U$,

$$
\sup_{z\in C}|P_n(z)-\mathcal{L}(z)|
+\sup_{z\in C}|\widetilde P_n(z)-\mathcal{L}(z)|\longrightarrow0.
$$

Here $\widetilde P_n$ is the interpolated reference field of Section 14.3. Proposition 14.14 proves this result by combining the Poisson hypograph limit of [[5](#ref-5)] with the Charlier log-concavity theorem of [[2](#ref-2)].

<a id="theorem-1-5"></a>

#### Theorem 1.5 (Convergence of optimal OSBD paths)

Let $T_n\to\infty$, $K_n=T_n^{a+o(1)}$ with $0<a<9/13$, and let $G_n\in\mathcal{I}$ be deterministic. For each of finitely many fixed deterministic endpoint pairs in $U$, choose a measurable optimal path for $B_Q^{G_n}$. Their completed, rescaled paths converge jointly in Hausdorff distance to the respective almost surely unique landscape geodesics.

Section 14.4 gives the path embedding. Corollary 14.12 proves joint convergence with the hypographs in Theorem 1.3 and shows that removing the appended initial segment for a nonseed profile does not affect the limit.

The exponents in these results have different origins. The threshold $9/13$ comes from comparing the leading deletion bound $k\ell^{-1+\varepsilon}$ with $\sigma_{t,k}$: the powers $t^{2a-1}$ and $t^{1/2-a/6}$ agree at $a=9/13$. The restriction $a<3/5$ arises from summing the comparison errors over the grids used for compact convergence; see Remark 14.17. Simulations suggest that $\mathbb{E}[L(t,k)-h_F(t,k)]$ is of order $k/\ell$, which motivates the recentering question in Remark 14.2 and Section 15. We do not treat the endpoint $a=9/13$, compact OSBD convergence for $3/5\le a<9/13$, or initial profiles outside $\mathcal{I}$.

<a id="sec-1-3"></a>

### 1.3 Strategy of the proof

The starting point is the bound

$$
0\le L-h_G\le (L-h_F)+(h_F-h_S),\qquad G\in\mathcal{I}.
\tag{1.3}
$$

To obtain Theorem 1.1 from the Tracy–Widom limit for Poisson LPP [[3](#ref-3)], it is enough to show that both errors on the right are $o_{\mathbb{P}}(\sigma_{t,k})$. We treat them separately.

#### Repairing last-passage paths.

We use the reflected representation from Section 2, in which a deposition path leaves each row at a mark of that row. Starting with an LPP geodesic $v$, we construct such a path $u$ row by row. In row $r$, it leaves at the last mark before the cut point $v_r$, provided that mark occurs after its arrival. Otherwise it waits for the first mark after $v_r$; we call this a bad row. On a suitable regularity event, the loss is at most

$$
L-W(u)\le 3C_{\mathrm{sc}}w\sum_j e_j^2,
$$

where $w=C_0\Lambda$ bounds the gaps between marks and $e_j$ are the lengths of the runs of bad rows. The first row of each run is crossed by the original geodesic without collecting a mark. Deleting that row therefore leaves $L$ unchanged. If every run has length less than a fixed integer $c_\star$, we obtain

$$
L-h_F\le 3C_{\mathrm{sc}}c_\star^2wN_0,
\qquad
N_0=\#\{r<k:L-L^{(-\{r\})}=0\}.
$$

To rule out long runs, observe that a run of length $c_\star$ produces a block of $c_\star$ rows whose deletion costs only $O(w)$. Insert these rows separately into the same outer environment. Each inserted row must remain below the outer profile near its maximum. A stationary comparison based on Burke's theorem bounds the relevant increments of that profile by a Poisson process of rate $1+\delta$, with $\delta\asymp\sqrt{w/\ell}$. The resulting event requires $c_\star$ independent rate-one Poisson processes to stay below a common leader for a time of order $\ell/w$. Its probability is bounded by a constant times $(w/\ell)^b$ for every

$$
b<b_{c_\star+1},\qquad b_d=\frac{\log d}{4\log3}.
$$

Since $b_d\to\infty$, we can make the error small enough for each application by choosing $c_\star$ sufficiently large. Section 12 gives the details.

#### Controlling deletions.

Let $\theta_r=L-L^{(-\{r\})}$. The main estimate is a bound on $\mathbb{P}(\theta_r=0)$, summed over $r$. To explain its origin, write $A(s)$ for the LPP value of the rows before $r$ on $[0,s]$, $B(s)$ for that of the rows after $r$ on $(s,t]$, and $N$ for the Poisson process in row $r$. Then

$$
\theta_r=\max_{0\le x\le y\le t}
\{A(x)+N((x,y])+B(y)\}
-\max_{0\le s\le t}\{A(s)+B(s)\}.
$$

Choose the first maximizer $\tau$ of $A+B$. If $\theta_r=0$, the two-row LPP formed by the rising profile and the inserted row must stay below the falling profile on each side of $\tau$; see Lemma 4.3. For independent Poisson profiles, this is a three-particle survival event in a Weyl chamber. After accounting for the ordering of the two outer profiles, the inserted row costs a factor of order $T^{-1/2}$ on each side of a window of length $T$. This suggests a total cost $T^{-1}$, and hence $\ell^{-1}$ when $T$ is of order $\ell$.

The difficulty is that $\tau$ is selected by a global maximization and is not a stopping time. We represent $A$ and $B$ through two independent Charlier processes and use the Mecke formula at the jump selected by $\tau$. The conditional law in Proposition 8.2 is expressed in terms of ordered Poisson bridges subject to avoidance of the second lines. When those lines are sufficiently far below the first lines, the extra conditioning has acceptance probability at least $1/2$ on either side, and the insertion estimate has order $T^{-1+\varepsilon}$.

The remaining task is to bound the probability of data for which this acceptance estimate fails. We use cubic repulsion of the top Charlier gap: at time $s$, for an ensemble with $m$ particles, the probability of a gap at most $d$ is bounded by a constant times $d^3\sqrt m\,s^{-3/2}$, while the rate of entering this range is bounded by a constant times $d^2\sqrt m\,s^{-3/2}$. We also localize $\tau$ in a deterministic interval of length

$$
u_r\asymp\sqrt{\min(q,p)}\,\ell k^{1/4}\Lambda^{1/2},
$$

where $q$ and $p$ are the numbers of rows on its two sides. Combining these estimates over dyadic scales $T_j=2^j\Lambda^2\le\ell^{1-\varepsilon/2}$ yields

$$
\mathbb{E} N_0\lesssim\Lambda^C
\bigl(k\ell^{-1+\varepsilon}
+k^{3/4}\ell^{-1/2+\varepsilon}+\sqrt k\bigr).
$$

The first term sets the threshold $9/13$.

#### Comparing initial conditions.

Let $u$ be an optimal flat path. If, at time $t-(m+1)w$, it is within $m$ rows of the last row, we can redirect it along a staircase of first available marks. The new path reaches row $k$, is therefore admissible for the seed profile, and loses at most $2C_{\mathrm{sc}}(m+1)w$. It remains to show that the lag near time $t$ is $O(\Lambda^4)$.

For this we use optimality of each tail of $u$ in its terminal box $(s,t]\times\{r,\ldots,k\}$. In a box with $n$ rows, path repair gives a flat value within $O(wn)$ of the LPP value. On the other hand, the LPP shape incurs a quadratic cost away from the characteristic direction. These two observations localize the exit from row $k-p$ near $t-p\ell$, with relative error $1/(20\Lambda)$, for

$$
p\asymp\Lambda^3\left(\sqrt n+\frac{n}{\sqrt\ell}\right).
$$

We iterate through nested boxes, halving the number of rows at each step, until only $O(\Lambda^6)$ rows remain. A final localization argument then bounds the lag. The required estimates use KMT coupling, GUE tails, and the repair and block bounds from Section 12. The union bound over terminal boxes and row blocks costs $O(k^2t^2)w^{A_*+b}\ell^{-b}$, which tends to zero for every $a<1$ after choosing $b$ sufficiently large.

#### Passing to the directed landscape.

The Poisson LPP kernel dominates the seed kernel on the common environment. Theorems 3.2 and 3.3 make their rescaled difference vanish in probability at each fixed pair of endpoints, which transfers hypograph convergence from Poisson LPP [[5](#ref-5)]. An optimal OSBD path is then an almost optimal Poisson path, so the full Poisson hypograph limit also yields convergence of paths between deterministic endpoints.

For compact convergence, Charlier log-concavity first supplies uniform one-point tails for Poisson LPP. We use these tails in a chaining argument to obtain compact convergence of the reference field for every $a<1$. To transfer it to OSBD, we separate the deterministic number of boundary rows from the interior deletion count. At coarse scales we use the expectation of the latter; at fine scales we use the linear repair bound. Short staircases connect arbitrary endpoints to the finest grid. The resulting uniform comparison holds for $a<3/5$.

<a id="sec-1-4"></a>

### 1.4 Organization and conventions

Section 2 gives the path representations and common coupling, and Section 3 states the quantitative estimates and the results from the literature that we use. Sections 4–11 develop the deletion bound: insertion, Charlier gap estimates, stationary comparison, bridge estimates, conditioning at the maximizer, localization, and the dyadic argument. Section 12 proves the flat comparison and Section 13 compares initial conditions. The fluctuation and landscape limits follow in Section 14. Section 15 discusses recentering and possible extensions.

All constants are deterministic. The letters $C,c$ denote positive universal constants whose values may change between occurrences. Italic subscripts, as in $C_\varepsilon$, indicate dependence on parameters; roman subscripts, as in $C_{\mathrm{up}}$ or $C_{\mathrm{dev}}$, name fixed constants. Once chosen, named constants such as $C_{\mathrm{sc}},C_0,K_*,D$ and $C_{\mathrm{dev}}$ remain fixed. The integer $c_\star\ge1$ is chosen separately in each application. We write $\operatorname{Poisson}(\lambda)$ for the Poisson distribution with mean $\lambda$, $|I|$ for the length of an interval, and $\#$ for cardinality.

<a id="sec-2"></a>

## 2 Models, path representations and the common coupling

We now fix the endpoint conventions used for OSBD and Poisson LPP. The definitions and reflected representation are those of [[7](#ref-7)]. We include their proofs to make clear that the pathwise identities hold simultaneously for all initial conditions.

<a id="sec-2-1"></a>

### 2.1 OSBD on the half-line

Let $(Q_r)_{r\in\mathbb{N}}$ be independent rate-one Poisson point processes on $\mathbb{R}_+$. For a set $I$, write $Q_r(I)$ for its number of marks in row $r$. We work on the probability-one event that every row is locally finite, there are no marks at time zero, and distinct rows never have simultaneous marks.

Given $G:\mathbb{N}\to[-\infty,\infty)$, set $h_G(0,r)=G(r)$. The function $h_G(\cdot,r)$ is right-continuous and constant between successive marks of row $r$. At a mark $s$ it satisfies

$$
\begin{aligned}
h_G(s,1)&=h_G(s-,1)+1,\\
h_G(s,r)&=1+\max\{h_G(s-,r-1),h_G(s-,r)\},\qquad r\ge2,
\end{aligned}
\tag{2.1}
$$

where $1+(-\infty)=-\infty$. For fixed $(t,k)$, only finitely many marks in $[0,t]\times\{1,\ldots,k\}$ are involved, so these rules define $h_G(t,k)$ by a finite recursion. The initial profiles of interest are

$$
\begin{gathered}
S(1)=0,\qquad S(r)=-\infty\quad(r\ge2),\\
F(r)=0\quad(r\ge1),\qquad \mathcal{I}=\{G:S\le G\le F\}.
\end{gathered}
\tag{2.2}
$$

In particular, $G(1)=0$ for every $G\in\mathcal{I}$. The update in (2.1) is monotone in the previous heights. Induction over the marks gives $h_G\le h_{G'}$ whenever $G\le G'$. Thus, on the same realization, simultaneously for all $t,k$ and $G\in\mathcal{I}$,

$$
h_S(t,k)\le h_G(t,k)\le h_F(t,k).
\tag{2.3}
$$

#### Paths with arrival marks.

A path from row $p$ to row $r\ge p$ by time $s$ is specified by arrival times $a=(a_p,\ldots,a_r)$ satisfying

$$
a_p=0<a_{p+1}<\cdots<a_r\le s,
\qquad a_i\in Q_i\quad(p<i\le r).
$$

It occupies row $i$ during $[a_i,a_{i+1})$, jumps to row $i+1$ at a mark of the arrival row, and remains in row $r$ during $[a_r,s]$. Its weight is

$$
W_Q^s(a)=\sum_{i=p}^{r-1}Q_i([a_i,a_{i+1}))+Q_r([a_r,s]).
$$

In particular, each arrival mark is counted in its arrival row.

<a id="lemma-2-1"></a>

#### Lemma 2.1 (Path representation)

For every initial condition $G$, every $s\ge0$, and every $r\ge1$,

$$
h_G(s,r)=\max_{1\le p\le r}\sup_a\{G(p)+W_Q^s(a)\},
\tag{2.4}
$$

where the supremum is over paths from $p$ to $r$ by time $s$, with $\sup\varnothing=-\infty$. In particular, for $t>0$,

$$
h_G(t-,k)=\max_{1\le p\le k}\sup_a
\left\{G(p)+\sum_{i=p}^{k}Q_i([a_i,a_{i+1}))\right\},
\qquad a_{k+1}:=t,
\tag{2.5}
$$

where $a_p=0<a_{p+1}<\cdots<a_k<t$ and $a_i\in Q_i$ for $p<i\le k$.

*Proof.* Let $V(s,r)$ be the right-hand side of (2.4). At time zero only the path starting in row $r$ is available, and its weight is zero. Hence $V(0,r)=G(r)$. Between marks of row $r$, no new path ending in that row appears and no existing path gains weight, so $V(\cdot,r)$ is constant there and right-continuous.

At a mark $s$ of row $r$, a path either was already in row $r$ before $s$, or enters from row $r-1$ at time $s$. In either case it gains exactly one mark. Conversely, every path ending in row $r$ or $r-1$ just before $s$ extends in the corresponding way. Thus

$$
V(s,1)=V(s-,1)+1,\qquad
V(s,r)=1+\max\{V(s-,r-1),V(s-,r)\},\quad r\ge2.
$$

These are the update rules for $h_G$. Since the recursion involves only finitely many marks for fixed $(s,r)$, it follows that $V=h_G$. Taking the left limit at $t$ replaces the last interval by $[a_k,t)$ and requires $a_k<t$, giving (2.5).

∎

<a id="sec-2-2"></a>

### 2.2 Poisson LPP and admissible paths

Let $Y^{(1)},\ldots,Y^{(k)}$ be independent rate-one Poisson processes on $[0,t]$, which we call rows. For cut points $v=(v_0,\ldots,v_k)$ with $0=v_0\le v_1\le\cdots\le v_k=t$, define

$$
W_Y(v)=\sum_{r=1}^kY^{(r)}((v_{r-1},v_r]),
\qquad
L(t,k;Y)=\sup_{0=v_0\le\cdots\le v_k=t}W_Y(v).
\tag{2.6}
$$

We suppress $Y$ when the environment is understood, writing $W$ and $L(t,k)$, or simply $L$. A chain is a set of marks that can be ordered with strictly increasing times and nondecreasing rows.

<a id="lemma-2-2"></a>

#### Lemma 2.2

The value $L(t,k;Y)$ is the maximal cardinality of a chain in $(0,t]\times\{1,\ldots,k\}$. In particular, the supremum in (2.6) is attained.

*Proof.* The marks collected by any vector of cut points form a chain. Conversely, given a chain, let $v_r$ be the time of its last mark in rows $1,\ldots,r$, retaining $v_{r-1}$ if there is no new mark, and set $v_k=t$. Every mark of the chain in row $r$ lies in $(v_{r-1},v_r]$, so $W_Y(v)$ is at least the size of the chain. There are finitely many marks, and hence finitely many chains, which proves attainment.

∎

A maximizing vector of cut points is called a geodesic. For an interval $I$ and consecutive rows $J$, let $L(I,J)$ be the largest cardinality of a chain in $I\times J$. For $R\subseteq\{1,\ldots,k\}$, let $L^{(-R)}$ denote the LPP value after deleting the rows of $R$ and preserving the order of the others. Set

$$
\theta_r=L-L^{(-\{r\})},\qquad
\Delta_R=L-L^{(-R)},\qquad
N_0=\sum_{r=1}^{k-1}\mathbf{1}_{\{\theta_r=0\}}.
\tag{2.7}
$$

Both deletion losses are nonnegative. Moreover, $\theta_r=0$ if and only if some chain of size $L$ avoids row $r$.

#### Admissible paths.

A vector $u=(u_0,\ldots,u_k)$ with $u_0=0$ and $u_k=t$ is admissible if, for each $1\le r<k$, either $u_{r-1}=u_r=t$, or $u_{r-1}<u_r$ and $u_r\in Y^{(r)}\cup\{t\}$. Its terminal row is

$$
d(u)=\min\{r:u_r=t\}.
$$

The path collects marks in $(u_{r-1},u_r]$ while in row $r$. Before its terminal row, it leaves each row at one of that row's marks; in the terminal row it stays until $t$. Later segments are empty. For an initial condition $G$, define

$$
h_G^\circ(t,k;Y)=\max_{u\text{ admissible}}
\{W_Y(u)+G(k-d(u)+1)\}.
\tag{2.8}
$$

For $S$, only paths with $d(u)=k$ contribute, and $h_S^\circ=-\infty$ if none exists. For $F$, the value is the maximum of $W_Y(u)$ over all admissible paths. Since these are particular vectors of cut points, we have the deterministic inequalities

$$
h_S^\circ(t,k;Y)\le h_G^\circ(t,k;Y)
\le h_F^\circ(t,k;Y)\le L(t,k;Y),\qquad G\in\mathcal{I}.
\tag{2.9}
$$

<a id="sec-2-3"></a>

### 2.3 Reflection and initial conditions

Fix $t>0$ and $k\ge1$. Reflect time and reverse the order of the first $k$ rows by setting

$$
Y^{(r);t,k}(s)=Q_{k-r+1}([t-s,t)),
\qquad 0\le s\le t,\quad 1\le r\le k.
\tag{2.10}
$$

Thus $Y^{(r);t,k}$ has a mark at $s$ precisely when $Q_{k-r+1}$ has a mark at $t-s$, and

$$
Y^{(r);t,k}((s_1,s_2])
=Q_{k-r+1}([t-s_2,t-s_1)).
$$

For deterministic $t$, the reflected rows are again independent rate-one Poisson processes.

<a id="lemma-2-3"></a>

#### Lemma 2.3 (Reflected identity)

Almost surely, simultaneously for all initial conditions $G$,

$$
h_G(t-,k)=h_G^\circ(t,k;Y^{t,k}).
\tag{2.11}
$$

If $t$ is deterministic, then $h_G(t,k)=h_G(t-,k)$ almost surely as well.

*Proof.* For a path in (2.5) starting in row $p$, put $d=k-p+1$ and define

$$
s_r=t-a_{k-r+1}\quad(0\le r\le d),\qquad
s_r=t\quad(d<r\le k).
$$

Then $s_0=0$, $s_d=t$, and every $s_r$ with $1\le r<d$ is a mark of $Y^{(r);t,k}$. The cut points are strictly increasing up to $d$, so this is an admissible path with terminal row $d$. Furthermore,

$$
Y^{(r);t,k}((s_{r-1},s_r])
=Q_{k-r+1}([a_{k-r+1},a_{k-r+2})),\qquad 1\le r\le d.
$$

The map therefore preserves the collected weight and the initial contribution, since $G(p)=G(k-d+1)$. It is a bijection independent of $G$, which proves (2.11) for all $G$ at once. A deterministic $t$ is almost surely not a mark of any row, giving the last assertion.

∎

This reflection is defined separately for each rectangle. The global coupling below keeps the original noise and uses reflection only to identify the law of a comparison error.

<a id="sec-2-4"></a>

### 2.4 Global kernels and the graphical coupling

Extend the environment to independent rate-one Poisson processes $(Q_r)_{r\in\mathbb{Z}}$ on $\mathbb{R}$. Its restriction to $\mathbb{R}_+\times\mathbb{N}$ has the law used above. For $z=(u,i)$ and $z'=(v,j)$ with $u<v$ and $i\le j$, let $B_Q(z,z')$ be the height immediately before $v$ in column $j$ produced by a seed immediately before $u$ in column $i$, using the marks of $[u,v)$. Lemma 2.1 gives

$$
B_Q(z,z')=\sup_a\sum_{r=i}^{j}Q_r([a_r,a_{r+1})),
\tag{2.12}
$$

where

$$
a_i=u\le a_{i+1}<\cdots<a_j<v,\qquad
a_{j+1}=v,\qquad a_r\in Q_r\quad(i<r\le j).
$$

When $i=j$, the value is $Q_i([u,v))$; if no path exists, it is $-\infty$.

Let $P_Q(z,z')$ be the largest cardinality of a chain in $[u,v)\times\{i,\ldots,j\}$. Every path in (2.12) collects a chain. Hence, on a single realization and simultaneously for all endpoint pairs,

$$
B_Q(z,z')\le P_Q(z,z').
\tag{2.13}
$$

For deterministic time endpoints, put $T=v-u$, $n=j-i+1$, and

$$
Y^{(r)}(s)=Q_{j-r+1}([v-s,v)),\qquad 0\le s\le T.
$$

Reflection of paths and reversal of chains give, almost surely,

$$
B_Q(z,z')=h_S^\circ(T,n;Y),\qquad
P_Q(z,z')=L(T,n;Y).
\tag{2.14}
$$

Since $Y$ consists of $n$ independent Poisson rows, it follows that

$$
P_Q(z,z')-B_Q(z,z')
\stackrel{d}{=}L(T,n)-h_S^\circ(T,n).
\tag{2.15}
$$

Thus the estimates proved using reflected rows apply to the kernels on the original common environment. The identities hold simultaneously over any countable family of deterministic endpoints.

For $z=(0,1)$ and $z'=(t,k)$, the reflected environment in (2.14) is $Y^{t,k}$. We define the graphical coupling by

$$
L(t,k):=P_Q\bigl((0,1),(t,k)\bigr)
=L(t,k;Y^{t,k}).
\tag{2.16}
$$

Combining (2.3), (2.9), and Lemma 2.3, we obtain, for deterministic $t$, almost surely and simultaneously for all $G\in\mathcal{I}$,

$$
\begin{gathered}
h_S(t,k)\le h_G(t,k)\le h_F(t,k)\le L(t,k),\\
L(t,k)-h_G(t,k)
=L(t,k;Y^{t,k})-h_G^\circ(t,k;Y^{t,k}).
\end{gathered}
\tag{2.17}
$$

In Sections 4–13 we therefore work with independent reflected rows $Y^{(1)},\ldots,Y^{(k)}$. Any comparison uniform in $G\in\mathcal{I}$ then transfers to the graphical coupling through (2.17).

<a id="sec-3"></a>

## 3 Quantitative results and external inputs

<a id="sec-3-1"></a>

### 3.1 Statements

For $t\ge2$ and $2\le k\le t$, retain (1.2) and set $w=C_0\Lambda$, where $C_0\ge1$ is the constant chosen in Lemma 12.1. Sections 4–11 use only $C_0\ge1$. For $d\ge2$ and $\varepsilon>0$, define

$$
b_d=\frac{\log d}{4\log3},\qquad
R_\varepsilon(t,k)=k\ell^{-1+\varepsilon}
+k^{3/4}\ell^{-1/2+\varepsilon}+\sqrt k.
$$

When $k=1$, the comparison is exact: $h_G(t,1)=Q_1([0,t])=L(t,1)$ for every $G\in\mathcal{I}$. The next three statements give the quantitative estimates used in the main results. The deletion variables are defined in (2.7).

<a id="theorem-3-1"></a>

#### Theorem 3.1 (Deletion control)

For every $\varepsilon\in(0,1/2)$, there are constants $C_\varepsilon,B_\varepsilon<\infty$ such that, for $t\ge2$ and $2\le k\le t$,

$$
\mathbb{E} N_0=\sum_{r=1}^{k-1}\mathbb{P}(\theta_r=0)
\le C_\varepsilon\Lambda^{B_\varepsilon}R_\varepsilon(t,k).
$$

<a id="theorem-3-2"></a>

#### Theorem 3.2 (Comparison of flat OSBD with Poisson LPP)

Fix an integer $c_\star\ge1$ and $b\in(0,b_{c_\star+1})$. There are constants $C,A_*$, depending on $c_\star,b$, and, for every $\varepsilon\in(0,1/2)$, constants $C_\varepsilon,B_\varepsilon$, also depending on $c_\star$, such that the following holds. If $\ell\ge C\Lambda$, then, under the graphical coupling, $L(t,k)-h_F(t,k)\ge0$ and

$$
\mathbb{P}\bigl(L(t,k)-h_F(t,k)>x\bigr)
\le\epsilon_{t,k}+\frac{C_\varepsilon}{x}
R_\varepsilon(t,k)\Lambda^{B_\varepsilon},\qquad x>0,
$$

where

$$
\epsilon_{t,k}=C(kt)^{-20}+Ckt\,w^{A_*+b}\ell^{-b}.
$$

<a id="theorem-3-3"></a>

#### Theorem 3.3 (Comparison of initial conditions)

There is a universal constant $C$ with the following property. Fix an integer $c_\star\ge1$ and $b\in(0,b_{c_\star+1})$. There are constants $C',C'',A_*$, depending on $c_\star,b$, such that, whenever $\ell\ge C'\Lambda^6$, the graphical coupling satisfies

$$
\mathbb{P}\left(\sup_{G\in\mathcal{I}}
\{h_F(t,k)-h_G(t,k)\}>C\Lambda^5\right)
\le C''(kt)^{-20}+C''k^2t^2w^{A_*+b}\ell^{-b}.
$$

In particular, if $k=t^{a+o(1)}$ with $0<a<1$, choose $c_\star$ so that

$$
b_{c_\star+1}>\frac{2(1+a)}{1-a},
$$

and then choose $b$ strictly between these two quantities. The probability above tends to zero.

The last assertion is Theorem 1.2. Theorems 3.2 and 3.3 sharpen Propositions 2.4 and 2.3 of [[7](#ref-7)], respectively. By (1.3), they also give a comparison with Poisson LPP that is uniform over $G\in\mathcal{I}$. Section 14 derives Theorem 1.1 from these bounds.

<a id="sec-3-2"></a>

### 3.2 External inputs

For reference, we collect the results from the literature in the forms used below.

**(E1) RSK and the Charlier process.** Let $\Delta(x)=\prod_{i<j}(x_i-x_j)$ and let $X=(X_1,\ldots,X_m)$ be the Doob $\Delta$-transform of $m$ independent rate-one Poisson processes, killed upon collision and started from $(m-1,\ldots,1,0)$. Then

$$
\bigl(X_1(s)-(m-1)\bigr)_{s\ge0}
\stackrel d=\bigl(L(s,m)\bigr)_{s\ge0}.
$$

See [[16](#ref-16), Theorems 6.6 and 7.1] and [[17](#ref-17), Theorem 5]. Section 4.1 recalls the construction.

**(E2) Burke's theorem for the dual output.** Let $P_\rho$ be a two-sided Poisson process of rate $\rho>1$, independent of a two-sided rate-one Poisson process $Y$. The process

$$
s\longmapsto\sup_{z\le s}\{P_\rho(z)+Y((z,s])\}
$$

has Poisson increments of rate $\rho$. Its excess above $P_\rho(s)$ is geometric on $\{0,1,\ldots\}$ with mean $1/(\rho-1)$. See [[17](#ref-17), Theorem 3 and equations (10), (13)].

**(E3) Total positivity.** Marginals of MTP$_2$ functions are MTP$_2$ by [[6](#ref-6), Proposition 3.4(ii)]. Closure under products follows directly from the defining inequality.

**(E4) Convergence to the Airy line ensemble.** For any sequences $m\to\infty$ and $s>0$ such that $ms\to\infty$,

$$
\frac{L(s,m)-s-2\sqrt{sm}}{\widehat\sigma(s,m)}
\Longrightarrow\mathrm{TW}_{\mathrm{GUE}},
\qquad
\widehat\sigma(s,m)^3=\sqrt{\frac sm}(\sqrt s+\sqrt m)^2.
\tag{3.1}
$$

This holds jointly with convergence of the first two rows of the RSK shape, under the same normalization, to the first two Airy lines at time zero; see [[3](#ref-3), Corollary 6.5]. Our normalization of $\mathrm{TW}_{\mathrm{GUE}}$ is the limit of

$$
m^{1/6}\bigl(\lambda_{\max}(\mathrm{GUE}_m)-2\sqrt m\bigr).
$$

**(E5) KMT coupling.** There are universal constants $K,\lambda_0,\kappa_0,C$ such that, for every $t\ge2$, a rate-one Poisson process $Y$ can be coupled with a standard Brownian motion $W$ so that

$$
\mathbb{P}\left(\sup_{0\le v\le t}|Y(v)-v-W(v)|>x\right)
\le Kt^{\lambda_0}e^{-\kappa_0x},\qquad x\ge C\log t.
$$

See [[7](#ref-7), Lemma 2.7] and [[11](#ref-11)].

**(E6) Brownian LPP and GUE.** For independent standard Brownian motions $W^{(1)},\ldots,W^{(m)}$,

$$
\max_{0=v_0\le\cdots\le v_m=s}
\sum_{i=1}^m\bigl(W^{(i)}(v_i)-W^{(i)}(v_{i-1})\bigr)
\stackrel d=\sqrt s\,\lambda_{\max}(\mathrm{GUE}_m).
$$

The diagonal entries of the GUE matrix have variance one, and its spectral edge is $2\sqrt m$. See [[16](#ref-16), Theorem 8.1], and also [[1](#ref-1), [8](#ref-8)].

**(E7) GUE tails.** There are universal $C,c>0$ such that, for $m\ge1$ and $0<\epsilon\le1$,

$$
\begin{aligned}
\mathbb{P}\bigl(\lambda_{\max}\ge2\sqrt m(1+\epsilon)\bigr)
&\le Ce^{-cm\epsilon^{3/2}},\\
\mathbb{P}\bigl(\lambda_{\max}\le2\sqrt m(1-\epsilon)\bigr)
&\le Ce^{-cm^2\epsilon^3}.
\end{aligned}
$$

For $\epsilon>1$, the upper tail is at most $Ce^{-cm\epsilon^2}$. Here $\lambda_{\max}=\lambda_{\max}(\mathrm{GUE}_m)$; see [[13](#ref-13), Theorem 1 and equation (1.4)].

**(E8) Hypercontractivity.** Let $(P_h)$ be the Ornstein–Uhlenbeck semigroup with standard Gaussian invariant measure and correlation $e^{-h/2}$. Then $\|P_h\|_{L^2\to L^4}\le1$ for $h\ge\log3$. The same bound holds in every dimension by tensorization. See [[9](#ref-9), [15](#ref-15)].

**(E9) Karlin–McGregor formula.** Let $Z_1,\ldots,Z_n$ be independent copies of the same continuous-time nearest-neighbor Markov process on $\mathbb{Z}$, with no simultaneous jumps, started from $z_1^0>\cdots>z_n^0$. Their probability of avoiding collisions up to time $h$ and ending at $z_1>\cdots>z_n$ is

$$
\det[p_h(z_i^0,z_j)]_{i,j\le n},
$$

where $p_h$ is the one-particle transition kernel. This includes the Poisson processes used here; see [[10](#ref-10)].

**(E10) Dvoretzky–Kiefer–Wolfowitz–Massart inequality.** If $F_n$ is the empirical distribution function of $n$ independent uniform variables on $[0,1]$, then

$$
\mathbb{P}\left(\sup_{x\in[0,1]}|F_n(x)-x|>\epsilon\right)
\le2e^{-2n\epsilon^2}.
$$

See [[14](#ref-14)].

**(E11) Convex distance for Poisson processes.** Let $\eta$ be a Poisson process with finite intensity measure on a locally compact second-countable Hausdorff space. For measurable $A$ and $s\ge0$,

$$
\mathbb{P}(\eta\in A)\mathbb{P}(\eta\notin A_s^\pi)\le e^{-s^2/4},
\qquad A_s^\pi=\{\eta:d_T^\pi(\eta,A)\le s\},
$$

where

$$
d_T^\pi(\eta,A)=
\sup_{\substack{\alpha\ge0\\\int\alpha^2\,d\eta\le1}}
\inf_{\nu\in A}\int\alpha\,d(\eta\setminus\nu).
$$

See [[18](#ref-18), Theorem 1.1].

**(E12) Mecke formula.** If $\eta$ is a Poisson process with intensity measure $\lambda$ and $f\ge0$ is measurable, then

$$
\mathbb{E}\sum_{x\in\eta}f(x,\eta)
=\int\mathbb{E} f(x,\eta\cup\{x\})\,\lambda(dx).
$$

See [[12](#ref-12), Theorem 4.1].

**(E13) Directed landscape.** We use the construction and characterization in [[4](#ref-4), Theorem 1.3, Definition 10.1 and Theorem 10.9]; see Section 14.2.

**(E14) Hypograph convergence of Poisson LPP.** We use [[5](#ref-5), equations (6.1)–(6.3), Lemma 7.3 and Corollary 13.3] for sequences $K_n\to\infty$ and $T_n>0$ with $K_nT_n\to\infty$, including the near-axis regime $K_n/T_n\to0$. The required formulation is stated in Theorem 14.7.

We will use the following two consequences repeatedly.

<a id="lemma-3-4"></a>

#### Lemma 3.4

**(a)** For every $D'>0$, there is $C_{D'}$ such that, for $t\ge2$ and $k\ge1$, one can construct $k$ independent pairs $(Y^{(i)},W^{(i)})$, each consisting of a rate-one Poisson process and a standard Brownian motion, with

$$
\mathbb{P}\left(\max_{i\le k}\sup_{0\le v\le t}
|Y^{(i)}(v)-v-W^{(i)}(v)|>C_{D'}\log(2kt)\right)
\le C_{D'}(kt)^{-D'}.
\tag{3.2}
$$

**(b)** There are universal $C,c>0$ such that, for $m\ge1$ and $z\ge1$,

$$
\mathbb{P}\bigl(|\lambda_{\max}(\mathrm{GUE}_m)-2\sqrt m|>z\bigr)
\le Ce^{-cz}.
$$

*Proof.* For (a), take independent copies of the coupling in (E5) with $x=C_{D'}\log(2kt)$. A union bound gives an error at most

$$
kKt^{\lambda_0}(2kt)^{-\kappa_0C_{D'}},
$$

which is bounded by $C_{D'}(kt)^{-D'}$ when $C_{D'}$ is large enough.

For (b), first suppose $z\le2\sqrt m$ and apply (E7) with $\epsilon=z/(2\sqrt m)$. The upper and lower tails are bounded by $C\exp(-cm^{1/4}z^{3/2})$ and $C\exp(-c\sqrt m\,z^3)$, respectively; both are at most $Ce^{-cz}$ for $z\ge1$. If $z>2\sqrt m$, the upper-tail bound in (E7) gives $Ce^{-cz^2/4}$. For the lower tail with $2\sqrt m<z\le4\sqrt m$, use (E7) at $\epsilon=1$ to obtain $Ce^{-cm^2}\le Ce^{-cz/4}$, after adjusting constants. Finally, if $z>4\sqrt m$, the inequality $\lambda_{\max}\ge H_{11}$, where $H_{11}\sim N(0,1)$ is a diagonal entry, shows that the event implies $H_{11}\le-z/2$. Its probability is at most $e^{-z^2/8}$.

∎

<a id="sec-4"></a>

## 4 Inserting a row

In Sections 4–11 we work with independent Poisson rows $Y^{(1)},\ldots,Y^{(k)}$ on $[0,t]$. Fix $r$, and write $q=r-1$ and $p=k-r$. We separate the environment into the prefix, the suffix and the row to be inserted:

$$
A(s)=L([0,s],\{1,\ldots,q\}),\qquad
B(s)=L((s,t],\{r+1,\ldots,k\}),\qquad N=Y^{(r)}.
$$

A block with no rows has profile zero. These three processes are independent. The profile $A$ is nondecreasing, whereas $B$ is nonincreasing; both are right-continuous and have jumps of size one. Indeed, adding or removing one mark changes the maximal cardinality of a chain by at most one, and almost surely no two marks occur at the same time.

<a id="lemma-4-1"></a>

#### Lemma 4.1 (Insertion identity)

Let $M=\max_{0\le s\le t}\{A(s)+B(s)\}$. Then $M=L^{(-\{r\})}$ and

$$
\theta_r=\max_{0\le x\le y\le t}\{A(x)+N((x,y])+B(y)\}-M.
\tag{4.1}
$$

*Proof.* Consider first a chain that does not use row $r$. Let $x$ be the time of its last mark in rows $1,\ldots,q$, with $x=0$ if there is no such mark. Splitting the chain at $x$ bounds its cardinality by $A(x)+B(x)\le M$. Conversely, for every $s$, a maximizing chain for $A(s)$ followed by one for $B(s)$ is an admissible chain in the system with row $r$ removed. This proves the first assertion.

For a chain that may use row $r$, let $x$ have the same meaning, and let $y$ be the time of its last mark in rows $1,\ldots,r$, with $y=x$ if it collects no marks in row $r$. Its cardinality is at most $A(x)+N((x,y])+B(y)$. Conversely, concatenating maximizing chains in these three regions attains this value. Taking the maximum and subtracting $M$ gives (4.1).

∎

![Decomposition at an inserted row](figuras/M_figura_1.png)

**Figure 1.** The decomposition in (4.1). A chain uses the prefix up to time $x$, row $r$ in $(x,y]$, and the suffix after $y$. Without row $r$, it passes directly from the prefix to the suffix at a single time $s$, and its optimal value is $\max_s\{A(s)+B(s)\}$.

Let

$$
\tau=\inf\{s\in[0,t]:A(s)+B(s)=M\}
$$

be the first maximizer. The infimum is attained because $A+B$ is an integer-valued step function with finitely many jumps.

<a id="lemma-4-2"></a>

#### Lemma 4.2 (The selected jump)

Almost surely, on $\{0<\tau<t\}$,

$$
A(\tau)=A(\tau-)+1,\qquad B(\tau-)=B(\tau),\qquad
M=A(\tau-)+1+B(\tau),
$$

and

$$
A(v)+B(v)\le M-1\quad(0\le v<\tau),\qquad
A(v)+B(v)\le M\quad(\tau\le v\le t).
$$

*Proof.* The jump times of $A$ and $B$ belong to disjoint sets of Poisson marks. By the definition of $\tau$, $A(v)+B(v)\le M-1$ for $v<\tau$. Since $B$ cannot jump upwards, the first visit to $M$ must occur at a jump of $A$. This jump has size one, and $B$ does not jump there. The remaining assertions follow directly.

∎

We now read the profiles away from $\tau$. With $f(0-)=f(0)$, define, for $0\le v\le\tau$,

$$
\begin{aligned}
P_-(v)&=A(\tau-)-A((\tau-v)-),\\
Q_-(v)&=B((\tau-v)-)-B(\tau),\qquad
N_-(v)=N([\tau-v,\tau)),
\end{aligned}\tag{4.2}
$$

and, for $0\le v\le t-\tau$,

$$
\begin{aligned}
P_+(v)&=B(\tau)-B(\tau+v),\\
Q_+(v)&=A(\tau+v)-A(\tau),\qquad
N_+(v)=N((\tau,\tau+v]).
\end{aligned}\tag{4.3}
$$

All six processes are nondecreasing, right-continuous and zero at the origin. On either side, $P_\pm$ records the decreases of the falling profile and $Q_\pm$ the increases of the rising profile. Lemma 4.2 gives

$$
Q_-\le P_-\text{ on }[0,\tau],\qquad
Q_+\le P_+\text{ on }[0,t-\tau].\tag{4.4}
$$

For the left side, this follows by writing $(A+B)((\tau-v)-)\le M-1=A(\tau-)+B(\tau)$; the right side follows from $(A+B)(\tau+v)\le M=A(\tau)+B(\tau)$.

For counting functions $f,n$ with $f(0)=n(0)=0$, let

$$
(T_n f)(v)=\sup_{0\le v'\le v}\{f(v')+n(v)-n(v')\}
\ge\max\{f(v),n(v)\}.\tag{4.5}
$$

This is the two-row last-passage value obtained by using $f$ first and $n$ second.

<a id="lemma-4-3"></a>

#### Lemma 4.3 (Exact insertion condition)

Almost surely, on $\{0<\tau<t\}\cap\{\theta_r=0\}$,

$$
T_{N_-}Q_-\le P_-+1\text{ on }[0,\tau],\qquad
T_{N_+}Q_+\le P_+\text{ on }[0,t-\tau].\tag{4.6}
$$

*Proof.* By (4.1), $\theta_r=0$ implies

$$
A(x)+N((x,y])+B(y)\le M=A(\tau-)+1+B(\tau)
\qquad(0\le x\le y\le t).
$$

The time $\tau$ depends only on $(A,B)$, so almost surely $N$ has no mark at $\tau$.

For the left side, fix $0\le v'\le v\le\tau$. When $v'=v$, (4.4) already gives the required inequality. Otherwise, take $x_n\uparrow\tau-v$ from below, or $x_n=0$ if $v=\tau$. Similarly, take $y_n\uparrow\tau-v'$ from below if $v'>0$, and $y_n=\tau$ if $v'=0$. Then

$$
\begin{aligned}
A(x_n)&\longrightarrow A(\tau-)-P_-(v),\\
B(y_n)&\longrightarrow B(\tau)+Q_-(v'),\\
N((x_n,y_n])&\longrightarrow N_-(v)-N_-(v').
\end{aligned}
$$

The second limit also holds for $v'=0$, since $B$ has no jump at $\tau$. Passing to the limit yields

$$
Q_-(v')+N_-(v)-N_-(v')\le P_-(v)+1.
$$

Taking the supremum over $v'$ proves the first assertion.

For the right side, use $x=\tau+v'$ and $y=\tau+v$. The same inequality becomes

$$
Q_+(v')+N_+(v)-N_+(v')\le P_+(v).
$$

The supremum over $v'$ gives the second assertion.

∎

<a id="remark-4-4"></a>

#### Remark 4.4 (The role of the exact condition)

Setting $v'=0$ gives the weaker inequalities $N_-\le P_-+1$ and $N_+\le P_+$, which use only intervals with an endpoint at $\tau$. The optimization over $v'$ is essential for the exponent in Theorem 3.1. In the Brownian analogue, the event $\{P\ge Q,\ P\ge N\}$ corresponds to a cone of angle $2\pi/3$, whose survival exponent is $3/4$. The exact condition instead leads to three ordered particles, weighted by the harmonic function $z_2-z_3$, and has probability of order $h^{-1}$; see Lemma 7.2. After accounting for the ordering $P\ge Q$, already imposed by the choice of $\tau$, this gives an additional cost of $h^{-1/2}$ on each side, rather than $h^{-1/4}$. This is the reason to retain the two-row last-passage condition in (4.6).

<a id="sec-4-1"></a>

### 4.1 RSK and the Charlier process

We recall the construction used in (E1). Apply RSK to a word of independent letters, uniform on $\{1,\ldots,m\}$, and denote the shape after $n$ letters by $\lambda(n)$. Its first row is the length of the longest weakly increasing subsequence. The shape process is Markov, with transition probabilities

$$
\mathbb{P}(\lambda(n+1)=\lambda+e_i\mid\lambda(n)=\lambda)
=\frac{s_{\lambda+e_i}(1^m)}{m\,s_\lambda(1^m)},
$$

where $s_\lambda(1^m)$ counts semistandard tableaux of shape $\lambda$ with entries in $\{1,\ldots,m\}$. The transition has probability zero if $\lambda+e_i$ is not a partition.

Order the marks of $m$ Poisson rows chronologically and record their row labels. The superposition has rate $m$, and the labels are independent and uniform, independently of the times. Consequently, Lemma 2.2 and the first-row property of RSK give $\lambda_1(s)=L(s,m)$ for all $s\ge0$. Set $x_i=\lambda_i+m-i$. The dimension formula

$$
s_\lambda(1^m)=\frac{\Delta(x)}{\prod_{i<j}(j-i)}
$$

shows that $X=(x_1,\ldots,x_m)$ jumps from $x$ to $x+e_i$ at rate

$$
\alpha_i(x)=\frac{\Delta(x+e_i)}{\Delta(x)},\qquad
\sum_{i=1}^m\alpha_i(x)=m.\tag{4.7}
$$

These are the rates of the Doob transform, by $\Delta$, of $m$ independent rate-one Poisson processes killed upon collision. In particular,

$$
(L(s,m))_{s\ge0}\overset{\mathrm{d}}=(X_1(s)-(m-1))_{s\ge0}.
$$

Using the standard-tableau formula $f^\lambda=|\lambda|!\Delta(x)/\prod_i x_i!$ and the RSK count $\mathbb{P}(\lambda(n)=\lambda)=f^\lambda s_\lambda(1^m)/m^n$, Poissonization gives

$$
\pi_{m,s}(x):=\mathbb{P}(X(s)=x)
=c_{m,s}\Delta(x)^2\prod_{i=1}^m\frac{s^{x_i}}{x_i!},\qquad
x\in W_m:=\{x\in\mathbb{Z}^m:x_1>\cdots>x_m\ge0\}.\tag{4.8}
$$

Here $c_{m,s}$ is a normalizing constant. We call $X$ the Charlier process with $m$ particles.

For a fixed row $r$ with $q,p\ge1$, take independent Charlier processes $X$ and $\widetilde X$ with $q$ and $p$ particles, respectively, both independent of $N$, and put

$$
A(s)=X_1(s)-(q-1),\qquad
\overline X_i(s)=\widetilde X_i((t-s)-),\qquad
B(s)=\overline X_1(s)-(p-1).
$$

We use $\widetilde X_i(0-)=\widetilde X_i(0)$. The processes $\overline X_i$ are nonincreasing and right-continuous. This construction has the same joint law for $(A,B,N)$ as the original rows: for $A$ this is (E1), and for $B$ it follows by reversing time and the order of the suffix rows. Thus it also preserves the law of $\theta_r$, $\tau$ and every other functional of $(A,B,N)$.

We refer to $X_1$ and $\overline X_1$ as the interfaces, and to their remaining lines as the neighbors. This representation is used separately for each deleted row. It does not identify OSBD with a Charlier ensemble, and it does not require a common ensemble for all choices of $r$.

<a id="sec-5"></a>

## 5 Gap estimates for the Charlier ensemble

Throughout this section, $X=(X_1,\ldots,X_m)$ is the Charlier process of Section 4.1. We assume $m\ge2$ whenever we use the top gap, and write

$$
\Gamma(x)=x_1-x_2,\qquad
\alpha_i(x)=\frac{\Delta(x+e_i)}{\Delta(x)},\qquad
\overline\alpha_i(x)=\frac{\Delta(x-e_i)}{\Delta(x)}.
$$

A jump leaving $W_m$ has rate zero. In expressions of the form $x_i\overline\alpha_i(x)$, the term is also taken to be zero when $x-e_i\notin W_m$: a collision makes the Vandermonde factor vanish, while an exit through zero makes $x_i$ vanish.

<a id="sec-5-1"></a>

### 5.1 Stationary comparison

We begin with an elementary estimate. A geometric random variable with mean $\mu>0$ has law $\mathbb{P}(G=n)=(1-\vartheta)\vartheta^n$, $n\ge0$, where $\vartheta=\mu/(1+\mu)$.

<a id="lemma-5-1"></a>

#### Lemma 5.1

If $G_1,\ldots,G_n$ are independent geometric random variables with mean $\mu$, then, for $x\ge0$,

$$
\mathbb{P}\left(\sum_{j=1}^n(G_j-\mu)\ge x\right)
\le\exp\left[-\min\left\{\frac{x^2}{8n(1+\mu)^2},\frac{x}{8(1+\mu)}\right\}\right].
$$

*Proof.* The log moment generating function $K(\lambda)=\log\mathbb{E} e^{\lambda G}$ satisfies

$$
K'(0)=\mu,\qquad K''(\lambda)=\frac{\vartheta e^\lambda}{(1-\vartheta e^\lambda)^2}.
$$

For $0\le\lambda\le\lambda_*=[4(1+\mu)]^{-1}$, the bounds $e^\lambda\le1+2\lambda$ and $2\vartheta\lambda_*\le(1-\vartheta)/2$ give $\vartheta e^\lambda\le(1+\vartheta)/2$. Hence $K''(\lambda)\le4(1+\mu)^2$ and $K(\lambda)-\lambda\mu\le2(1+\mu)^2\lambda^2$. The Chernoff bound is therefore $\exp\{-\lambda x+2n(1+\mu)^2\lambda^2\}$. Choose $\lambda=x/[4n(1+\mu)^2]$ when $x\le n(1+\mu)$, and $\lambda=\lambda_*$ otherwise.

∎

<a id="lemma-5-2"></a>

#### Lemma 5.2 (Stationary comparison)

(a) For every $\rho>1$, there is a coupling such that, simultaneously for all $s\ge0$,

$$
L(s,m)\le N_\rho(s)+\sum_{j=1}^{m-1}g_j(s),\tag{5.1}
$$

where $N_\rho(s)\sim\operatorname{Poisson}(\rho s)$ and, for each $s$, the $g_j(s)$ are independent geometric random variables with mean $1/(\rho-1)$. No independence between $N_\rho(s)$ and the gaps is asserted.

(b) There are universal constants $C,c,K>0$ such that, for $s\ge m$,

$$
\mathbb{E}\left[\frac{X_1(s)}s\mathbf{1}\{X_1(s)>Ks\}\right]\le Ce^{-cs}.\tag{5.2}
$$

*Proof.* For (a), consider heights $H_1\le\cdots\le H_m$ with a rate-$\rho$ source in row 1 and independent rate-one clocks in the other rows. At a mark of row $j$, increase $H_j$ by one and then set, successively, $H_i(s)=\max\{H_i(s-),H_{i-1}(s)\}$ for $i>j$. With zero initial heights and a rate-one source, this is the last-passage recursion

$$
L(s,i)=\max\{L(s-,i)+\Delta Y^{(i)}(s),L(s,i-1)\}.
$$

Let $g_j=H_{j+1}-H_j$, $1\le j\le d=m-1$. The source removes one unit from the first positive gap, if one exists. The clock in row $j+1$ adds one unit to $g_j$ and removes one unit from the first positive gap to its right, if one exists.

The probability measure $\pi(g)\propto\rho^{-\sum_jg_j}$ is invariant. To check this, take $g\ne0$ and let $r$ be its first positive coordinate. The exit rate is $\rho+d$. Incoming source jumps come from $g+e_i$, $i\le r$, each with relative weight $\rho^{-1}\rho=1$, and contribute $r$. Incoming transfers come from $g-e_j+e_i$, where $i>j$, $g_j\ge1$ and $g_{j+1}=\cdots=g_{i-1}=0$. Each has relative weight one; for every $i>r$ there is exactly one such $j$, giving $d-r$ in total. Finally, an incoming jump from $g-e_j$, where $j$ is the last positive coordinate of $g$, has relative weight $\rho$. The total incoming weight is $d+\rho$. At $g=0$ the source leaves the state unchanged, and both the effective exit and entry rates are $d$. Since the rates are bounded, global balance proves invariance.

Start with $H_1(0)=0$ and independent gaps having law $\pi$, independently of the clocks. Couple the zero-initialized rate-one system by thinning the source and keeping the other clocks. The update preserves the order of heights, so $L(s,i)\le H_i(s)$ for every $s,i$. Since $H_m(s)=N_\rho(s)+\sum_jg_j(s)$, this proves (5.1).

For (b), use $\rho=2$. By Cauchy–Schwarz,

$$
\mathbb{E} e^{\lambda(N_2(s)+\sum_jg_j(s))}
\le(\mathbb{E} e^{2\lambda N_2(s)})^{1/2}
(\mathbb{E} e^{2\lambda g_1(s)})^{(m-1)/2}
\le e^{C_1s}
$$

for a sufficiently small universal $\lambda=\lambda_1>0$, since $m\le s$. As $X_1=L+m-1$, we also have $\mathbb{E} e^{\lambda_1X_1(s)}\le e^{C_2s}$. Using $x\le(2/\lambda_1)e^{\lambda_1x/2}$ and $\mathbf{1}\{x>Ks\}\le e^{\lambda_1(x-Ks)/2}$ gives

$$
\mathbb{E}[X_1(s)\mathbf{1}\{X_1(s)>Ks\}]
\le\frac2{\lambda_1}e^{(C_2-\lambda_1K/2)s}.
$$

Choose $K$ so that $\lambda_1K/2\ge C_2+1$.

∎

<a id="corollary-5-3"></a>

#### Corollary 5.3

For $h>0$ and $q\ge1$:

**(a)** $\mathbb{E} L(h,q)\le(1+\delta)h+(q-1)/\delta$ for every $\delta>0$. In particular, $\mathbb{E} L(h,q)\le h+2\sqrt{hq}$.

**(b)** If $0<\delta\le1$ and $\delta^2h\ge64q$, then $\mathbb{P}(L(h,q)\ge h+\delta h/2)\le2e^{-\delta^2h/2048}$.

*Proof.* For (a), take expectations in (5.1) with $\rho=1+\delta$, and then choose $\delta=\sqrt{q/h}$. For (b), use $\rho=1+\delta/4$. The gaps have mean $4/\delta$, and the mean of the right-hand side of (5.1) is at most $h+5\delta h/16$. The stated event therefore requires either

$$
N_\rho(h)-\mathbb{E} N_\rho(h)\ge\delta h/8
\quad\text{or}\quad
\sum_j(g_j(h)-4/\delta)\ge\delta h/16.
$$

The Poisson bound $\mathbb{P}(\operatorname{Poisson}(\lambda)-\lambda\ge x) \le\exp\{-x^2/[2(\lambda+x/3)]\}$, with $\lambda\le2h$, bounds the first probability by $e^{-\delta^2h/384}$. Lemma 5.1, with $n\le q$, $1+\mu\le8/\delta$ and $x=\delta h/16$, bounds the second by

$$
\exp\left[-\min\left\{\frac{\delta^4h^2}{2^{17}q},\frac{\delta^2h}{1024}\right\}\right]
\le e^{-\delta^2h/2048},
$$

where we used $\delta^2h/q\ge64$.

∎

<a id="lemma-5-4"></a>

#### Lemma 5.4 (Uniform upper bound)

There is a universal constant $C_{\mathrm{up}}$ such that, for $t\ge2$, $2\le k\le t$ and $1\le m\le k$,

$$
\mathbb{P}\bigl(\exists s\in[0,t]:L(s,m)>s+2\sqrt{sm}+C_{\mathrm{up}}\sqrt t\,\Lambda\bigr)
\le(kt)^{-30}.
$$

The same statement holds for $s\mapsto L((s,t],m)$, with $t-s$ in place of $s$.

*Proof.* Fix $s\ge1$ and apply (5.1) with $\rho=1+\eta$, where $\eta=\sqrt{m/s}$. Its right-hand side has mean at most $s+2\sqrt{sm}$. Put $x=C\sqrt t\,\Lambda$. The Poisson part has mean $\rho s\le2t$, so its upper tail above its mean by $x$ is bounded by

$$
\exp\{-\min(x^2/(8t),3x/4)\}\le e^{-cC\Lambda}.
$$

The gaps have mean $\mu=\sqrt{s/m}\le\sqrt t$, and $(m-1)(1+\mu)^2\le2(m+s)\le4t$. Lemma 5.1 bounds their corresponding tail by

$$
\exp\{-\min(x^2/(32t),x/(16\sqrt t))\}\le e^{-cC\Lambda}.
$$

For $C$ large enough, the probability that $L(s,m)>s+2\sqrt{sm}+2x$ is at most $2(kt)^{-32}$. Take a union bound over $\{1,2,\ldots,\lfloor t\rfloor\}\cup\{t\}$. Between consecutive grid points $s_1<s<s_2$, monotonicity gives $L(s,m)\le L(s_2,m)$, while $s_2+2\sqrt{s_2m}\le s+2\sqrt{sm}+1+2\sqrt m$. For $s<1$, use $L(s,m)\le L(1,m)$. Since $1+2\sqrt m\le3\sqrt t\,\Lambda$, the claim follows with $C_{\mathrm{up}}=2C+3$. The suffix argument is identical, using monotonicity in the opposite direction and the equality in law with $L(t-s,m)$ at deterministic times.

∎

<a id="sec-5-2"></a>

### 5.2 Log-concavity and cubic repulsion

<a id="lemma-5-5"></a>

#### Lemma 5.5

For $m\ge2$ and $s>0$, the sequence $a_g=\pi_{m,s}(\Gamma=g)/g^2$, $g\ge1$, is log-concave.

*Proof.* Recall that a nonnegative function $f$ on $\mathbb{Z}^n$ is MTP$_2$ if $f(x\vee y)f(x\wedge y)\ge f(x)f(y)$. A difference kernel $K(a,b)=\varphi(a-b)$ is TP$_2$ whenever $\varphi$ is log-concave and its support is an interval. Indeed, for $a<a'$ and $b<b'$, the pair $(a-b',a'-b)$ has the same sum as $(a-b,a'-b')$ and is more spread out.

Write $\pi_s(n)=e^{-s}s^n/n!$ for $n\ge0$, and $\pi_s(n)=0$ otherwise. For $v\in\mathbb{Z}^m$ and $z\in\mathbb{Z}$, define

$$
\Phi(v,z)=\prod_{i=1}^m\pi_s(v_i-z)\,
\mathbf{1}\{v_1>v_2\}
\prod_{\substack{i<j\\(i,j)\ne(1,2)}}(v_i-v_j)^2\mathbf{1}\{v_i>v_j\}.
$$

Each factor is a difference kernel built from one of the log-concave sequences $\pi_s(n)$, $\mathbf{1}\{n\ge1\}$ or $n^2\mathbf{1}\{n\ge1\}$. Thus $\Phi$ is MTP$_2$. Sum over $v_3,\ldots,v_m,z$, and denote the resulting kernel by $K(v_1,v_2)$. The sum is finite by the factorial decay of the Poisson weights. By (E3), $K$ is TP$_2$. To apply the marginalization result despite the translation invariance of $\Phi$, first restrict all variables to finite product boxes. The resulting finite measure is MTP$_2$, as is its marginal. Increasing the boxes and passing to the monotone limit proves the assertion for $K$.

If $g=v_1-v_2>0$, the change of variables $x_i=v_i-z$ gives

$$
K(v_1,v_2)=\sum_{\substack{x\in W_m\\x_1-x_2=g}}
\frac{\Delta(x)^2}{g^2}\prod_{i=1}^m\pi_s(x_i)
=c'_{m,s}a_g,
$$

where $c'_{m,s}$ does not depend on $g$. The TP$_2$ inequality with $a=g$, $a'=g+1$, $b=0$, $b'=1$ is precisely $a_g^2\ge a_{g-1}a_{g+1}$ for $g\ge2$.

∎

<a id="lemma-5-6"></a>

#### Lemma 5.6

Let $p_g=g^2a_g$, $g\ge1$, be a probability law with finite mean $\mu$, where $(a_g)$ is log-concave and has no internal zeros. There are universal constants $C,c>0$ such that, for every integer $d\ge1$,

$$
\sum_{g\le d}p_g\le36(d/\mu)^3,\qquad
p_d\le C\frac{d^2}{\mu^3}\quad\text{if }d\le c\mu.\tag{5.3}
$$

*Proof.* If $\mu=1$, the law is concentrated at one and the claim is immediate, with $c<1$. Assume $\mu>1$. We compare $p$ with

$$
q_g=\frac{(1-\vartheta)^3}{1+\vartheta}\,g^2\vartheta^{g-1},\qquad g\ge1.
$$

Its mean is $(1+4\vartheta+\vartheta^2)/(1-\vartheta^2)$, which increases continuously from one to infinity. Choose $\vartheta\in(0,1)$ so that $q$ also has mean $\mu$.

The ratio $p_g/q_g$ is log-concave, so $I=\{g:p_g\ge q_g\}$ is an interval and $p-q$ has sign pattern $(-,+,-)$, allowing empty parts. If $I=[a,\infty)$, all terms in $\sum_g(g-a)(p_g-q_g)=0$ are nonnegative, which forces $p=q$. Otherwise $I$ is bounded. For any convex function $\varphi$ for which the expectations exist, subtract the secant through the endpoints of $I$, or a supporting line if $I$ is a singleton. The difference is nonpositive on $I$ and nonnegative outside $I$. Since the affine part has equal expectations under $p$ and $q$, this proves

$$
\sum_g\varphi(g)p_g\le\sum_g\varphi(g)q_g.
$$

Now $\mu(1-\vartheta)\le3$, and hence $q_g\le27g^2/\mu^3$. Apply the comparison to $(2d-g)_+$ to obtain

$$
\sum_{g\le d}p_g
\le\frac1d\sum_g(2d-g)_+p_g
\le\frac{27}{d\mu^3}\sum_{g=1}^{2d-1}(2d-g)g^2
\le36(d/\mu)^3.
$$

Here the sum equals $d^2(4d^2-1)/3$.

For the pointwise bound, write $M_j=\sum_g g^ja_g$, so $\mu=M_3/M_2$. We may assume $a_d>0$. Suppose first that $a_{2d}<a_d/e$, and let $\nu\in\{1,\ldots,d\}$ be the first integer for which $a_{d+\nu}\le a_d/e$. Then

$$
M_2\ge\sum_{0\le n<\nu}(d+n)^2a_{d+n}\ge\nu d^2a_d/e.
$$

By log-concavity, $a_{d+n}\le a_de^{-n/\nu}$ for $n\ge\nu$, including the case of a terminal zero. Since $\nu\le d$,

$$
M_3\le2dM_2+a_d\sum_{n\ge\nu}(d+n)^3e^{-n/\nu}
\le2dM_2+Ca_dd^3\nu\le C'dM_2.
$$

Thus $\mu\le C'd$. By contraposition, if $d<\mu/C'$, then $a_{2d}\ge a_d/e$; log-concavity gives $a_j\ge a_d/e$ for $d\le j\le2d$. Therefore $p_d\le ep_j$ on this interval, and the first bound gives

$$
p_d\le\frac ed\sum_{j=d}^{2d}p_j
\le\frac ed\,36(2d/\mu)^3\le C\frac{d^2}{\mu^3}.
$$

Choose $c<1/C'$.

∎

<a id="lemma-5-7"></a>

#### Lemma 5.7

There is a universal constant $c>0$ such that $\mathbb{E}_{\pi_{m,s}}\Gamma(X)\ge c\sqrt s\,m^{-1/6}$ for $m\ge2$ and $s\ge m$.

*Proof.* If the assertion failed, there would be $(m_n,s_n)$ with $s_n\ge m_n\ge2$ such that

$$
\frac{\mathbb{E}\Gamma(X(s_n))}{\sqrt{s_n}\,m_n^{-1/6}}\longrightarrow0.
$$

After taking a subsequence, there are three cases.

If $m_n=m$ is fixed and $s_n$ is bounded, the ratio is bounded away from zero because $\Gamma\ge1$.

If $m_n\to\infty$, (E4) gives joint convergence of the first two rows of the RSK shape, centered by $s+2\sqrt{sm}$ and divided by $\widehat\sigma(s,m)$, to the first two Airy lines at time zero. Their gap $\Gamma_{\mathrm{Airy}}$ is almost surely positive. Since $\Gamma\ge\lambda_1-\lambda_2$ and $\widehat\sigma(s,m)\ge\sqrt s\,m^{-1/6}$,

$$
\liminf_n\frac{\mathbb{E}\Gamma(X(s_n))}{\sqrt{s_n}\,m_n^{-1/6}}
\ge\liminf_n\mathbb{E}\min\left\{\frac{\lambda_1-\lambda_2}{\widehat\sigma(s_n,m_n)},1\right\}
=\mathbb{E}\min\{\Gamma_{\mathrm{Airy}},1\}>0.
$$

This is again a contradiction.

Finally, suppose $m_n=m$ is fixed and $s_n\to\infty$. Let $Z_1,\ldots,Z_m$ be independent Poisson variables with mean $s$, let $Z^\downarrow$ be their decreasing rearrangement, and set $U_i=(Z_i-s)/\sqrt s$. Formula (4.8) gives, for bounded $\Phi$,

$$
\mathbb{E}_{\pi_{m,s}}\Phi(X)
=\frac{\mathbb{E}[\Phi(Z^\downarrow)\Delta(Z)^2]}{\mathbb{E}\Delta(Z)^2}
=\frac{\mathbb{E}[\Phi(Z^\downarrow)\Delta(U)^2]}{\mathbb{E}\Delta(U)^2}.
$$

Indeed, every strictly ordered vector has $m!$ permutations, while tied vectors have zero Vandermonde. The vector $U$ converges to independent standard normals $U^*$, and its moments of every fixed order are uniformly bounded for $s\ge1$. In particular, a uniform moment bound of order larger than the degree of $\Delta(U)^2$ gives uniform integrability. Taking $\Phi(x)=\min\{(x_1-x_2)/\sqrt s,1\}$, we obtain

$$
\mathbb{E}\min\{\Gamma(X(s))/\sqrt s,1\}
\longrightarrow
\frac{\mathbb{E}[\min\{U_1^{*\downarrow}-U_2^{*\downarrow},1\}\Delta(U^*)^2]}
{\mathbb{E}\Delta(U^*)^2}>0.
$$

The limit is positive because the Gaussian coordinates are almost surely distinct. This rules out the last case.

∎

<a id="proposition-5-8"></a>

#### Proposition 5.8 (Cubic repulsion)

There are universal constants $C,c>0$ such that, for $m\ge2$, $s\ge m$ and every integer $d\ge1$,

$$
\begin{aligned}
\mathbb{P}(\Gamma(X(s))\le d)&\le C\frac{d^3\sqrt m}{s^{3/2}},\\
\mathbb{P}(\Gamma(X(s))=d)&\le C\frac{d^2\sqrt m}{s^{3/2}}
\quad\text{if }d\le c\sqrt s\,m^{-1/6}.
\end{aligned}\tag{5.4}
$$

*Proof.* By Lemma 5.5, the gap law has the form $p_g=g^2a_g$ with $(a_g)$ log-concave. It has no internal zeros, since every positive gap has positive probability under $\pi_{m,s}$. Apply Lemma 5.6 with the lower bound on the mean from Lemma 5.7.

∎

The Airy limit enters this argument only through the typical size of the gap. The small-gap estimates themselves follow from weighted log-concavity.

<a id="sec-5-3"></a>

### 5.3 The gap in a deterministic time window

To pass from a fixed-time estimate to a window estimate, we count entrances into $\{\Gamma\le d\}$. The following change-of-variables identity is useful.

<a id="lemma-5-9"></a>

#### Lemma 5.9

For every $f\ge0$ on $W_m$, every $i$ and every $s>0$,

$$
\mathbb{E}_{\pi_{m,s}}[\alpha_i(X)f(X+e_i)]
=\mathbb{E}_{\pi_{m,s}}\left[\frac{X_i}s\overline\alpha_i(X)f(X)\right].
$$

*Proof.* In the sum on the left, set $y=x+e_i$. Formula (4.8) gives

$$
\frac{\pi_{m,s}(y-e_i)}{\pi_{m,s}(y)}
=\left(\frac{\Delta(y-e_i)}{\Delta(y)}\right)^2\frac{y_i}s.
$$

Multiplying by $\Delta(y)/\Delta(y-e_i)$ gives the right-hand summand. Points with $y-e_i\notin W_m$ contribute zero by our convention.

∎

<a id="lemma-5-10"></a>

#### Lemma 5.10 (Gap in a window)

There are universal constants $C,c>0$ such that, for $m\le\omega_0\le\omega_1$ and every integer $1\le d\le c\sqrt{\omega_0}\,m^{-1/6}$,

$$
\mathbb{P}\bigl(\exists v\in[\omega_0,\omega_1]:\Gamma(X(v))\le d\bigr)
\le C\frac{d^3\sqrt m}{\omega_0^{3/2}}
+C\frac{d^2\sqrt m(\omega_1-\omega_0)}{\omega_0^{3/2}}
+C(\omega_1-\omega_0)e^{-c\omega_0}.
$$

*Proof.* Only jumps of $X_1$ and $X_2$ affect the gap. If the gap reaches $\{\Gamma\le d\}$ during the window, then either it is already there at $\omega_0$, or $X_2$ jumps from a state with gap $d+1$. The first event is bounded by (5.4). Since $\sum_i\alpha_i=m$, the expected number of such entrances is

$$
\begin{aligned}
&\int_{\omega_0}^{\omega_1}
\mathbb{E}[\alpha_2(X(s))\mathbf{1}\{\Gamma(X(s))=d+1\}]\,ds\\
&\hspace{1cm}=\int_{\omega_0}^{\omega_1}
\mathbb{E}\left[\frac{X_2(s)}s\overline\alpha_2(X(s))
\mathbf{1}\{\Gamma(X(s))=d\}\right]ds,
\end{aligned}
$$

by Lemma 5.9. Moreover,

$$
\overline\alpha_2(x)
=\left(1+\frac1{x_1-x_2}\right)
\prod_{j>2}\left(1-\frac1{x_2-x_j}\right)\in[0,2].
$$

Splitting at $X_1(s)\le Ks$ and using $X_2\le X_1$, (5.2) bounds the integrand by $2K\mathbb{P}(\Gamma(X(s))=d)+Ce^{-cs}$. The pointwise estimate in (5.4) is applicable throughout the window and is at most $Cd^2\sqrt m\,\omega_0^{-3/2}$. Integrating proves the result.

∎

<a id="remark-5-11"></a>

#### Remark 5.11

Keeping $s$ in the integrand and integrating to infinity gives

$$
\mathbb{P}\left(\inf_{v\ge\omega_0}\Gamma(X(v))\le d\right)
\lesssim\frac{d^2\sqrt m}{\sqrt{\omega_0}}.
$$

For our application, the finite-window form is more useful: when $\omega_1-\omega_0\ll\omega_0$, the entrance term is proportional to the window length. Time reversal gives the same estimate for the suffix ensemble, with $t-v$ in place of $v$.

<a id="sec-6"></a>

## 6 Stationary domination of profile increments

We next compare increments of a last-passage profile, sufficiently far from its starting time, with those of a Poisson process whose rate is slightly larger than one. For a nondecreasing counting function $f$ and a row $y$, write

$$
(T_yf)(s)=\sup_{0\le z\le s}\{f(z)+y((z,s])\}.\tag{6.1}
$$

Thus $L(\cdot,q)=T_{Y^{(q)}}\cdots T_{Y^{(1)}}0$.

<a id="lemma-6-1"></a>

#### Lemma 6.1

If $f-g$ is nondecreasing, then $T_yf-T_yg$ is nondecreasing.

*Proof.* Write $T_yf=y+\overline F$ and $T_yg=y+\overline G$, where

$$
\overline F(s)=\max_{z\le s}(f(z)-y(z)),\qquad
\overline G(s)=\max_{z\le s}(g(z)-y(z)).
$$

It suffices to check the jumps at which $\overline G$ increases. At such a time $s$, $\overline G(s)=g(s)-y(s)$ and $\overline F(s)\ge\overline G(s)+f(s)-g(s)$. If $z_0<s$ attains the previous maximum defining $\overline F(s-)$, then

$$
\overline F(s-)-\overline G(s-)
\le f(z_0)-g(z_0)\le f(s)-g(s).
$$

Combining these inequalities proves that $\overline F-\overline G$ cannot decrease.

∎

Let $P_\rho$ be an independent rate-$\rho$ Poisson process, with $\rho=1+\delta>1$ and $P_\rho(0)=0$. Put

$$
S_0^q=T_{Y^{(q)}}\cdots T_{Y^{(1)}}0=L(\cdot,q),\qquad
S_+^q=T_{Y^{(q)}}\cdots T_{Y^{(1)}}P_\rho.
$$

Iterating Lemma 6.1 gives

$$
L(s_2,q)-L(s_1,q)\le S_+^q(s_2)-S_+^q(s_1),\qquad 0\le s_1\le s_2.\tag{6.2}
$$

If $L_q(z,s)$ denotes last passage through these rows in $(z,s]$, then $S_+^q(s)=\sup_{0\le z\le s}\{P_\rho(z)+L_q(z,s)\}$. Extend the input and the rows to independent two-sided Poisson processes and define

$$
S_q^{\mathrm{eq}}(s)=\sup_{z\le s}\{P_\rho(z)+L_q(z,s)\}.
$$

This supremum is finite almost surely because $\rho>1$. The recursion

$$
S_q^{\mathrm{eq}}(s)=\sup_{z\le s}\{S_{q-1}^{\mathrm{eq}}(z)+Y^{(q)}((z,s])\}
$$

and repeated applications of (E2) show that $S_q^{\mathrm{eq}}$ has Poisson increments of rate $\rho$. Also $S_q^{\mathrm{eq}}\ge S_+^q$, with equality unless every maximizing input time is negative.

<a id="proposition-6-2"></a>

#### Proposition 6.2 (Stationary domination)

There is a universal constant $K_*$ with the following property. Set

$$
\delta=K_*\sqrt{w/\ell},\qquad s_0(q)=q\ell/8\quad(q\ge1),\qquad s_0(0)=0,
$$

and assume $\ell\ge K_*^2w$, so that $\delta\le1$. Extend the rows to the whole line and add an independent input of rate $1+\delta$. For each $0\le q\le k$, there is a process $P_q$ with Poisson increments of rate $1+\delta$, determined by this input and rows $1,\ldots,q$, such that, outside an event of probability at most $(kt)^{-30}$, simultaneously for every $q$,

$$
L(s_2,q)-L(s_1,q)\le P_q(s_2)-P_q(s_1),\qquad
s_0(q)\le s_1\le s_2\le t.\tag{6.3}
$$

For the suffix profile $B_p(s)=L((s,t],\{k-p+1,\ldots,k\})$, the analogous construction using an independent auxiliary input gives

$$
B_p(s_1)-B_p(s_2)\le P_p^{\mathrm{right}}(s_2)-P_p^{\mathrm{right}}(s_1),\qquad
0\le s_1\le s_2\le t-s_0(p),
$$

outside the same exceptional event. Each comparison process is independent of the rows outside its defining block.

*Proof.* For $q=0$, take $P_0=P_\rho$. For $q\ge1$, take $P_q=S_q^{\mathrm{eq}}$. We show that $S_+^q=S_q^{\mathrm{eq}}$ on $[s_0(q)/2,t]$, except with probability $(kt)^{-32}$; (6.2) will then imply the assertion.

If equality fails at some $s$ in this interval, there is $z<0$ such that

$$
P_\rho(z)+L_q(z,s)>\sup_{0\le z'\le s}\{P_\rho(z')+L_q(z',s)\}\ge P_\rho(s).
$$

Hence $L_q(z,s)>P_\rho((z,s])$. If $z\in[-n-1,-n)$ and $s\in[j,j+1]$, monotonicity gives $L_q(-n-1,j+1)>P_\rho((-n,j])$. With $h=n+j+2$, the two variables on the latter sides have marginal laws $L(h,q)$ and $N\sim\operatorname{Poisson}(\rho(h-2))$. Choose $K_*^2\ge2^{20}$. Since $h\ge s_0(q)/2$,

$$
\delta^2h\ge K_*^2wq/16\ge64q,\qquad \delta h\ge64,
$$

and consequently $\mathbb{E} N\ge h+3\delta h/4$. A Poisson lower-tail bound and Corollary 5.3(b) give

$$
\mathbb{P}(L(h,q)\ge N)
\le\mathbb{P}(N<h+\delta h/2)+\mathbb{P}(L(h,q)\ge h+\delta h/2)
\le e^{-\delta^2h/64}+2e^{-\delta^2h/2048}.
$$

Sum over $n\ge0$ and the at most $t+2$ possible $j$ to obtain

$$
\mathbb{P}\bigl(S_+^q\ne S_q^{\mathrm{eq}}\text{ somewhere on }[s_0(q)/2,t]\bigr)
\le3(t+2)\sum_{n\ge0}e^{-\delta^2(n+s_0(q)/2)/2048}
\le\frac{Ct}{\delta^2}e^{-K_*^2wq/2^{15}}.
$$

Since $\delta^{-2}\le\ell\le t$ and $w=C_0\Lambda$, this is at most $(kt)^{-32}$ after increasing $K_*$.

For the suffix, reverse time and row order. Write $B_p(s)=\widetilde S((t-s)-)$ and let $\widetilde P$ dominate the increments of $\widetilde S$ on $[s_0(p)/2,t]$. Then

$$
P_p^{\mathrm{right}}(s)=\widetilde P(t-)-\widetilde P((t-s)-)
$$

has the required law. Taking left limits in the increment inequality is valid for arguments in $[s_0(p),t]$, since this interval lies strictly inside the one on which domination was proved. A union bound over the $2(k+1)$ profiles completes the argument.

∎

<a id="remark-6-3"></a>

#### Remark 6.3 (Subsystems)

The proof uses only the rows in the given block and the parameters $\ell,w,\Lambda$. Thus the same constants apply to a deterministic time interval of length $T\le t$ and a subsystem of $n\le k$ consecutive rows, provided that $\ell$ is replaced by $\ell'=T/n\in[\ell/2,2\ell]$ and $\ell'\ge K_*^2w$. We keep $w=C_0\Lambda$ and $\Lambda=\log(2kt)$ unchanged. In particular, $\ell\ge2K_*^2w$ suffices. The same observation applies to the estimates in Sections 12 and 13 that use this comparison.

<a id="sec-7"></a>

## 7 Ordered bridges and the Weyl chamber

We now estimate the probability of the insertion condition when the two interfaces are ordered Poisson bridges. This is the law that will arise after disintegration in Section 8.

Write $\pi_v(j)=e^{-v}v^j/j!$ for $j\ge0$ and zero otherwise. A Poisson bridge of duration $T$ and endpoint $n$ is a Poisson process conditioned to have $n$ marks in $[0,T]$. Its law does not depend on the unconditioned rate: its marks are $n$ independent uniform points of $[0,T]$. For integers $n\ge n'\ge0$, let $\mu^T_{n,n'}$ denote the law of two independent bridges $(P,Q)$ from $(0,0)$ to $(n,n')$, conditioned on $P\ge Q$ throughout $[0,T]$. We write $\Pi_\rho$ for the law of a rate-$\rho$ Poisson process.

<a id="lemma-7-1"></a>

#### Lemma 7.1 (Density of the ordered pair)

For $0<h\le T/2$, the restriction of $\mu^T_{n,n'}$ to $[0,h]$ is absolutely continuous with respect to $(\Pi_{n/T}\otimes\Pi_{n'/T})|_{[0,h]}$, and

$$
\frac{d\mu^T_{n,n'}|_{[0,h]}}
{d(\Pi_{n/T}\otimes\Pi_{n'/T})|_{[0,h]}}
\le C\mathbf{1}\{P\ge Q\text{ on }[0,h]\}
(P(h)-Q(h)+1)\frac{n+1}{n-P(h)+1}\mathbf{1}\{P(h)\le n\},
\tag{7.1}
$$

where $C$ is universal.

*Proof.* By the Markov property, the density of the unconditioned pair of bridges, restricted to $[0,h]$, is

$$
\frac{\pi_{n(T-h)/T}(n-x)\,\pi_{n'(T-h)/T}(n'-y)}
{\pi_n(n)\,\pi_{n'}(n')},\qquad (x,y)=(P(h),Q(h)).
$$

It is bounded by a universal constant because $\sup_j\pi_v(j)\le C(1+v)^{-1/2}$, $\pi_n(n)\ge c(1+n)^{-1/2}$, and $T-h\ge T/2$.

It remains to account for the ordering. Given $(P(h),Q(h))=(x,y)$ with $x\ge y$, the remaining jumps are a uniform interleaving of $u=n-x$ up-steps and $u'=n'-y$ down-steps for the difference $P-Q$. This walk starts at $d_0=x-y$ and ends at $d_1=n-n'$. Reflection at $-1$ gives its probability of crossing below zero:

$$
\begin{aligned}
p_{\mathrm{cr}}(x,y)
&=\frac{\binom{u+u'}{u+d_0+1}}{\binom{u+u'}u}
=\prod_{i=0}^{j-1}\frac{u'-i}{u+i+1}\\
&=\prod_{i=0}^{j-1}\left(1-\frac{d_1+1}{u'+d_1+1-i}\right),
\qquad j=d_0+1,
\end{aligned}
$$

with $p_{\mathrm{cr}}=0$ if $u'<j$. The final equality uses $u=u'+d_1-d_0$ and reverses the order of the denominator factors. If $u'\ge j$, then each factor is $1-\varepsilon_i$ with $\varepsilon_i\in[0,1]$, and the smallest denominator is $u+1=n-x+1$. Thus

$$
1-p_{\mathrm{cr}}(x,y)\le\frac{(d_0+1)(d_1+1)}{n-x+1}.
$$

If $u'<j$, then $x\ge n'$ and the right-hand side is at least one, so the bound still holds. At $(x,y)=(0,0)$, the same formula gives the exact ballot probability $1-p_{\mathrm{cr}}(0,0)=(d_1+1)/(n+1)$.

Therefore the additional density contributed by conditioning on the ordering is

$$
\mathbf{1}\{P\ge Q\text{ on }[0,h]\}
\frac{1-p_{\mathrm{cr}}(P(h),Q(h))}{1-p_{\mathrm{cr}}(0,0)}
\le\mathbf{1}\{P\ge Q\text{ on }[0,h]\}
(P(h)-Q(h)+1)\frac{n+1}{n-P(h)+1}.
$$

Multiplying the two density bounds proves (7.1).

∎

<a id="lemma-7-2"></a>

#### Lemma 7.2 (A free Weyl-chamber estimate)

Let $P,Q,N$ be independent rate-one Poisson processes, started at zero, and let $\iota\in\{0,1,2,\ldots\}$. There is $C_\iota<\infty$ such that, for every $h>0$,

$$
\mathbb{P}\bigl((T_NQ)(v)\le P(v)+\iota\text{ for all }v\in[0,h]\bigr)
\le C_\iota(1+h)^{-1}.
$$

*Proof.* The process $T_NQ$ is the last-passage value of two Poisson rows. By (E1), it has the law of $X_1-1$, where $(X_1,X_2)$ is the Doob transform by $\Delta_2(x)=x_1-x_2$ of two rate-one Poisson processes started at $(1,0)$ and killed upon collision. We may take it independent of $P$. Since $\Delta_2(1,0)=1$, the desired probability equals

$$
p_h=\mathbb{E}\left[\mathbf{1}\{Z_1>Z_2>Z_3\text{ on }[0,h]\}
(Z_2(h)-Z_3(h))\right],
$$

where the coordinates of $Z$ are independent rate-one Poisson processes with initial state $z^0=(\iota+2,1,0)$. The strict ordering can be lost only by a collision, because jumps have size one and are never simultaneous. By (E9),

$$
\mathbb{P}(Z_1>Z_2>Z_3\text{ on }[0,h],\ Z(h)=z)
=\det[\pi_h(z_j-z_i^0)]_{i,j=1}^3,\qquad z\in W_3.
$$

For the falling factorial $(j)_l=j(j-1)\cdots(j-l+1)$, $\pi_h(j-l)=\pi_h(j)(j)_lh^{-l}$, with both sides zero for $0\le j<l$. Hence

$$
\det[\pi_h(z_j-z_i^0)]
=h^{-(\iota+3)}\prod_{j=1}^3\pi_h(z_j)\,V_\iota(z),
\qquad
V_\iota(z)=\det\begin{pmatrix}
(z_1)_{\iota+2}&(z_2)_{\iota+2}&(z_3)_{\iota+2}\\
z_1&z_2&z_3\\1&1&1
\end{pmatrix}.
$$

The alternating polynomial $V_\iota$ has degree $\iota+3$, so it factors as $V_\iota=\Delta_3S_\iota$, where $S_\iota$ is symmetric of degree $\iota$ and $|S_\iota(z)|\le C_\iota(1+|z|_\infty)^\iota$. Extending the sum over $W_3$ to all nonnegative integer triples gives

$$
p_h\le C_\iota h^{-(\iota+3)}
\mathbb{E}\bigl[|V_2-V_3|\,|\Delta_3(V)|\,(1+|V|_\infty)^\iota\bigr],
$$

where $V_1,V_2,V_3$ are independent Poisson variables with mean $h$. The bounds $\mathbb{E}|V_i-V_j|^r\le C_r(1+h)^{r/2}$ and $\mathbb{E}(1+|V|_\infty)^r\le C_r(1+h)^r$, together with Hölder's inequality, bound this expectation by $C_\iota(1+h)^{2+\iota}$. This proves the claim for $h\ge1$. For $h<1$, use $p_h\le1$ and increase the constant.

∎

<a id="proposition-7-3"></a>

#### Proposition 7.3 (Insertion under ordered bridges)

For each $0<\kappa<1/2$ and $\iota\in\{0,1\}$, there is $C_\kappa$ with the following property. Let $T\ge1$, $0\le\Theta\le\sqrt T/4$, and let integers $n\ge n'$ satisfy

$$
|n-T|\le\Theta\sqrt T,\qquad |n'-T|\le\Theta\sqrt T.
$$

If $(P,Q)$ has law $\mu^T_{n,n'}$ and $N$ is an independent rate-one Poisson process, then

$$
\mathbb{P}(T_NQ\le P+\iota\text{ on }[0,T])
\le C_\kappa(1+\Theta)^{2\kappa}T^{-\kappa}.\tag{7.2}
$$

*Proof.* Set $h=T/[64(1+\Theta)^2]$. If $h<1$, the bound is immediate for $C_\kappa\ge64^\kappa$. Assume $h\ge1$ and set $E_h=\{T_NQ\le P+\iota\text{ on }[0,h]\}$. It suffices to bound this larger event. With $\rho_1=n/T$ and $\rho_2=n'/T$, Lemma 7.1 gives

$$
(\mu^T_{n,n'}\otimes\Pi_1)(E_h)
\le C\mathbb{E}_{\rho_1,\rho_2}\left[
\mathbf{1}_{E_h}(|P(h)-Q(h)|+1)
\frac{n+1}{n-P(h)+1}\mathbf{1}\{P(h)\le n\}\right].
$$

Here the expectation is for independent processes of rates $\rho_1,\rho_2,1$. Relative to three rate-one processes, the density on $[0,h]$ is

$$
R=e^{-(\rho_1-1)h}\rho_1^{P(h)}
e^{-(\rho_2-1)h}\rho_2^{Q(h)}.
$$

Since $|\rho_i-1|\le\Theta/\sqrt T\le1/4$ and $h(\rho_i-1)^2\le1/64$, every fixed positive moment is bounded:

$$
\mathbb{E}_1R^r
=\exp\left(h\sum_{i=1}^2[\rho_i^r-1-r(\rho_i-1)]\right)\le C_r.
$$

On $\{P(h)\le n/2\}$ the ratio in the expectation is at most two. On its complement, $n\ge3T/4$ and $h\le T/64$ give $n/2\ge16h$, whence $\mathbb{P}_1(P(h)>n/2)\le e^{-n/2}\le e^{-T/4}$. Applying Hölder's inequality, with $r_1^{-1}+r_2^{-1}+r_3^{-1}=1$, yields

$$
\begin{aligned}
(\mu^T_{n,n'}\otimes\Pi_1)(E_h)
&\le2C\|R\|_{r_1}\bigl\||P(h)-Q(h)|+1\bigr\|_{r_2}
\mathbb{P}_1(E_h)^{1/r_3}\\
&\quad+C(n+1)\|R\|_3\bigl\||P(h)-Q(h)|+1\bigr\|_3e^{-T/12}.
\end{aligned}
$$

The second term is at most $CT^{3/2}e^{-T/12}\le CT^{-1}$. In the first, the difference has $L^{r_2}$ norm at most $C_{r_2}(1+h)^{1/2}$, while Lemma 7.2 gives $\mathbb{P}_1(E_h)\le C_\iota(1+h)^{-1}$. For $0<\kappa<1/2$, choose $1/r_3=\kappa+1/2$ and finite $r_1,r_2$ satisfying Hölder's relation. The first term is then bounded by $C_\kappa(1+h)^{-\kappa}\le C_\kappa64^\kappa(1+\Theta)^{2\kappa}T^{-\kappa}$.

∎

<a id="remark-7-4"></a>

#### Remark 7.4

The estimate is uniform over endpoints in the diffusive window specified above. The insertion event is increasing in $P$ and decreasing in $Q$, so monotonicity alone does not reduce the argument to equal endpoints.

<a id="sec-8"></a>

## 8 Disintegration at the selected maximizer

Fix a row $r$ with $q,p\geq1$. We use the representation from Section 4.1: $X=(X_1,\ldots,X_q)$ and $\widetilde X=(\widetilde X_1,\ldots,\widetilde X_p)$ are independent Charlier processes, independent also of $N$, and

$$
A=X_1-(q-1),\qquad \overline X_i(s)=\widetilde X_i((t-s)-),
\qquad B=\overline X_1-(p-1).
$$

Recall that $\tau$ is the first maximizer of $A+B$. We will describe the increments of the two interfaces around $\tau$. Since $\tau$ depends on the complete profiles, we use the Mecke formula to disintegrate at the jump selected by $\tau$.

<a id="definition-8-1"></a>

#### Definition 8.1 (Data at scale $T$)

For $T>0$ and $T<s<t-T$, let $d_T(s)$ consist of the following information:

**1.** the stopped and delayed trajectories $u\mapsto X_1(u\wedge(s-T))$ and $u\mapsto X_1(u\vee(s+T))$, $u\in[0,t]$, and the corresponding trajectories of $\overline X_1$, together with the four values

$$
X_1(s-),\quad X_1(s),\quad\overline X_1(s-),\quad\overline X_1(s);
$$

**2.** the complete trajectories of $X_2,\ldots,X_q$ and $\overline X_2,\ldots,\overline X_p$.

We write $\mathcal{D}_T(s)=\sigma(d_T(s))$.

The data take values in a product $\mathbb{D}$ of Skorokhod spaces and copies of $\mathbb{R}$. The map $(s,\omega)\mapsto d_T(s)(\omega)$ is jointly measurable. If $T'>T$, there is a measurable map $\psi_{T,T'}$ such that

$$
d_{T'}(s)=\psi_{T,T'}(s,d_T(s)).
$$

Thus the data at a larger scale are determined by the data at a smaller scale.

Define $P_\pm,Q_\pm$ as in (4.2)–(4.3), with $s$ in place of $\tau$, and set

$$
n_\pm=P_\pm(T),\qquad n'_\pm=Q_\pm(T).
$$

These are functions of $(s,d_T(s))$. For example, $n_-=A(s-)-A((s-T)-)$ counts the jumps of $X_1$ in $[s-T,s)$. Let

$$
V_- =\{X_1>X_2,\ \overline X_1>\overline X_2\text{ on }[s-T,s)\},
$$

and define $V_+$ in the same way on $[s,s+T]$. We omit a noncollision condition when its ensemble has only one line. On the selected data, the interfaces inside the window can be recovered from

$$
\begin{aligned}
X_1((s-v)-)&=X_1(s-)-P_-(v),&
\overline X_1((s-v)-)&=\overline X_1(s)+Q_-(v),\\
X_1(s+v)&=X_1(s)+Q_+(v),&
\overline X_1(s+v)&=\overline X_1(s)-P_+(v),
\end{aligned}
$$

for $0<v\leq T$. Consequently, once the data are fixed, $V_-$ concerns only $(P_-,Q_-)$ and $V_+$ only $(P_+,Q_+)$.

For $s\in(T,t-T)$ and $d\in\mathbb{D}$, define a probability kernel on the six increments by

$$
K_T(s,d)=\mu^T_{n_-,n'_-}(\,\cdot\mid V_-)\otimes\Pi_1
\otimes\mu^T_{n_+,n'_+}(\,\cdot\mid V_+)\otimes\Pi_1.
$$

The endpoints and avoidance events in this formula are those determined by $(s,d)$. We define the kernel arbitrarily when an ordered bridge or a conditional law in the formula is not defined. The proposition below shows that these exceptional choices do not affect its use at $\tau$.

<a id="proposition-8-2"></a>

#### Proposition 8.2 (Conditional law at the first maximizer)

Fix $T>0$. For every nonnegative measurable function $F$ of $(P_-,Q_-,N_-,P_+,Q_+,N_+)$ on $[0,T]$ and every nonnegative measurable $H$ on $(0,t)\times\mathbb{D}$,

$$
\begin{aligned}
&\mathbb{E}\big[F H(\tau,d_T(\tau));\ T<\tau<t-T\big]\\
&\qquad=\mathbb{E}\big[H(\tau,d_T(\tau))K_T(\tau,d_T(\tau))(F);\ T<\tau<t-T\big].
\end{aligned}\tag{8.1}
$$

In particular, conditional on $\tau$ and $d_T(\tau)$, the two bridge pairs are independent, with laws $\mu^T_{n_-,n'_-}(\cdot\mid V_-)$ and $\mu^T_{n_+,n'_+}(\cdot\mid V_+)$. The processes $N_-,N_+$ are independent rate-one Poisson processes, independent of both pairs.

*Proof.* Let $Z=(Z_1,\ldots,Z_q)$ be independent rate-one Poisson processes started at $(q-1,\ldots,0)$, and let $\tau_{\mathrm{col}}(Z)$ be their first collision time. By (4.7), the Vandermonde $\Delta$ is harmonic for the free process killed upon collision, and the free and transformed processes both have total jump rate $q$. Hence the law of $X$ on $[0,t]$ has density

$$
\frac{\Delta(Z(t))}{\Delta(Z(0))}\,
\mathbf{1}_{\{\tau_{\mathrm{col}}(Z)>t\}}
$$

with respect to the law of $Z$. Take an independent reference family $Z'$ for $\widetilde X$, and let $\omega(Z,Z')$ be the product of the two densities. In this proof, $\mathbb{E}_0$ denotes expectation under the law of $Z,Z',N$, all independent.

By Lemma 4.2, on $\{0<\tau<t\}$ the selected time is a jump of the prefix interface. Thus, for nonnegative measurable $\Phi$,

$$
\mathbb{E}[\Phi(\tau,X,\widetilde X,N);\ 0<\tau<t]
=\mathbb{E}_0\left[\omega(Z,Z')\sum_{s:\,\Delta Z_1(s)=1}
\mathbf{1}_{\{\tau(Z,Z')=s\}}\Phi(s,Z,Z',N)\right].
$$

Here $\tau(Z,Z')$ is computed from $A=Z_1-(q-1)$ and $B(s)=Z'_1((t-s)-)-(p-1)$. If $Z^s$ is obtained by adding a mark of $Z_1$ at $s$, the Mecke formula gives

$$
\begin{aligned}
&\mathbb{E}[\Phi(\tau,X,\widetilde X,N);\ 0<\tau<t]\\
&\quad=\int_0^t\mathbb{E}_0\left[\omega(Z^s,Z')
\mathbf{1}_{\{\tau(Z^s,Z')=s\}}\Phi(s,Z^s,Z',N)\right]ds.
\end{aligned}\tag{8.2}
$$

Fix now $s\in(T,t-T)$, and compute the data and increments from $(Z^s,Z',N)$. Conditional on $d_T(s)$ under the reference measure, the four interface increments are independent Poisson bridges. Indeed, the data specify their numbers of jumps in $[s-T,s)$ and $(s,s+T]$, whereas their jump times are independent uniform points in these intervals. Reading a bridge backwards gives another Poisson bridge. The processes $N_-,N_+$ remain independent rate-one Poisson processes.

It remains to identify the dependence of the weight $\omega(Z^s,Z')\mathbf{1}_{\{\tau(Z^s,Z')=s\}}$ on the increments inside the window. Both final Vandermonde factors are fixed by the data: the terminal value of $Z^s$ is known because $s+T<t$, and that of $Z'$ corresponds to $\overline X(0)$, which is known because $s-T>0$. All noncollision constraints outside the window, and all constraints involving only neighbors, are also determined by the data. The remaining noncollision constraints give $\mathbf{1}_{V_-}\mathbf{1}_{V_+}$.

Almost surely, the forced prefix jump at $s$ has size one and the suffix does not jump there. Therefore $s$ is the first maximizer precisely when

$$
A+B\leq A(s-)+B(s)\quad\text{on }[0,s),\qquad
A+B\leq A(s)+B(s)\quad\text{on }[s,t].
$$

Outside the window these inequalities are conditions on the data. Inside, they are exactly $Q_-\leq P_-$ and $Q_+\leq P_+$, as in (4.4). We can thus write

$$
\omega(Z^s,Z')\mathbf{1}_{\{\tau(Z^s,Z')=s\}}
=c(s,d_T(s))\,
\mathbf{1}_{\{P_-\geq Q_-\}}\mathbf{1}_{V_-}
\mathbf{1}_{\{P_+\geq Q_+\}}\mathbf{1}_{V_+},
$$

where $c\geq0$ is measurable.

Write $\mathbb{E}$ for expectation under the four independent bridges with the prescribed endpoints and the two independent rate-one Poisson processes, and set

$$
z_\pm=\mathbb{E}[\mathbf{1}_{\{P_\pm\geq Q_\pm\}}\mathbf{1}_{V_\pm}].
$$

The preceding factorization yields

$$
\mathbb{E}_0[\omega\mathbf{1}_{\{\tau=s\}}F H(s,d_T(s))\mid d_T(s)]
=cH z_-z_+K_T(s,d_T(s))(F).
$$

Replacing $F$ by the data-measurable quantity $K_T(s,d_T(s))(F)$ leaves this conditional expectation unchanged. Integrating over $s$ and applying (8.2) to both sides proves (8.1). The same calculation with $F=1$ shows that data for which either ordered bridge is undefined or $z_-z_+=0$ have zero mass under the selected-data law on $\{T<\tau<t-T\}$.

∎

<a id="remark-8-3"></a>

#### Remark 8.3

The global Vandermonde density can also be written as

$$
\frac{\Delta(x(s-T))}{\Delta(x(0))}
\frac{\Delta(x(s-))}{\Delta(x(s-T))}
\frac{\Delta(x(s))}{\Delta(x(s-))}
\frac{\Delta(x(s+T))}{\Delta(x(s))}
\frac{\Delta(x(t))}{\Delta(x(s+T))}.
$$

Every factor is determined by the data, including the middle factor, which is the rate of the selected jump. The rates of the neighbors' jumps, although individually dependent on the interface, are already included in this telescoping product. This is why conditioning on the complete neighbor trajectories introduces no additional density depending on the bridges inside the window.

<a id="corollary-8-4"></a>

#### Corollary 8.4

Let

$$
I_- =\{\mathcal{T}_{N_-}Q_-\leq P_-+1\text{ on }[0,T]\},\qquad
I_+ =\{\mathcal{T}_{N_+}Q_+\leq P_+\text{ on }[0,T]\},
$$

and write $\mu_\pm=\mu^T_{n_\pm,n'_\pm}$. For every nonnegative measurable $H$ on $(0,t)\times\mathbb{D}$,

$$
\begin{aligned}
&\mathbb{E}[\mathbf{1}_{\{\theta_r=0\}}H(\tau,d_T(\tau));\ T<\tau<t-T]\\
&\quad\leq\mathbb{E}\left[H(\tau,d_T(\tau))
\prod_{\pm}\frac{(\mu_\pm\otimes\Pi_1)(I_\pm)}{\mu_\pm(V_\pm)};
\ T<\tau<t-T\right].
\end{aligned}
$$

*Proof.* On $\{T<\tau<t-T\}$, Lemma 4.3 gives $\mathbf{1}_{\{\theta_r=0\}}\leq\mathbf{1}_{I_-\cap I_+}$. Apply Proposition 8.2 with $F=\mathbf{1}_{I_-\cap I_+}$ and use

$$
K_T(F)=\prod_\pm\frac{(\mu_\pm\otimes\Pi_1)(I_\pm\cap V_\pm)}{\mu_\pm(V_\pm)}
\leq\prod_\pm\frac{(\mu_\pm\otimes\Pi_1)(I_\pm)}{\mu_\pm(V_\pm)}.
$$

The denominators are positive almost surely under the selected-data law, by Proposition 8.2.

∎

<a id="sec-9"></a>

## 9 Good data and acceptance

We next give conditions under which the avoidance probabilities in Corollary 8.4 are bounded away from zero. Throughout this section $q,p\geq2$.

<a id="definition-9-1"></a>

#### Definition 9.1 (Good data at scale $T$)

Let $D\geq2$ be the constant in Lemma 9.2. For $T<s<t-T$, let $\varphi_T^A$ interpolate linearly between $(s-T,X_1((s-T)-))$ and $(s,X_1(s-))$ on $[s-T,s)$, and between $(s,X_1(s))$ and $(s+T,X_1(s+T))$ on $[s,s+T]$. Define $\varphi_T^B$ in the same way from $\overline X_1$. Set

$$
\begin{aligned}
\operatorname{Sep}_T(s)=\{&X_2(v)\leq\varphi_T^A(v)-3D\sqrt{T\Lambda},\\
&\overline X_2(v)\leq\varphi_T^B(v)-3D\sqrt{T\Lambda}
\text{ for every }v\in[s-T,s+T]\},
\end{aligned}
$$

$$
\operatorname{Inc}_T(s)=
\{|P_\pm(T)-T|\leq2D\sqrt{T\Lambda},\quad
|Q_\pm(T)-T|\leq2D\sqrt{T\Lambda}\}.
$$

Both events are measurable functions of $(s,d_T(s))$. The same is true of $\operatorname{Sep}_{T'}(s)$ and $\operatorname{Inc}_{T'}(s)$ whenever $T'>T$, by the nesting property in Definition 8.1.

<a id="lemma-9-2"></a>

#### Lemma 9.2 (Regularity of increments)

Let $s_0(\cdot)$ be as in Proposition 6.2. For a row $r$, let $\operatorname{Reg}=\operatorname{Reg}_r$ be the event that, for every $u\leq v$ with $v-u\leq\ell$,

$$
|A(v)-A(u)-(v-u)|\leq D\big(\sqrt{(v-u)\Lambda}+\Lambda\big)
\quad\text{if }[u,v]\subset[s_0(q),t],
$$

$$
|B(u)-B(v)-(v-u)|\leq D\big(\sqrt{(v-u)\Lambda}+\Lambda\big)
\quad\text{if }[u,v]\subset[0,t-s_0(p)],
$$

and the same inequalities hold with either endpoint value replaced by its left limit. There are universal constants $D\geq2$ and $C$ such that, if $\ell\geq K_*^2w$, then

$$
\mathbb{P}(\operatorname{Reg}^c)\leq C(kt)^{-30}.
$$

*Proof.* An optimal chain for $A(u)$ can be extended by the marks of the last prefix row in $(u,v]$. Similarly, a chain for $B(v)$ can be preceded by the marks of the first suffix row in $(u,v]$. Hence

$$
A(v)-A(u)\geq Y^{(q)}((u,v]),\qquad
B(u)-B(v)\geq Y^{(r+1)}((u,v]).
$$

For the upper bounds, Proposition 6.2 gives, outside an event of probability at most $(kt)^{-30}$,

$$
A(v)-A(u)\leq P_q((u,v]),\qquad
B(u)-B(v)\leq P_p^{\mathrm{right}}((u,v])
$$

in the respective time ranges. Both dominating processes have rate $1+\delta$, where $\delta=K_*\sqrt{w/\ell}$.

If $I$ has integer endpoints and length $h\leq\ell+2$, and $\xi$ is a Poisson process of rate $\rho\in\{1,1+\delta\}$, then

$$
\mathbb{P}(|\xi(I)-\rho h|>x)
\leq2\exp\left\{-\frac{x^2}{2(\rho h+x/3)}\right\}
\leq2e^{-cD\Lambda}
$$

for $x=\frac D4(\sqrt{h\Lambda}+\Lambda)$ and $D\geq1$. A union bound over the four processes and the at most $(t+3)^2$ integer-endpoint intervals shows that all these deviations hold simultaneously with probability at least $1-(kt)^{-30}$, after increasing $D$.

For arbitrary $u\leq v$, enlarge the interval for the upper bound and shrink it for the lower bound:

$$
P_q((u,v])\leq P_q((\lfloor u\rfloor,\lceil v\rceil]),\qquad
Y^{(q)}((u,v])\geq Y^{(q)}((\lceil u\rceil,\lfloor v\rfloor]).
$$

When $v-u<2$, use the trivial lower bound zero. The change in length is at most two. Moreover, for $v-u\leq\ell$,

$$
\delta(v-u)\leq K_*\sqrt{w}\sqrt{v-u}
=K_*\sqrt{C_0}\sqrt{(v-u)\Lambda}.
$$

These errors are absorbed by the stated bound. Left-limit versions follow by taking limits. At the lower endpoint $s_0(q)$, use the domination on $[s_0(q)/2,t]$ proved in Proposition 6.2; the suffix is treated in the same way.

∎

The event $\operatorname{Reg}$ depends only on $(A,B)$, so its probability is unchanged by the Charlier representation.

<a id="lemma-9-3"></a>

#### Lemma 9.3 (Acceptance)

Let $\Lambda_0=64D^2$. Suppose $\Lambda\geq\Lambda_0$ and $\Lambda^2\leq T\leq\ell$. For almost every selected datum $(s,d_T(s))$ under the law of $(\tau,d_T(\tau))$ on $\{T<\tau<t-T\}$, the event $\operatorname{Sep}_T(s)\cap\operatorname{Inc}_T(s)$ implies

$$
\mu^T_{n_-,n'_-}(V_-)\geq\tfrac12,
\qquad \mu^T_{n_+,n'_+}(V_+)\geq\tfrac12.
$$

*Proof.* Take $(\widetilde P,\widetilde Q)\sim\mu^T_{n_-,n'_-}$ and resample the left interfaces by

$$
X_1^{\mathrm{r}}((s-v)-)=X_1(s-)-\widetilde P(v),\qquad
\overline X_1^{\mathrm{r}}((s-v)-)=\overline X_1(s)+\widetilde Q(v).
$$

For selected data, $\overline X_1(s-)=\overline X_1(s)$ and $n_-\geq n'_-$ by Lemma 4.2. The linear interpolations satisfy

$$
\varphi_T^A(s-v)=X_1(s-)-n_-v/T,\qquad
\varphi_T^B(s-v)=\overline X_1(s)+n'_-v/T.
$$

On $\operatorname{Sep}_T(s)$, the two inequalities

$$
\sup_{v\leq T}|\widetilde P(v)-n_-v/T|\leq D\sqrt{T\Lambda},\qquad
\sup_{v\leq T}|\widetilde Q(v)-n'_-v/T|\leq D\sqrt{T\Lambda}
$$

therefore place each resampled interface at least $2D\sqrt{T\Lambda}$ above its neighbor, and imply $V_-$.

A Poisson bridge with $n$ jumps is the counting function of $n$ independent uniform points. By (E10),

$$
\mathbb{P}\left(\sup_{v\leq T}|\widetilde P(v)-nv/T|>x\right)
\leq2e^{-2x^2/n}
$$

before conditioning on the order. On $\operatorname{Inc}_T(s)$,

$$
n_\pm,n'_\pm\leq T+2D\sqrt{T\Lambda}\leq2T,
$$

since $T\geq\Lambda^2\geq64D^2\Lambda$. With $x=D\sqrt{T\Lambda}$, each bridge deviation thus has probability at most $2e^{-D^2\Lambda}$. By the ballot formula, conditioning on $\widetilde P\geq\widetilde Q$ multiplies probabilities by at most

$$
\frac{n+1}{n-n'+1}\leq n+1\leq3T.
$$

It follows that

$$
\mu^T_{n_-,n'_-}(V_-^c)\leq12T e^{-D^2\Lambda}
\leq12t(2kt)^{-4}\leq\tfrac12.
$$

For the right side, use $X_1^{\mathrm{r}}(s+v)=X_1(s)+\widetilde Q(v)$ and $\overline X_1^{\mathrm{r}}(s+v)=\overline X_1(s)-\widetilde P(v)$. The same calculation applies.

∎

<a id="proposition-9-4"></a>

#### Proposition 9.4 (Insertion on good data)

For every $0<\kappa<1/2$, there is a constant $C_\kappa$ with the following property. Suppose $\Lambda\geq\Lambda_0$ and $\Lambda^2\leq T\leq\ell$, and let $B_T\subset(T,t-T)\times\mathbb{D}$ be the measurable set corresponding to $\operatorname{Sep}_T(s)\cap\operatorname{Inc}_T(s)$. If $H\geq0$ is measurable and vanishes outside $B_T$, then

$$
\mathbb{E}[\mathbf{1}_{\{\theta_r=0\}}H(\tau,d_T(\tau))]
\leq C_\kappa\Lambda^{2\kappa}T^{-2\kappa}
\mathbb{E}[H(\tau,d_T(\tau))].
$$

*Proof.* By Corollary 8.4 and Lemma 9.3, it is enough to bound

$$
4(\mu^T_{n_-,n'_-}\otimes\Pi_1)(I_-)
(\mu^T_{n_+,n'_+}\otimes\Pi_1)(I_+).
$$

For selected data, $n_\pm\geq n'_\pm$. On $\operatorname{Inc}_T(s)$, both endpoint deviations are bounded by $\Theta\sqrt T$, where

$$
\Theta=2D\sqrt\Lambda\leq\sqrt T/4.
$$

Apply Proposition 7.3 with $\iota=1$ on the left and $\iota=0$ on the right. Each factor is at most

$$
C_\kappa(1+\Theta)^{2\kappa}T^{-\kappa}
\leq C_\kappa(3D)^{2\kappa}\Lambda^\kappa T^{-\kappa},
$$

which proves the claim.

∎

<a id="lemma-9-5"></a>

#### Lemma 9.5 (Failure of separation implies a small gap)

Let $\Lambda\leq T\leq\ell$ and $[s-T,s+T]\subset[s_0(q),t-s_0(p)]$. On $\operatorname{Reg}$, the event $\operatorname{Inc}_T(s)$ holds. If $\operatorname{Sep}_T(s)$ fails, there is a $v\in[s-T,s+T]$ such that

$$
X_1(v)-X_2(v)<8D\sqrt{T\Lambda}
\quad\text{or}\quad
\overline X_1(v)-\overline X_2(v)<8D\sqrt{T\Lambda}.
$$

*Proof.* For $v\in[s-T,s)$,

$$
\begin{aligned}
X_1(v)-\varphi_T^A(v)
&=X_1(v)-X_1((s-T)-)\\
&\quad-\frac{v-s+T}{T}\big[X_1(s-)-X_1((s-T)-)\big].
\end{aligned}
$$

On $\operatorname{Reg}$, each bracket differs from its interval length by at most $D(\sqrt{T\Lambda}+\Lambda)\leq2D\sqrt{T\Lambda}$. The linear terms cancel, giving

$$
|X_1(v)-\varphi_T^A(v)|\leq4D\sqrt{T\Lambda}.
$$

The same bound holds on $[s,s+T]$ and for the suffix interface. If, for example, $X_2(v)>\varphi_T^A(v)-3D\sqrt{T\Lambda}$, then $X_1(v)-X_2(v)<7D\sqrt{T\Lambda}$. This implies the stated bound. The endpoint increment bounds follow directly from $\operatorname{Reg}$ on the two intervals of length $T$.

∎

<a id="sec-10"></a>

## 10 Localization of the maximizer

Lemma 5.10 bounds the gap in a deterministic time window. To apply it around $\tau$, we first localize $\tau$ near the characteristic direction.

<a id="lemma-10-1"></a>

#### Lemma 10.1 (One-point lower bound)

There is a universal constant $C_{\mathrm{med}}$ such that, for $m\geq1$ and $s\geq m$, an integer median of $L(s,m)$ satisfies

$$
\operatorname{med}L(s,m)\geq s+2\sqrt{sm}-C_{\mathrm{med}}(\sqrt s+1).
$$

Moreover, for every $u\geq0$,

$$
\mathbb{P}\big(L(s,m)\leq\operatorname{med}L(s,m)-u\big)
\leq2\exp\left\{-\frac{u^2}{4\operatorname{med}L(s,m)}\right\}.
$$

*Proof.* Fix $m_1\geq1$. If $Y$ is Poisson with mean $s$, the one-sided Chebyshev inequality gives $\mathbb{P}(Y\leq s-\sqrt{2s})\leq1/3$. Thus, for $m\leq m_1$, comparison with one Poisson row yields

$$
\operatorname{med}L(s,m)\geq s-\sqrt{2s}
\geq s+2\sqrt{sm}-(2\sqrt{m_1}+2)(\sqrt s+1).
$$

If no uniform constant existed, we could choose $s_n\geq m_n$ with

$$
\operatorname{med}L(s_n,m_n)<s_n+2\sqrt{s_nm_n}-n(\sqrt{s_n}+1).
$$

The preceding bound forces $m_n\to\infty$. On the other hand, the scale in (E4) satisfies

$$
\widehat\sigma(s,m)\leq4^{1/3}\sqrt s\,m^{-1/6}\leq2\sqrt s
\qquad(s\geq m).
$$

The medians of the normalized variables in (3.1) would then tend to $-\infty$, contradicting their convergence in distribution. This proves the first assertion.

For the lower tail, regard the marks as a Poisson process $\eta$ on $[0,s]\times\{1,\ldots,m\}$, and put $M=\operatorname{med}L(s,m)\geq1$ and $A=\{\nu:L(\nu)\leq M-u\}$. If $L(\eta)\geq M$, choose a chain $C\subset\eta$ of cardinality $M$, and take $\alpha=\mathbf{1}_C/\sqrt M$. Then $\int\alpha^2\,d\eta=1$. For every $\nu\in A$, the set $C\cap\nu$ is a chain in $\nu$, so

$$
\int\alpha\,d(\eta\setminus\nu)=\frac{\#(C\setminus\nu)}{\sqrt M}
\geq\frac u{\sqrt M}.
$$

Consequently $\{L(\eta)\geq M\}\subset\{\eta\notin A^{s'}_\pi\}$ whenever $s'<u/\sqrt M$. By (E11),

$$
\mathbb{P}(\eta\in A)\mathbb{P}(\eta\notin A^{s'}_\pi)\leq e^{-(s')^2/4}.
$$

Use $\mathbb{P}(L\geq M)\geq1/2$ and let $s'\uparrow u/\sqrt M$.

∎

For $q,p\geq1$, write $n=q+p=k-1$ and $\ell_n=t/n\in[\ell,2\ell]$. Define

$$
f(s)=t+2\sqrt{qs}+2\sqrt{p(t-s)},\qquad
s_*=\frac{qt}{n}=q\ell_n.
$$

The function $f$ approximates $A+B$, and its maximum is $f(s_*)=t+2\sqrt{nt}$.

<a id="lemma-10-2"></a>

#### Lemma 10.2 (Quadratic deficit)

With $\alpha=q/n$ and $z=s/t$,

$$
f(s_*)-f(s)=\sqrt{nt}\left[(\sqrt\alpha-\sqrt z)^2+
(\sqrt{1-\alpha}-\sqrt{1-z})^2\right].
$$

If $|s-s_*|\leq\min(s_*,t-s_*)/2$, then

$$
f(s_*)-f(s)\geq\frac{(s-s_*)^2}{5\min(q,p)\ell_n^{3/2}}.
$$

For every $u\leq\min(s_*,t-s_*)/2$, the same lower bound with $u^2$ in the numerator holds whenever $|s-s_*|\geq u$.

*Proof.* The identity follows by expanding the squares. If $|s-s_*|\leq s_*/2$, then $z\leq3\alpha/2$, and

$$
(\sqrt\alpha-\sqrt z)^2
=\frac{(\alpha-z)^2}{(\sqrt\alpha+\sqrt z)^2}
\geq\frac{(\alpha-z)^2}{5\alpha},
$$

since $(1+\sqrt{3/2})^2<5$. Apply the same argument to $1-\alpha$ and $1-z$. Using

$$
\frac1{5\alpha}+\frac1{5(1-\alpha)}
\geq\frac1{5\min(\alpha,1-\alpha)},
$$

and $\alpha-z=(s_*-s)/t$, we obtain

$$
f(s_*)-f(s)\geq
\frac{\sqrt{nt}(s-s_*)^2}{5t^2\min(q,p)/n}
=\frac{(s-s_*)^2}{5\min(q,p)\ell_n^{3/2}}.
$$

The last assertion follows from concavity: the deficit increases as one moves away from $s_*$ on either side.

∎

<a id="lemma-10-3"></a>

#### Lemma 10.3 (Localization)

There are universal constants $C_R,C_u,C$ such that, whenever

$$
\min(q,p)\geq R_0:=C_R\sqrt k\,\Lambda,
$$

all maximizers of $A+B$ belong, with probability at least $1-C(kt)^{-30}$, to

$$
W_r=[s_*-u_r,s_*+u_r],\qquad
u_r=C_u\sqrt{\min(q,p)}\,\ell_n^{3/4}t^{1/4}\Lambda^{1/2}
=C_u\sqrt{\min(q,p)}\,\ell_n n^{1/4}\Lambda^{1/2}.
$$

Moreover,

$$
u_r<\tfrac12\min(s_*,t-s_*),\qquad
[s_*-u_r-\ell,s_*+u_r+\ell]\subset[s_0(q),t-s_0(p)].
$$

*Proof.* Let $E=C_E\sqrt t\,\Lambda$, with $C_E$ sufficiently large. By Lemma 5.4, applied to both profiles, with probability at least $1-2(kt)^{-30}$,

$$
A(s)+B(s)\leq f(s)+E\qquad(0\leq s\leq t).
$$

At $s_*$, we have $s_*=q\ell_n\geq q$ and $t-s_*=p\ell_n\geq p$. Corollary 5.3(a) and Markov's inequality bound the medians of $A(s_*)$ and $B(s_*)$ by $6t$. Lemma 10.1, with deviations of size $C\sqrt{t\Lambda}$, therefore gives

$$
A(s_*)+B(s_*)\geq f(s_*)-2C_{\mathrm{med}}(\sqrt t+1)-2C\sqrt{t\Lambda}
\geq f(s_*)-E
$$

outside an event of probability at most $(kt)^{-30}$, after choosing $C$ and then $C_E$ large enough.

On the intersection of these events, every maximizer $s'$ satisfies

$$
f(s_*)-f(s')
\leq[A(s_*)+B(s_*)+E]-[A(s')+B(s')-E]
\leq2E.
$$

Choose

$$
u_r=\sqrt{10E\min(q,p)\ell_n^{3/2}},
$$

which has the stated form with $C_u=\sqrt{10C_E}$. If $u_r<\min(s_*,t-s_*)/2$ and $|s'-s_*|>u_r$, choose

$$
u'\in\big(u_r,\min\{|s'-s_*|,\min(s_*,t-s_*)/2\}\big].
$$

Lemma 10.2 gives $f(s_*)-f(s')>2E$, a contradiction.

The required inequality for $u_r$ is equivalent to

$$
\min(q,p)>40E\ell_n^{-1/2}=40C_E\sqrt n\,\Lambda,
$$

which follows from the hypothesis if $C_R>40C_E$. Finally,

$$
s_*-u_r-\ell\geq q\ell_n/2-\ell\geq q\ell/8=s_0(q)
$$

for $q\geq R_0\geq3$. The right endpoint is handled symmetrically.

∎

<a id="remark-10-4"></a>

#### Remark 10.4

The width $u_r$ is larger than the KPZ localization scale, of order $\min(q,p)^{2/3}\ell$. The weaker estimate is sufficient here because Section 11 uses only the sum over rows of $u_r/(\min(q,p)\ell^{3/2})$.

<a id="sec-11"></a>

## 11 The dyadic scheme and deletion control

Fix the constants $D,\Lambda_0,C_R,C_u$ from the preceding sections, and let $0<\kappa<1/2$ and $0<\gamma<1/4$. Set

$$
T_j=2^j\Lambda^2\quad(j=0,\ldots,J),\qquad
J=\max\{j:T_j\leq\ell^{1-\gamma}\},\qquad
d_j=\left\lceil8D\sqrt{T_j\Lambda}\right\rceil.
$$

For $\min(q,p)\geq R_0$, write

$$
\operatorname{Loc}_r=\{\tau\in W_r\},\qquad
\operatorname{Sep}_j=\operatorname{Sep}_{T_j}(\tau),\qquad
\operatorname{Inc}_j=\operatorname{Inc}_{T_j}(\tau).
$$

We apply the insertion estimate at the largest scale at which the data are good. Failure of separation at the next scale forces a small gap in a deterministic window. Since the next-scale event is measurable with respect to the current data, its probability multiplies the conditional insertion bound.

<a id="proposition-11-1"></a>

#### Proposition 11.1 (Localized dyadic estimate)

There is a universal constant $C_d$ such that, if $\ell^\gamma\geq C_d\Lambda^2$, then, for every row with $\min(q,p)\geq R_0$,

$$
\begin{aligned}
\mathbb{P}(\theta_r=0,\operatorname{Loc}_r)
\leq C_\kappa\bigg[&\Lambda^3
(u_rT_J^{1-2\kappa}+T_J^{2-2\kappa})
\left(\frac1q+\frac1p\right)\ell^{-3/2}
+\Lambda^{2\kappa}T_J^{-2\kappa}\bigg]\\
&+C(kt)^{-30}\log\ell.
\end{aligned}
$$

The constants are independent of $q,p,k,t$ and $r$.

*Proof.* The hypothesis, with $C_d$ large, implies $J\geq0$, $\ell\geq K_*^2w$ and $\Lambda\geq\Lambda_0$. For the last assertion, note that $\ell\leq t\leq e^\Lambda/4$ and $\gamma<1/4$, so $e^{\Lambda/4}\geq\ell^\gamma\geq C_d$. By Lemma 10.3,

$$
[\tau-T_j,\tau+T_j]\subset[s_0(q),t-s_0(p)],\qquad
T_j<\tau<t-T_j
$$

on $\operatorname{Loc}_r$, for every $j\leq J$.

On $\operatorname{Reg}\cap\operatorname{Loc}_r$, all events $\operatorname{Inc}_j$ hold by Lemma 9.5. If $\operatorname{Sep}_0$ also holds, either $\operatorname{Sep}_J$ holds or there is a $j<J$ with $\operatorname{Sep}_j\cap\operatorname{Sep}_{j+1}^c$. Define

$$
E_j=\operatorname{Loc}_r\cap\operatorname{Sep}_j
\cap\operatorname{Sep}_{j+1}^c\cap\operatorname{Inc}_j.
$$

Then

$$
\begin{aligned}
\{\theta_r=0\}\cap\operatorname{Loc}_r
\subset{}&\operatorname{Reg}^c
\cup(\operatorname{Loc}_r\cap\operatorname{Reg}\cap\operatorname{Sep}_0^c)\\
&\cup\bigcup_{j<J}(\{\theta_r=0\}\cap E_j)\\
&\cup(\{\theta_r=0\}\cap\operatorname{Loc}_r
\cap\operatorname{Sep}_J\cap\operatorname{Inc}_J).
\end{aligned}
$$

Because $W_r$ is deterministic and the data are nested, $\mathbf{1}_{E_j}=H_j(\tau,d_{T_j}(\tau))$ for a measurable $H_j$ supported on the good-data set at scale $T_j$. Proposition 9.4 gives

$$
\mathbb{P}(\theta_r=0,E_j)
\leq C_\kappa\Lambda^{2\kappa}T_j^{-2\kappa}\mathbb{P}(E_j)
\leq C_\kappa\Lambda^{2\kappa}T_j^{-2\kappa}
\mathbb{P}(\operatorname{Loc}_r\cap\operatorname{Sep}_{j+1}^c).
$$

Likewise, the contribution at scale $J$ is at most $C_\kappa\Lambda^{2\kappa}T_J^{-2\kappa}$. Notice that $\operatorname{Reg}$ was not included in $E_j$; it is needed only to estimate the probability of bad data.

Fix $0\leq j\leq J$. On $\operatorname{Reg}\cap\operatorname{Loc}_r\cap\operatorname{Sep}_j^c$, Lemma 9.5 gives a gap smaller than $d_j$ in one of the two ensembles at some time in

$$
[\omega_0,\omega_1]=[s_*-u_r-T_j,s_*+u_r+T_j].
$$

For the prefix,

$$
\omega_0\geq q\ell_n/2-\ell\geq q\ell/4\geq q.
$$

Moreover, after increasing $C_d$,

$$
d_j\leq9D\sqrt{\ell^{1-\gamma}\Lambda}
\leq\frac c2\sqrt\ell
\leq c\sqrt{\omega_0}\,q^{-1/6},
$$

where $c$ is the constant from Lemma 5.10. Since $d_j^2\leq CT_j\Lambda$ and $d_j^3\leq CT_j^2\Lambda$, that lemma gives

$$
\begin{aligned}
\mathbb{P}\big(\exists v\in[\omega_0,\omega_1]:\Gamma(X(v))\leq d_j\big)
&\leq C\frac{[d_j^3+d_j^2(2u_r+2T_j)]\sqrt q}{(q\ell/4)^{3/2}}
+Cte^{-cq\ell/4}\\
&\leq C\frac{T_j\Lambda(u_r+T_j)}{q\ell^{3/2}}+Cte^{-c\ell}.
\end{aligned}
$$

For the suffix, reverse time and use $t-s_*-u_r-T_j\geq p\ell/4$. We obtain

$$
\mathbb{P}(\operatorname{Loc}_r\cap\operatorname{Reg}\cap\operatorname{Sep}_j^c)
\leq CT_j\Lambda(u_r+T_j)
\left(\frac1q+\frac1p\right)\ell^{-3/2}+Cte^{-c\ell}.
\tag{11.1}
$$

Use (11.1) at scale $j+1$ and add $\mathbb{P}(\operatorname{Reg}^c)$ to bound $\mathbb{P}(\operatorname{Loc}_r\cap\operatorname{Sep}_{j+1}^c)$. Since $T_{j+1}=2T_j$,

$$
\begin{aligned}
\sum_{j<J}T_j^{-2\kappa}T_{j+1}(u_r+T_{j+1})
&=2u_r\sum_{j<J}T_j^{1-2\kappa}
+4\sum_{j<J}T_j^{2-2\kappa}\\
&\leq C_\kappa(u_rT_J^{1-2\kappa}+T_J^{2-2\kappa}).
\end{aligned}
$$

The contribution from $\operatorname{Sep}_0^c$ is at most

$$
C\Lambda^3(u_r+\Lambda^2)
\left(\frac1q+\frac1p\right)\ell^{-3/2}+Cte^{-c\ell},
$$

and is absorbed into the first term of the claimed bound because $T_J\geq\Lambda^2$. Finally, $\Lambda^{2\kappa}T_j^{-2\kappa}\leq1$, and there are at most $C\log\ell$ scales. The hypothesis implies $te^{-c\ell}\leq(kt)^{-30}$ for sufficiently large $C_d$. Lemma 9.2 therefore bounds the total error by $C(kt)^{-30}\log\ell$.

∎

<a id="remark-11-2"></a>

#### Remark 11.2 (Balance of scales)

At scale $T_j$, failure of separation costs approximately $T_j\Lambda(u_r+T_j)\ell^{-3/2}/\min(q,p)$, whereas insertion costs approximately $T_j^{-1}$. The powers of $T_j$ cancel in the term involving $u_r$. The remaining contribution from the largest scale is approximately $\ell^{-1}$ and leads to the threshold $9/13$. With the weaker insertion condition of Remark 4.4, the available exponent would be only $\kappa<1/4$; the corresponding row sum would contain a term of order $k^{3/4}$ without decay in $\ell$.

*Proof of Theorem 3.1.* Fix $\varepsilon\in(0,1/2)$ and choose

$$
1-2\kappa=\varepsilon/2,\qquad \gamma=\varepsilon/2.
$$

First suppose $\ell^\gamma\geq C_d\Lambda^2$. Since $\ell^{1-\gamma}/2<T_J\leq\ell^{1-\gamma}$,

$$
T_J^{1-2\kappa}\leq\ell^{\varepsilon/2},\qquad
T_J^{2-2\kappa}\leq\ell^{(1-\varepsilon/2)(1+\varepsilon/2)}\leq\ell,
$$

and

$$
\Lambda^{2\kappa}T_J^{-2\kappa}
\leq2\Lambda\ell^{-(1-\varepsilon/2)^2}
\leq2\Lambda\ell^{-1+\varepsilon}.
$$

Also,

$$
\frac1q+\frac1p\leq\frac2{\min(q,p)},\qquad
u_r\leq2C_u\sqrt{\min(q,p)}\,\ell k^{1/4}\Lambda^{1/2}.
$$

Proposition 11.1 therefore gives, for $\min(q,p)\geq R_0$,

$$
\begin{aligned}
\mathbb{P}(\theta_r=0,\operatorname{Loc}_r)
\leq C_\varepsilon\bigg[
&\frac{\Lambda^{7/2}k^{1/4}\ell^{-1/2+\varepsilon/2}}{\sqrt{\min(q,p)}}
+\frac{\Lambda^3\ell^{-1/2}}{\min(q,p)}
+\Lambda\ell^{-1+\varepsilon}\bigg]
+C(kt)^{-30}\log\ell.
\end{aligned}
$$

Each value of $\min(q,p)$ occurs for at most two rows, and hence

$$
\sum_r\min(q,p)^{-1/2}\leq4\sqrt k,\qquad
\sum_r\min(q,p)^{-1}\leq2(1+\log k)\leq4\Lambda.
$$

For the at most $2R_0+2$ rows with $\min(q,p)<R_0$, including $r=1$, use $\mathbb{P}(\theta_r=0)\leq1$. For every other row, Lemma 10.3 contributes at most $C(kt)^{-30}$ outside $\operatorname{Loc}_r$. Since $(\theta_r,\operatorname{Loc}_r)$ has the same law in the Poisson-row and Charlier representations, summing yields

$$
\mathbb{E} N_0\leq2R_0+2+C_\varepsilon\left[
\Lambda^{7/2}k^{3/4}\ell^{-1/2+\varepsilon/2}
+\Lambda^4\ell^{-1/2}+\Lambda k\ell^{-1+\varepsilon}\right]+C.
$$

This is the required estimate with $B_\varepsilon\geq4$, since $R_0=C_R\sqrt k\,\Lambda$.

If $\ell^\gamma<C_d\Lambda^2$, then $\ell^{1-\varepsilon}\leq\ell<(C_d\Lambda^2)^{2/\varepsilon}$. The trivial estimate

$$
\mathbb{E} N_0\leq k\leq C_d^{2/\varepsilon}\Lambda^{4/\varepsilon}
k\ell^{-1+\varepsilon}
$$

proves the claim after taking $B_\varepsilon\geq4/\varepsilon$.

∎

<a id="sec-12"></a>

## 12 Path repair and the flat comparison

Throughout this section we use the reversed representation of Section 2. Thus $Y^{(1)},\ldots,Y^{(k)}$ are independent rate-one Poisson rows on $[0,t]$, $L=L(t,k)$, and $h_F^\circ$ is the maximum over admissible paths. Recall that $0\le L-h_F^\circ$. We fix a measurable geodesic $v$ for $L$.

<a id="sec-12-1"></a>

### 12.1 Regularity and the repair construction

Let $G_w$ be the event that every gap between successive marks in each row, including the gaps truncated at $0$ and $t$, has length at most $w$, and that

$$
Y^{(r)}((a,b])\le C_{\mathrm{sc}}(b-a+w),\qquad
0\le a\le b\le t,\quad 1\le r\le k.\tag{12.1}
$$

<a id="lemma-12-1"></a>

#### Lemma 12.1

Let $C_{\mathrm{sc}}=2e^2$. There is a universal constant $C_0\ge1$ such that, with $w=C_0\Lambda$, we have $\mathbb{P}(G_w^c)\le(kt)^{-30}$.

*Proof.* A gap longer than $w$ contains an interval $[iw/2,(i+1)w/2)\subset[0,t]$ with no marks. A union bound over rows and these intervals bounds its probability by $k(2t+1)(2kt)^{-C_0/2}$.

For integer endpoints $a<b$, the Poisson Chernoff bound gives

$$
\mathbb{P}\{\operatorname{Poisson}(\lambda)\ge x\}
\le(e\lambda/x)^x e^{-\lambda}\le e^{-x},\qquad x\ge e^2\lambda.
$$

Take $\lambda=b-a$ and $x=e^2(\lambda+w)$, and sum over at most $k(t+2)^2$ choices. Rounding arbitrary endpoints outwards adds at most two to the interval length. Since $2\le w$ once $C_0$ is large, this gives (12.1) with $C_{\mathrm{sc}}=2e^2$. Increasing $C_0$ proves the result.

∎

Fix these constants. Starting with $u_0=0$, construct $u_r$ for $r<k$ as follows. If $u_{r-1}=t$, set $u_r=t$. Otherwise let $\widehat v_r=\max((Y^{(r)}\cap[0,v_r])\cup\{0\})$ and put

$$
u_r=\begin{cases}
\widehat v_r,&\widehat v_r>u_{r-1},\\
\inf\{s>\max(u_{r-1},v_r):s\in Y^{(r)}\}\wedge t,
&\widehat v_r\le u_{r-1}.
\end{cases}\tag{12.2}
$$

Finally, set $u_k=t$. By construction, $u$ is admissible. Call a row $r<k$ *bad* if $u_r>v_r$, and good otherwise. Let $[a_j,b_j]$ be the maximal runs of bad rows, and write $e_j=b_j-a_j+1$.

<a id="lemma-12-2"></a>

#### Lemma 12.2 (Loss and lag of the repair)

On $G_w$,

$$
0\le L-h_F^\circ\le L-W(u)\le3C_{\mathrm{sc}}w\sum_j e_j^2.\tag{12.3}
$$

The first row of every run satisfies $\theta_{a_j}=0$. Moreover, if $[a,a+d-1]$ consists of the first $d$ rows of a run, then

$$
\Delta_{[a,a+d-1]}\le C_{\mathrm{sc}}w\frac{d(d+1)}2.\tag{12.4}
$$

*Proof.* At the start $a$ of a run we have $u_{a-1}\le v_{a-1}$, with the same interpretation when $a=1$. Since $a$ is bad, $\widehat v_a\le u_{a-1}\le v_{a-1}$. Hence there are no row-$a$ marks in $(v_{a-1},v_a]$. The geodesic avoids row $a$, so $\theta_a=0$.

For a run $[a,b]$, we claim that

$$
0<u_{a+i-1}-v_{a+i-1}\le iw,
\qquad 1\le i\le b-a+1.\tag{12.5}
$$

Indeed, if $u_{r-1}<t$, the second branch in (12.2) waits at most $w$, and

$$
u_r-v_r\le(u_{r-1}-v_r)_++w
\le(u_{r-1}-v_{r-1})_++w.
$$

If $u_{r-1}=t$, then $u_r-v_r\le u_{r-1}-v_{r-1}$. Induction proves (12.5).

For a bad row $r=a+i-1$, every row-$r$ mark before $v_r$ lies at or before $u_{r-1}$. Thus the geodesic collects no marks when $i=1$, and at most $C_{\mathrm{sc}}iw$ when $i\ge2$, by (12.1) and (12.5). Deleting its marks in the first $d$ rows of the run leaves a chain in the reduced system. Summing these bounds gives (12.4).

It remains to account for the loss in the repaired path. Write

$$
L-W(u)=\sum_{r=1}^k\epsilon_r,
\qquad
\epsilon_r=Y^{(r)}((v_{r-1},v_r])-Y^{(r)}((u_{r-1},u_r]).
$$

If neither $r$ nor its predecessor is bad, then $\epsilon_r\le0$: the repair arrives no later than $v$, and either leaves at the last mark before $v_r$ or both paths end at $t$. A bad row in position $i$ of a run contributes at most $C_{\mathrm{sc}}iw$. The first good row after a run of length $e$ loses only marks before its delayed arrival, so its contribution is at most $C_{\mathrm{sc}}(e+1)w$. This also covers the final row $k$. The loss assigned to one run and its successor is therefore at most

$$
C_{\mathrm{sc}}w\left(\sum_{i=1}^e i+e+1\right)
=C_{\mathrm{sc}}w\frac{(e+1)(e+2)}2
\le3C_{\mathrm{sc}}we^2.
$$

Sum over the runs and use $W(u)\le h_F^\circ\le L$.

∎

In particular, if all runs have length less than a fixed integer $c_*$, their distinct starting rows are counted by $N_0$, and

$$
L-h_F^\circ\le L-W(u)\le3C_{\mathrm{sc}}c_*^2wN_0
\qquad\text{on }G_w.\tag{12.6}
$$

![LPP geodesic and repaired admissible path](figuras/M_figura_2.png)

**Figure 2.** Repairing a Poisson LPP geodesic into an admissible path. The repair leaves a row at its last available mark before the geodesic cut, or waits for the next mark if it has arrived too late. Consecutive bad rows form the runs controlled in Lemma 12.2.

<a id="sec-12-2"></a>

### 12.2 Inserting several rows into the same environment

Let $R$ be a block of $c_*$ rows, with $q$ rows before it and $p$ after it, so that $q+p=k-c_*$. Denote the outer profiles by $A$ and $B$, and set $M_R=\max_s(A(s)+B(s))=L^{(-R)}$. For a rate-one Poisson row $N$ independent of this outer environment, define

$$
\Xi(N)=\max_{0\le x\le y\le t}
\{A(x)+N((x,y])+B(y)\}-M_R.
$$

Let

$$
p_R(\eta)=\mathbb{P}\{\Xi(N)\le\eta\mid\text{outer environment}\}.
$$

The full system can use any one of the rows of $R$. Hence, if these rows are $N_1,\ldots,N_{c_*}$, then $\Delta_R\ge\max_i\Xi(N_i)$. Conditional independence gives

$$
\mathbb{P}\{\Delta_R\le\eta\}\le\mathbb{E}[p_R(\eta)^{c_*}].\tag{12.7}
$$

For any maximizer $\tau'$ of $A+B$, evaluating the insertion formula on intervals ending or starting at $\tau'$ shows that $\Xi(N)\le\eta$ implies

$$
\begin{aligned}
N((x,\tau'])&\le A(\tau')-A(x)+\eta,
&&0\le x\le\tau',\\
N((\tau',y])&\le B(\tau')-B(y)+\eta,
&&\tau'\le y\le t.
\end{aligned}\tag{12.8}
$$

<a id="sec-12-3"></a>

### 12.3 A leader and several followers

We shall combine (12.8) with stationary domination. The following estimate is useful because its exponent tends to infinity with the number of followers. Recall that $b_d=\log d/(4\log3)$.

<a id="lemma-12-3"></a>

#### Lemma 12.3

Let $d\ge2$.

**(a)** If $B=(B_0,\ldots,B_{d-1})$ is a standard Brownian motion in $\mathbb{R}^d$, then, for $U\ge0$ and $H>0$,

$$
\mathbb{P}\{U+B_0(s)\ge B_i(s),\ i<d,\ 0\le s\le H\}
\le C_d(U+1)^{2b_d}(1+H)^{-b_d}.
$$

Here and below the follower indices are $1\le i<d$.

**(b)** Let $P_\rho,N_1,\ldots,N_{d-1}$ be independent Poisson processes of rates $\rho=1+\delta,1,\ldots,1$. If $b<b_d$, $0<\delta\le1$, $H\ge1$, and $\delta^2H\le2$, then

$$
\mathbb{P}\{N_i(s)\le P_\rho(s)+U,\ i<d,\ 0\le s\le H\}
\le C_{d,b}\bigl(U+\log(H+2)+1\bigr)^{2b_d}H^{-b}
$$

for every $U\ge0$.

*Proof.* For (a), monotonicity in $U$ and Brownian scaling reduce the proof to head start one and horizon $H'=H/U^2\ge1$, with $U\ge1$. Indeed, $(1+H/U^2)^{-b_d}\le U^{2b_d}(1+H)^{-b_d}$. Let $K_d=\{x\in\mathbb{R}^d:x_0>x_i,\ 1\le i<d\}$. The Lamperti transform

$$
X(v)=e^{-v/2}(e_0+B(e^v)),\qquad v\ge0,
$$

is an Ornstein–Uhlenbeck process with invariant standard Gaussian law $\mu$ and correlation $e^{-h/2}$ at time $h$. Its initial law has density $\varrho_0(x)=e^{x_0-1/2}$ with respect to $\mu$, and $\|\varrho_0\|_2=e^{1/2}$. Since $K_d$ is a cone, the survival event implies $X(jh)\in\overline K_d$ for $j=0,\ldots,n$, where $h=\log3$ and $n=\lfloor\log H'/h\rfloor$.

Let $M$ denote multiplication by $\mathbf{1}_{K_d}$. By symmetry, $\mu(K_d)=1/d$. Hypercontractivity (E8) and Hölder's inequality yield

$$
\|MP_hMf\|_2\le\|\mathbf{1}_{K_d}\|_4\|P_h(\mathbf{1}_{K_d}f)\|_4
\le d^{-1/4}\|f\|_2.
$$

Consequently,

$$
\mathbb{P}\{X(jh)\in\overline K_d,\ j\le n\}
=\langle\varrho_0,(MP_hM)^n\mathbf{1}_{K_d}\rangle_\mu
\le e^{1/2}d^{-n/4}d^{-1/2}\le C_d(H')^{-b_d},
$$

which proves (a).

For (b), first take all rates equal to one. Couple the $d$ processes to Brownian motions using Lemma 3.4(a), with horizon $\max\{H,2\}$. Apart from an event of probability $C_{D'}(dH)^{-D'}$, their centered paths differ by at most $C_{D'}\log(2dH)$. Part (a) then gives the upper bound

$$
C_{d,D'}(U+\log(H+2)+1)^{2b_d}H^{-b_d}
+C_{D'}(dH)^{-D'}.
$$

To increase the leader's rate, use the density $R=e^{-\delta H}(1+\delta)^{P(H)}$. For every fixed $r>1$,

$$
\mathbb{E}_1R^r
=\exp\{H((1+\delta)^r-1-r\delta)\}\le C_r,
$$

because $\delta^2H\le2$. Hölder's inequality bounds the desired probability by $C_r$ times the equal-rate probability to the power $1-1/r$. Choose $r$ so that $b_d(1-1/r)\ge b$, and then choose $D'$ so that $D'(1-1/r)\ge b$.

∎

<a id="sec-12-4"></a>

### 12.4 The block estimate

<a id="proposition-12-4"></a>

#### Proposition 12.4 (Block estimate)

Fix $c_*\ge1$ and $b<b_{c_*+1}$, and set $A_*=2b_{c_*+1}$. There is a constant $C_{\mathrm{bl}}$, depending on $c_*$ and $b$, such that, if $\ell\ge C_{\mathrm{bl}}K_*^2w$, then every block $R$ of $c_*$ consecutive rows satisfies

$$
\mathbb{E}[p_R(\eta)^{c_*}]
\le2(kt)^{-30}+C_{\mathrm{bl}}t(\eta+w+1)^{A_*}(w/\ell)^b,
\qquad\eta\ge0.\tag{12.9}
$$

In particular, for each fixed $K'$,

$$
\mathbb{P}\{\Delta_R\le K'w\}
\le2(kt)^{-30}+C_{K'}t w^{A_*+b}\ell^{-b}.
$$

*Proof.* Put $\delta=K_*\sqrt{w/\ell}$ and $H=\lfloor\delta^{-2}\rfloor$. Taking $C_{\mathrm{bl}}$ large ensures

$$
\frac{\ell}{2K_*^2w}\le H\le\frac{\ell}{K_*^2w},
\qquad \delta^2H\le1.
$$

Conditional independence of the inserted rows gives

$$
\mathbb{E}[p_R(\eta)^{c_*}]=\mathbb{P}\{\Xi(N_i)\le\eta\text{ for every }1\le i\le c_*\}.
$$

Use Proposition 6.2 for the two outer profiles. Outside an event of probability $2(kt)^{-30}$, its domination holds and all unit increments of the relevant Poisson leaders are at most $C_1w$. The latter assertion follows from a Chernoff bound and a union bound over at most $2(k+1)(t+3)$ increments.

Let $\tau'$ be the first maximizer of $A+B$. At least one of

$$
\tau'\ge s_0(q)+H+2,
\qquad
t-\tau'\ge s_0(p)+H+2
$$

holds, since $s_0(q)+s_0(p)+2H+4\le t/8+\ell/8+4<t$. In the first case set $j=\lfloor\tau'\rfloor$. For $0\le s\le H$, (12.8) and stationary domination give, for each inserted row,

$$
\begin{aligned}
N_i((j-s,j])
&\le N_i((j-s,\tau'])\\
&\le A(\tau')-A(j-s)+\eta\\
&\le P_q((j-s,j])+\eta+C_1w.
\end{aligned}
$$

In the second case, take $j=\lceil\tau'\rceil$ and obtain

$$
N_i((j,j+s])\le P_p^{\mathrm{right}}((j,j+s])+\eta+C_1w,
\qquad0\le s\le H.
$$

We now take a union over deterministic integer $j$, using only intervals $[j-H,j]$ or $[j,j+H]$ contained in $[0,t]$. This is the point at which the selection of $\tau'$ is handled: we do not condition on its location or on the domination event. For each such $j$, the leader is a Poisson process of rate $1+\delta$, independent of the inserted rows. Lemma 12.3(b), read backwards in the first case and forwards in the second, therefore applies with $d=c_*+1$ and $U=\eta+C_1w$. Backward counts may be replaced by their right-continuous versions without changing the inequalities.

There are at most $2(t+3)$ grid events. Since $\log(H+2)\le Cw$ and $H^{-b}\le(2K_*^2)^b(w/\ell)^b$, their union has the bound in (12.9). If $q=0$ or $p=0$, dominate the zero profile by an independent Poisson process. Finally, use (12.7).

∎

<a id="corollary-12-5"></a>

#### Corollary 12.5

Under the assumptions of Proposition 12.4,

$$
\mathbb{P}\{G_w,\ \max_j e_j\ge c_*\}
\le2k(kt)^{-30}+Cktw^{A_*+b}\ell^{-b}.
$$

*Proof.* On $G_w$, the first $c_*$ rows of any run of length at least $c_*$ form a block $R$ for which $\Delta_R\le C_{\mathrm{sc}}wc_*(c_*+1)/2$, by (12.4). Apply Proposition 12.4 and sum over the at most $k$ possible blocks.

∎

<a id="sec-12-5"></a>

### 12.5 Proof of Theorem 3.2

Let $\mathcal{A}=G_w\cap\{\max_j e_j<c_*\}$. Lemma 12.1 and Corollary 12.5 give $\mathbb{P}(\mathcal{A}^c)\le\varepsilon_{t,k}$ when $\ell\ge C\Lambda$. By (12.6) and Theorem 3.1,

$$
\mathbb{E}[(L-h_F^\circ)\mathbf{1}_{\mathcal{A}}]
\le3C_{\mathrm{sc}}c_*^2w\mathbb{E} N_0.
$$

Thus, for $x>0$,

$$
\mathbb{P}\{L-h_F^\circ>x\}
\le\varepsilon_{t,k}
+\frac{3C_{\mathrm{sc}}c_*^2C_0C_\varepsilon}{x}
R_\varepsilon(t,k)\Lambda^{B_\varepsilon+1}.
$$

Absorb the fixed factors and the additional logarithm into the constants of Theorem 3.2. Identity (2.17) transfers the bound to the graphical coupling, because $Y^{t,k}$ has the law of independent Poisson rows.

<a id="sec-13"></a>

## 13 Comparison of initial conditions for all $a<1$

For an admissible path $u$ and $s\in(0,t]$, write $\rho_u(s)=r$ when $u_{r-1}<s\le u_r$, and let $\lambda_u(s)=k-\rho_u(s)$ be its lag. We shall show that an optimal flat path has small lag shortly before $t$. It can then be joined to row $k$ at a small cost.

<a id="sec-13-1"></a>

### 13.1 Joining the path to the last row

<a id="lemma-13-1"></a>

#### Lemma 13.1 (Joining with a staircase)

Suppose $t\ge(k+2)w$, and let $u$ attain $h_F^\circ$. Define

$$
m^*=\min\{m\in\{0,\ldots,k\}:
\lambda_u(t-(m+1)w)\le m\}.
$$

On $G_w$, simultaneously for every $G\in\mathcal{I}$,

$$
0\le h_F^\circ-h_G^\circ\le h_F^\circ-h_S^\circ
\le2C_{\mathrm{sc}}(m^*+1)w.
$$

*Proof.* The defining set contains $m=k$. Put $m=m^*$, $t_m=t-(m+1)w$ and $r_0=\rho_u(t_m)$. If $r_0=k$, the path is already admissible for the seed condition, and there is nothing to prove.

Otherwise, retain $u$ up to $t_m$, leave row $r_0$ at its first mark after $t_m$, and thereafter leave each row at its first mark after entry. There are $k-r_0\le m$ waits. On $G_w$, each lasts at most $w$, so the new path $\widetilde u$ leaves row $k-1$ by time $t_m+mw=t-w<t$. It is therefore admissible for the seed condition.

The new path retains every mark collected by $u$ up to $t_m$. Afterwards, $u$ visits at most $m+1$ rows, over disjoint intervals of total length at most $(m+1)w$. By (12.1), it collects at most $2C_{\mathrm{sc}}(m+1)w$ marks there. Hence $h_S^\circ\ge W(\widetilde u)\ge h_F^\circ-2C_{\mathrm{sc}}(m+1)w$. Monotonicity gives the remaining inequalities.

∎

<a id="sec-13-2"></a>

### 13.2 Terminal boxes

For $s<t$ and a row $r$, let $C(s,r)=(s,t]\times\{r,\ldots,k\}$. Write $n_C=k-r+1$, $T_C=t-s$, and $\ell_C=T_C/n_C$. An admissible path in $C$ starts in row $r$ at time $s$, leaves each row at a mark of that row, and has a free terminal row. Let $h^C$ be its maximal weight and $L_C=L((s,t],\{r,\ldots,k\})$.

Let $\mathcal{C}$ consist of $C(0,1)$ and all boxes $C(s,r)$ for which $r\ge2$, $s$ is a mark of row $r-1$, and $\ell_C\in[\ell/2,2\ell]$.

<a id="lemma-13-2"></a>

#### Lemma 13.2 (Optimal substructure)

If $u$ attains $h_F^\circ$ and $u_{r-1}<t$ for some $r\ge2$, then its tail in $C(u_{r-1},r)$ attains $h^{C(u_{r-1},r)}$.

*Proof.* The tail is admissible. Replacing it by a path of larger weight would produce an admissible path with weight larger than $h_F^\circ$.

∎

<a id="lemma-13-3"></a>

#### Lemma 13.3 (Deviations in boxes)

There is a universal $C_{\mathrm{dev}}$ such that, with probability at least $1-C(kt)^{-30}$, simultaneously for all $0\le x_0<x_1\le t$ and $1\le r\le r'\le k$,

$$
\left|L((x_0,x_1],\{r,\ldots,r'\})-s-2\sqrt{sm}\right|
\le C_{\mathrm{dev}}(\sqrt s+m)\Lambda,
$$

where $s=x_1-x_0$ and $m=r'-r+1$.

*Proof.* Use the coupling of Lemma 3.4(a) with $D'=31$. On its good event, every row increment differs from its duration plus the corresponding Brownian increment by at most $2C_{31}\Lambda$. Maximizing over cuts shows that the Poisson LPP value in a box differs from its duration plus the Brownian LPP value by at most $2mC_{31}\Lambda$. By (E6), the Brownian value has law $\sqrt s\,\lambda_{\max}(\mathrm{GUE}_m)$, so Lemma 3.4(b), with $z=C\Lambda$, bounds its deviation from $2\sqrt{sm}$ by $C\sqrt s\Lambda$, except with probability $(kt)^{-34}$.

Take a union bound over pairs of rows and endpoints in $\{0,1,\ldots,\lfloor t\rfloor\}\cup\{t\}$. Extend the resulting bounds to real endpoints by monotonicity, rounding outwards for the upper bound and inwards for the lower bound. Changing $s$ by at most two changes $s+2\sqrt{sm}$ by at most $2+2\sqrt{2m}$. For $s<2$, the lower bound follows directly from nonnegativity after increasing the constant.

∎

<a id="lemma-13-4"></a>

#### Lemma 13.4 (Linear repair cost in boxes)

Fix $c_*\ge1$ and $b<b_{c_*+1}$, and set $K'=C_{\mathrm{sc}}c_*(c_*+1)/2$. Repair a measurable geodesic of $L_C$ by the construction of Section 12, and denote the loss by $\operatorname{Rep}(C)=L_C-W(\widetilde u_C)$. Let $A_C$ be the event that every block $R$ of $c_*$ consecutive rows in $C$ satisfies $\Delta_R^C>K'w$.

**(a)** On $G_w\cap A_C$, $\operatorname{Rep}(C)\le C_{\mathrm{rep}}wn_C$, with $C_{\mathrm{rep}}=3C_{\mathrm{sc}}c_*$.

**(b)** If $s$ is deterministic, $\ell_C\in[\ell/2,2\ell]$, and $\ell\ge2C_{\mathrm{bl}}K_*^2w$, then

$$
\mathbb{P}(A_C^c)\le n_C\left[2(kt)^{-30}
+CT_Cw^{A_*+b}\ell_C^{-b}\right].
$$

**(c)** Under the same lower bound on $\ell$, the expected number of boxes $C\in\mathcal{C}$ for which $A_C$ fails is at most

$$
(k^2t+k)\left[2(kt)^{-30}
+Ctw^{A_*+b}(\ell/2)^{-b}\right].
$$

*Proof.* The bounds of Lemma 12.2 apply within each box. On $G_w\cap A_C$, a run cannot have length at least $c_*$, since its first $c_*$ rows would contradict (12.4). Hence

$$
\operatorname{Rep}(C)\le3C_{\mathrm{sc}}w\sum_j e_j^2
\le3C_{\mathrm{sc}}c_*w\sum_j e_j\le C_{\mathrm{rep}}wn_C.
$$

This proves (a). Part (b) follows from Proposition 12.4, applied in the box using Remark 6.3, and a union bound over its at most $n_C$ blocks.

For (c), fix $r\ge2$. The event $\{\ell_{C(s,r)}\in[\ell/2,2\ell]\}\cap A_{C(s,r)}^c$ depends only on $s$ and rows $r,\ldots,k$, which are independent of row $r-1$. Campbell's formula therefore gives the expected number of relevant entry marks as

$$
\int_0^t
\mathbb{P}\{\ell_{C(s,r)}\in[\ell/2,2\ell],\ A_{C(s,r)}^c\}\,ds.
$$

Apply (b), use $n_C\le k$ and $T_C\le t$, sum over $r$, and add the box $C(0,1)$.

∎

Let $G^*$ be the intersection of $G_w$, the event of Lemma 13.3, and $\bigcap_{C\in\mathcal{C}}A_C$. The preceding bounds imply

$$
\mathbb{P}((G^*)^c)\le C(kt)^{-20}
+Ck^2t^2w^{A_*+b}\ell^{-b},
\qquad \ell\ge2C_{\mathrm{bl}}K_*^2w,\tag{13.1}
$$

where $C$ depends on $c_*$ and $b$.

<a id="sec-13-3"></a>

### 13.3 Localization within a box

<a id="lemma-13-5"></a>

#### Lemma 13.5

On $G^*$, let $C=C(s_C,r_C)\in\mathcal{C}$ have $n_C\ge2$, and let $v$ attain $h^C$. Set

$$
E_C=3C_{\mathrm{dev}}(\sqrt{T_C}+n_C)\Lambda+C_{\mathrm{rep}}wn_C.
$$

For every integer $p$ satisfying $20E_C/\sqrt{\ell_C}<p\le n_C/2$, the path leaves row $k-p$ at a time $v_{k-p}<t$, and

$$
|v_{k-p}-(t-p\ell_C)|\le\Theta_p
:=\sqrt{5p\ell_C^{3/2}E_C}<\frac{p\ell_C}{2}.
$$

*Proof.* Put $r=k-p$ and $q'=n_C-p\ge p$, taking $v_r=t$ if the path does not leave row $r$. Splitting at $v_r$ gives

$$
W(v)\le A'(v_r)+B'(v_r),
$$

where $A'(s)=L((s_C,s],\{r_C,\ldots,r\})$ and $B'(s)=L((s,t],\{r+1,\ldots,k\})$. Lemma 13.3 bounds this sum by $f(s)+2C_{\mathrm{dev}}(\sqrt{T_C}+n_C)\Lambda$, with

$$
f(s)=T_C+2\sqrt{(s-s_C)q'}+2\sqrt{(t-s)p},
$$

whose maximum is attained at $s^*=t-p\ell_C$ and equals $T_C+2\sqrt{T_Cn_C}$. On the other hand, Lemmas 13.3 and 13.4(a) give

$$
W(v)=h^C\ge L_C-\operatorname{Rep}(C)
\ge T_C+2\sqrt{T_Cn_C}
-C_{\mathrm{dev}}(\sqrt{T_C}+n_C)\Lambda-C_{\mathrm{rep}}wn_C.
$$

Thus $f(s^*)-f(v_r)\le E_C$. Lemma 10.2 gives the quadratic lower bound $(s-s^*)^2/(5p\ell_C^{3/2})$ when $|s-s^*|\le p\ell_C/2$, and concavity extends the bound at any fixed distance to all larger distances. Since $p>20E_C/\sqrt{\ell_C}$ is equivalent to $\Theta_p<p\ell_C/2$, we obtain $|v_r-s^*|\le\Theta_p$. In particular, $v_r<t$.

∎

<a id="sec-13-4"></a>

### 13.4 Nested terminal boxes

Set

$$
K_\Lambda=100\Lambda^2,
\qquad
n_*=(300C_{\mathrm{dev}}K_\Lambda\Lambda)^2
=(30000C_{\mathrm{dev}}\Lambda^3)^2.
$$

Fix an optimal flat path $u$.

![Three nested terminal boxes](figuras/M_figura_3.png)

**Figure 3.** The nested terminal boxes of Proposition 13.6. Each new box starts where the optimal flat path enters its first row. The tail remains optimal in every box, the number of rows is at least halved, and the duration-to-row ratio stays within $[0.89\ell,1.11\ell]$.

<a id="proposition-13-6"></a>

#### Proposition 13.6

There is $C_{\mathrm{nest}}$, depending on $c_*$, such that, if $\ell\ge C_{\mathrm{nest}}\Lambda^6$, then on $G^*$ there are boxes $C_0=C(0,1),C_1,\ldots,C_J\in\mathcal{C}$ with the following properties: each $C_{j+1}=C(s_{j+1},r_{j+1})$ starts where $u$ enters its first row, $s_{j+1}=u_{r_{j+1}-1}$; $n_{C_{j+1}}\le n_{C_j}/2$; $\ell_{C_j}\in[0.89\ell,1.11\ell]$; and $n_{C_J}<n_*$.

*Proof.* Let $\epsilon_\Lambda=1/(20\Lambda)$. Stop immediately if $k<n_*$. Otherwise suppose $C_0,\ldots,C_j$ have been constructed with

$$
n_{C_i}\le k2^{-i},\qquad
\ell_{C_j}\in[\ell(1-\epsilon_\Lambda)^j,
\ell(1+\epsilon_\Lambda)^j],
$$

and write $n=n_{C_j}\ge n_*$ and $\ell'=\ell_{C_j}$. By optimal substructure, the tail of $u$ attains $h^{C_j}$. Choose

$$
\begin{aligned}
p_j&=\left\lceil20K_\Lambda E_{C_j}/\sqrt{\ell'}\right\rceil\\
&=\left\lceil60C_{\mathrm{dev}}K_\Lambda\Lambda\sqrt n
+(60C_{\mathrm{dev}}K_\Lambda\Lambda+20K_\Lambda C_{\mathrm{rep}}w)
\frac n{\sqrt{\ell'}}\right\rceil.
\end{aligned}
$$

Since $j\le\log_2k\le2\Lambda$, $\ell'\in[0.89\ell,1.11\ell]$. The first term is at most $n/5$ by the definition of $n_*$. The coefficient of $n/\sqrt{\ell'}$ is $C_a\Lambda^3$, with $C_a=6000C_{\mathrm{dev}}+2000C_{\mathrm{rep}}C_0$; taking $C_{\mathrm{nest}}$ large makes its contribution at most $n/5$. Thus $p_j\le2n/5+1\le n/2$, while $p_j>20E_{C_j}/\sqrt{\ell'}$.

Lemma 13.5 now gives

$$
|u_{k-p_j}-(t-p_j\ell')|
\le p_j\ell'\sqrt{\frac{5E_{C_j}}{p_j\sqrt{\ell'}}}
\le\frac{p_j\ell'}{2\sqrt{K_\Lambda}}
=\epsilon_\Lambda p_j\ell'.
$$

Set $r_{j+1}=k-p_j+1$ and $s_{j+1}=u_{k-p_j}$. This is an entry mark, $n_{C_{j+1}}=p_j\le n/2$, and

$$
\ell_{C_{j+1}}=\frac{t-u_{k-p_j}}{p_j}
\in\ell'[1-\epsilon_\Lambda,1+\epsilon_\Lambda].
$$

The induction bounds are preserved. Moreover, $(1-\epsilon_\Lambda)^{2\Lambda}\ge e^{-0.11}$ and $(1+\epsilon_\Lambda)^{2\Lambda}\le e^{0.1}$, so all ratios remain in $[0.89\ell,1.11\ell]\subset[\ell/2,2\ell]$. Thus each new box belongs to $\mathcal{C}$. The construction stops because the number of rows is at least halved at every step.

∎

<a id="sec-13-5"></a>

### 13.5 The final box and the proof of Theorem 3.3

<a id="lemma-13-7"></a>

#### Lemma 13.7

Let $M_*=\lceil7C_{\mathrm{dev}}\sqrt{n_*}\Lambda\rceil$. There is $C_{\mathrm{final}}\ge C_{\mathrm{nest}}$, depending on $c_*$, such that, if $\ell\ge C_{\mathrm{final}}\Lambda^6$, then $m^*\le M_*$ on $G^*$. More precisely, when $M_*<k$,

$$
\lambda_u(t-(M_*+1)w)\le M_*.
$$

*Proof.* There is nothing to prove if $M_*\ge k$. Otherwise let $C_J=C(s_f,r_f)$ be the final box, and write $n_f=n_{C_J}<n_*$, $T_f=t-s_f$, and $\ell_f=T_f/n_f\ge0.89\ell$. Set $t_*=t-(M_*+1)w$ and $\bar\lambda=\lambda_u(t_*)$. For $C_{\mathrm{final}}$ large, $T_f\ge\ell_f\ge2(M_*+1)w$, so $t_*\ge s_f+T_f/2$ and $\bar\lambda\le n_f-1$. Suppose, for a contradiction, that $\bar\lambda\ge M_*+1$.

Before $t_*$, the tail of $u$ visits only $n_f-\bar\lambda$ rows. Afterwards, (12.1) bounds the collected marks by

$$
C_{\mathrm{sc}}((M_*+1)w+(\bar\lambda+1)w)
\le2C_{\mathrm{sc}}(\bar\lambda+1)w.
$$

With $T_*=t_*-s_f\ge T_f/2$, optimal substructure therefore gives

$$
L_{C_J}-\operatorname{Rep}(C_J)
\le h^{C_J}
\le L((s_f,t_*],\{r_f,\ldots,k-\bar\lambda\})
+2C_{\mathrm{sc}}(\bar\lambda+1)w.
$$

Apply Lemmas 13.3 and 13.4(a) to obtain

$$
T_f+2\sqrt{T_fn_f}-T_*-2\sqrt{T_*(n_f-\bar\lambda)}
\le2C_{\mathrm{dev}}(\sqrt{T_f}+n_f)\Lambda
+C_{\mathrm{rep}}wn_f+2C_{\mathrm{sc}}(\bar\lambda+1)w.
$$

The left-hand side is at least

$$
2\sqrt{T_*}(\sqrt{n_f}-\sqrt{n_f-\bar\lambda})
\ge\bar\lambda\sqrt{\ell_f/2}.
$$

Divide by $\sqrt{\ell_f}$ and use $\bar\lambda+1\le2\bar\lambda$ to get

$$
\bar\lambda\left(\frac1{\sqrt2}
-\frac{4C_{\mathrm{sc}}w}{\sqrt{\ell_f}}\right)
\le2C_{\mathrm{dev}}\sqrt{n_f}\Lambda
+(2C_{\mathrm{dev}}\Lambda+C_{\mathrm{rep}}w)\frac{n_f}{\sqrt{\ell_f}}.
$$

Choose $C_{\mathrm{final}}$ so that

$$
\sqrt{\ell_f}\ge16C_{\mathrm{sc}}w,
\qquad
\sqrt{\ell_f}\ge
\frac{(2C_{\mathrm{dev}}\Lambda+C_{\mathrm{rep}}w)\sqrt{n_*}}
{C_{\mathrm{dev}}\Lambda}.
$$

Both follow from $\ell\ge C_{\mathrm{final}}\Lambda^6$. The coefficient on the left is then at least $0.45$, and the last term on the right is at most $C_{\mathrm{dev}}\Lambda\sqrt{n_f}$. Hence

$$
\bar\lambda\le\frac{3}{0.45}C_{\mathrm{dev}}\sqrt{n_f}\Lambda
<7C_{\mathrm{dev}}\sqrt{n_*}\Lambda\le M_*,
$$

a contradiction.

∎

*Proof of Theorem 3.3.* Take $C'$ large enough that $\ell\ge C'\Lambda^6$ implies the assumptions of (13.1), Proposition 13.6 and Lemma 13.7, as well as $t\ge(k+2)w$. On $G^*$, Lemmas 13.1 and 13.7 yield

$$
\sup_{G\in\mathcal{I}}(h_F^\circ-h_G^\circ)
=h_F^\circ-h_S^\circ
\le2C_{\mathrm{sc}}(M_*+1)w\le C\Lambda^5.
$$

Here $C$ depends only on $C_{\mathrm{sc}},C_0,C_{\mathrm{dev}}$, and is therefore universal; the lower bound required on $\ell$ may depend on $c_*$. Use (13.1) for the exceptional probability and Lemma 2.3 to return to the graphical coupling. If $k=t^{a+o(1)}$, then

$$
k^2t^2\ell^{-b}=t^{2+2a-b(1-a)+o(1)}\longrightarrow0
$$

whenever $b>2(1+a)/(1-a)$. The remaining factor is polylogarithmic.

∎

<a id="remark-13-8"></a>

#### Remark 13.8

The union bound over terminal boxes is the only restriction on $a$ in this argument. Since $b_d\to\infty$, we can choose $c_*$ large enough for every fixed $a<1$.

The bound $\operatorname{Rep}(C)\le C_{\mathrm{rep}}wn_C$ is deliberately coarse. On the short-run event, (12.6) bounds the loss by $3C_{\mathrm{sc}}c_*^2w$ times the number of rows whose deletion leaves $L_C$ unchanged, and Theorem 3.1 gives an expectation bound of order $\Lambda^{B_\varepsilon}R_\varepsilon(T_C,n_C)$ for that count. Simulations suggest a repair cost of order $n_C/\ell$. None of these sharper bounds is needed here: the linear repair cost enters the localization argument divided by $\sqrt{\ell_C}$. In particular, the comparison of initial conditions uses neither Theorem 3.1 nor the Airy convergence input (E4). Its probabilistic inputs are the KMT coupling, the GUE tails, stationary domination and the block estimate.

<a id="sec-14"></a>

## 14 Tracy–Widom fluctuations and the directed landscape

The estimates of Theorems 3.2 and 3.3 hold for each pair $(t,k)$. We can therefore apply them along any sequence $t_n\to\infty$ with $k_n=t_n^{a+o(1)}$. This observation will also allow us to compare kernels between different space-time points.

<a id="sec-14-1"></a>

### 14.1 Proof of Theorem 1.1

<a id="lemma-14-1"></a>

#### Lemma 14.1 (Comparison on the fluctuation scale)

Let $0<a<9/13$, and suppose that $t_n\to\infty$ and $k_n=t_n^{a+o(1)}$. Under the graphical coupling,

$$
\sup_{G\in\mathcal{I}}\frac{L(t_n,k_n)-h_G(t_n,k_n)}{\sigma_{t_n,k_n}}
\xrightarrow{\mathbb{P}}0.
$$

In particular, if $Y$ consists of independent Poisson rows, then $(L-h_S^\circ)(t_n,k_n;Y)/\sigma_{t_n,k_n}\to0$ in probability.

*Proof.* Write $t=t_n$ and $k=k_n$. Choose $c_\star$ and $b$ so that

$$
2\frac{1+a}{1-a}<b<b_{c_\star+1}.
$$

These choices are possible because $b_d\to\infty$. Since $\ell=t^{1-a+o(1)}$ and $\Lambda=O(\log t)$, the hypotheses of Theorems 3.2 and 3.3 hold for all sufficiently large $n$. We record the powers of $t$ in the terms that occur in those estimates:

$$
\begin{array}{c|c}
\text{term}&\text{power of }t\\ \hline
k\ell^{-1+\varepsilon}/\sigma_{t,k}
&13a/6-3/2+\varepsilon(1-a)\\
k^{3/4}\ell^{-1/2+\varepsilon}/\sigma_{t,k}
&17a/12-1+\varepsilon(1-a)\\
\sqrt{k}/\sigma_{t,k}&2a/3-1/2\\
\Lambda^5/\sigma_{t,k}&a/6-1/2\\
kt\ell^{-b}&1+a-b(1-a)\\
k^2t^2\ell^{-b}&2+2a-b(1-a).
\end{array}
$$

The first three exponents are negative when $a<9/13$ and $\varepsilon>0$ is sufficiently small, since $9/13<12/17<3/4$. The last two are negative by the choice of $b$. Factors that are powers of $\Lambda$ do not affect these conclusions. It follows that

$$
\varepsilon_{t,k}\longrightarrow0,
\qquad
\frac{R_\varepsilon(t,k)\Lambda^{B_\varepsilon}}{\sigma_{t,k}}
\longrightarrow0.
$$

Apply Theorem 3.2 with $x=\eta\sigma_{t,k}$, for any fixed $\eta>0$, to obtain $(L-h_F)/\sigma_{t,k}\to0$ in probability. Theorem 3.3 gives the same conclusion for $(h_F-h_S)/\sigma_{t,k}$, because $\Lambda^5=o(\sigma_{t,k})$. The first assertion now follows from (2.17). The reflected identity in that equation, and the fact that $Y^{t,k}$ has the law of independent Poisson rows, give the second assertion.

∎

*Proof of Theorem 1.1.* The comparison is Lemma 14.1. Since $k\to\infty$, the Poisson LPP limit (3.1) gives

$$
\frac{L-t-2\sqrt{tk}}{\widehat\sigma(t,k)}
\Longrightarrow\mathrm{TW}_{\mathrm{GUE}}.
$$

Moreover,

$$
\frac{\widehat\sigma(t,k)^3}{\sigma_{t,k}^3}
=\left(1+\sqrt{k/t}\right)^2\longrightarrow1.
$$

For every $G=G_t\in\mathcal{I}$,

$$
\frac{h_G-t-2\sqrt{tk}}{\sigma_{t,k}}
=\frac{\widehat\sigma(t,k)}{\sigma_{t,k}}
\frac{L-t-2\sqrt{tk}}{\widehat\sigma(t,k)}
-\frac{L-h_G}{\sigma_{t,k}}.
$$

The last term tends to zero in probability, uniformly in $G$. Slutsky's theorem completes the proof.

∎

<a id="remark-14-2"></a>

#### Remark 14.2 (The threshold $9/13$)

The restriction $a<9/13$ comes from the term $k\ell^{-1+\varepsilon}$ in $R_\varepsilon$. Indeed, $k/\ell=t^{2a-1}$ reaches the fluctuation scale $\sigma_{t,k}=t^{1/2-a/6}$ at $a=9/13$. In the simulations reported in this draft, $\ell\mathbb{P}(\theta_r=0)$ stays between approximately $1.1$ and $2.3$ for interior rows, and $\mathbb{E}[L-h_F]$ is approximately $(0.32\text{--}0.45)k/\ell$. These observations suggest that the insertion contribution may have the correct order, apart from the factor $\ell^\varepsilon$. They do not establish a lower bound in probability. If, for some $c'>0$, one could prove

$$
\mathbb{P}\bigl(L-h_F\ge c'k/\ell\bigr)\longrightarrow1,
$$

then the centering $t+2\sqrt{tk}$ in Theorem 1.1 would fail for $a>9/13$. Such a bound is not proved here.

<a id="sec-14-2"></a>

### 14.2 The directed landscape and the hypograph topology

We now use the two-sided environment $Q=(Q_r)_{r\in\mathbb{Z}}$ of Section 2.4 and the kernels $B_Q$ and $P_Q$ constructed from it. Write

$$
U=\{(x,s;y,t)\in\mathbb{R}^4:s<t\}.
$$

The variables $s$ and $t$ in this definition are time coordinates of the limiting field.

Let $W^{(1)},W^{(2)},\ldots$ be independent two-sided standard Brownian motions, and set

$$
L_m^{\mathrm{br}}(u,v)
=\sup_{u=u_0\le u_1\le\cdots\le u_m=v}
\sum_{i=1}^m\bigl(W^{(i)}(u_i)-W^{(i)}(u_{i-1})\bigr),
\qquad u\le v.
$$

The parabolic Airy sheet $\mathcal{S}$ is the continuous random field obtained as the limit

$$
m^{1/6}\left[
L_m^{\mathrm{br}}\bigl(2xm^{-1/3},1+2ym^{-1/3}\bigr)
-2\sqrt m-2(y-x)m^{1/6}\right]
\Longrightarrow\mathcal{S}(x,y), \tag{14.1}
$$

in the topology of uniform convergence on compact subsets of $\mathbb{R}^2$. The arguments of $L_m^{\mathrm{br}}$ are ordered on any fixed compact set for all sufficiently large $m$. Existence and uniqueness of this limit follow from [[4](#ref-4), Theorem 1.3].

The directed landscape is the continuous random field $\mathcal{L}:U\to\mathbb{R}$ characterized by the following properties:

**1.** For $s<t$, as random fields in $(x,y)$,

$$
\mathcal{L}(x,s;y,t)\overset d=
(t-s)^{1/3}\mathcal{S}\bigl(x(t-s)^{-2/3},y(t-s)^{-2/3}\bigr).
$$

**2.** The fields $\mathcal{L}(\cdot,s_i;\cdot,t_i)$ are independent whenever the intervals $(s_i,t_i)$ are disjoint.

**3.** Almost surely, for every $s<r<t$ and $x,y\in\mathbb{R}$,

$$
\mathcal{L}(x,s;y,t)
=\max_{z\in\mathbb{R}}\{\mathcal{L}(x,s;z,r)+\mathcal{L}(z,r;y,t)\}.
$$

Existence and uniqueness in law are proved in [[4](#ref-4), Definition 10.1 and Theorem 10.9]. In particular,

$$
\mathcal{L}(x,s;y,t)\overset d=
(t-s)^{1/3}\mathrm{TW}_{\mathrm{GUE}}
-\frac{(y-x)^2}{t-s}. \tag{14.2}
$$

For a function $f:U\to[-\infty,\infty)$, define its closed hypograph by

$$
\mathfrak{h} f
=\overline{\{(z,v):z\in U,\ -\infty\le v\le f(z)\}},
$$

where the closure is taken in $U\times[-\infty,\infty)$. This definition applies even when $f$ is not upper semicontinuous. To specify the topology, identify $[-\infty,\infty)$ with $[-1,1)$ through $v\mapsto2\arctan(v)/\pi$, and take the one-point compactification of $U\times[-1,1)$. Denote the added point by $\partial$. We equip the sets $\mathfrak{h} f\cup\{\partial\}$ with the Hausdorff topology in this compactification. The resulting topology does not depend on the compatible metric used; it is the topology of local convergence of closed sets. The space of closed sets containing $\partial$ is compact and metrizable. Hypograph convergence in the sense of [[5](#ref-5)] implies convergence in this topology after restriction to $U$.

When $f$ is continuous and finite, $\mathfrak{h} f_n\to\mathfrak{h} f$ is equivalent to

$$
\limsup_{n\to\infty}f_n(z_n)\le f(z)
\quad\text{whenever }z_n\to z\in U, \tag{14.3}
$$

and

$$
\text{for each }z\in U\text{ there are }z_n\to z
\text{ with }\liminf_{n\to\infty}f_n(z_n)\ge f(z). \tag{14.4}
$$

To see this, use the characterization of closed-set convergence by limit points and approximating sequences. Condition (14.3) places every limit point of $\mathfrak{h} f_n$ in $\mathfrak{h} f$; points introduced by taking the closure can first be approximated by points of the original hypograph. If (14.4) holds and $v\le f(z)$, then $(z_n,\min\{v,f_n(z_n)\})$ converges to $(z,v)$, which gives the reverse inclusion. Conversely, closed-set convergence applied to $(z_n,\min\{M,f_n(z_n)\})$, with $M>f(z)$, gives (14.3), and approximation of $(z,f(z))$ gives (14.4).

For (14.4), it is enough that $f_n(z)\to f(z)$ on a countable dense set $U_0$. Given $z$, choose $z_j\in U_0$ with $z_j\to z$ and $|f(z_j)-f(z)|<1/j$. Choose increasing $n_j$ so that $|f_n(z_j)-f(z_j)|<1/j$ for $n\ge n_j$, and use $z_n=z_j$ when $n_j\le n<n_{j+1}$. Notice that hypograph convergence allows downward deviations at moving points. It is therefore weaker than uniform convergence on compact sets.

Let $T_n\to\infty$ and $K_n\in\mathbb{N}$ satisfy $K_n=T_n^{a+o(1)}$, where $0<a<1$. The OSBD results below impose additional restrictions on $a$. Put $\ell_n=T_n/K_n$ and define

$$
\begin{aligned}
\beta_n&=1+\ell_n^{-1/2},&g_n&=T_n+2\sqrt{T_nK_n},\\
\sigma_n&=\sqrt{T_n}\,K_n^{-1/6}\beta_n^{2/3},&
\tau_n&=2T_nK_n^{-1/3}\beta_n^{1/3}.
\end{aligned} \tag{14.5}
$$

Set

$$
\Phi_n(x,s)=(T_ns+\tau_nx,\lfloor K_ns\rfloor),\qquad
\chi_n(x,s;y,t)=g_n(t-s)+\beta_n\tau_n(y-x),
$$

and, for $z=(x,s;y,t)\in U$, define

$$
B_n(z)=\frac{B_Q(\Phi_n(x,s),\Phi_n(y,t))-\chi_n(z)}{\sigma_n},\qquad
P_n(z)=\frac{P_Q(\Phi_n(x,s),\Phi_n(y,t))-\chi_n(z)}{\sigma_n}.
\tag{14.6}
$$

Both kernels are set equal to $-\infty$ when the physical endpoints are not ordered in both coordinates. On each compact subset of $U$, the endpoints are ordered for all sufficiently large $n$, since $\tau_n/T_n\to0$. Thus the time, row, fluctuation and transversal scales are respectively $T_n$, $K_n$, $\sigma_n\sim\sqrt{T_n}K_n^{-1/6}$ and $\tau_n\sim2T_nK_n^{-1/3}$.

<a id="theorem-14-3"></a>

#### Theorem 14.3 (Hypograph convergence of the seed kernel)

If $K_n=T_n^{a+o(1)}$ with $0<a<9/13$, then

$$
\mathfrak{h} B_n\Longrightarrow\mathfrak{h}\mathcal{L}.
$$

Jointly with this convergence, the evaluations of $B_n$ at any finite family of deterministic points of $U$ converge to the corresponding evaluations of $\mathcal{L}$.

Together with Corollary 14.4, this proves the first part of Theorem 1.3. The compact statement is proved in Theorem 14.16.

For $G\in\mathcal{I}$, we also consider the field obtained by restarting the translated profile $G$ at each initial point. For $u<v$ and $i\le j$, define

$$
B_Q^G((u,i),(v,j))
=\max_{i\le p\le j}\{G(p-i+1)+B_Q((u,p),(v,j))\}.
$$

This is the height in column $j$ immediately before $v$, starting from $G(r-i+1)$ in column $r\ge i$ immediately before $u$. Put

$$
B_n^G(z)=\frac{B_Q^G(\Phi_n(x,s),\Phi_n(y,t))-\chi_n(z)}{\sigma_n},
\qquad z=(x,s;y,t)\in U,
$$

with value $-\infty$ for unordered physical endpoints, as in (14.6).

<a id="corollary-14-4"></a>

#### Corollary 14.4 (Sequences of initial conditions)

Under the assumptions of Theorem 14.3, let $G_n\in\mathcal{I}$ be any deterministic sequence. Then

$$
\mathfrak{h} B_n^{G_n}\Longrightarrow\mathfrak{h}\mathcal{L},
$$

jointly with the evaluations at any finite family of deterministic points of $U$. If $d_{\mathrm{hyp}}$ is the Hausdorff metric on the compactified hypographs defined above, then, on the graphical coupling,

$$
\sup_{G\in\mathcal{I}}d_{\mathrm{hyp}}(B_n^G,B_n)
\xrightarrow{\mathbb{P}}0.
$$

*Proof.* Since $G(1)=0$ and $G\le0$, the path representation gives, simultaneously for all endpoints and all $G\in\mathcal{I}$,

$$
B_Q=B_Q^S\le B_Q^G\le B_Q^F\le P_Q.
$$

Consequently $B_n\le B_n^G\le P_n$. By Lemma 14.5, for every fixed $z\in U$,

$$
0\le P_n(z)-B_n^{G_n}(z)\le P_n(z)-B_n(z)
\xrightarrow{\mathbb{P}}0.
$$

The proof of Theorem 14.3 establishes joint convergence of the Poisson hypographs and their evaluations on any countable dense set. Lemma 14.6 therefore applies to $B_n^{G_n}$ and $P_n$.

The same proof identifies the joint limit of $(\mathfrak{h} B_n,\mathfrak{h} P_n)$ as $(\mathfrak{h}\mathcal{L},\mathfrak{h}\mathcal{L})$. For nested closed sets, the Hausdorff distance to the smallest set increases with the intermediate set. Hence

$$
\sup_{G\in\mathcal{I}}d_{\mathrm{hyp}}(B_n^G,B_n)
=d_{\mathrm{hyp}}(B_n^F,B_n)
\le d_{\mathrm{hyp}}(P_n,B_n)\xrightarrow{\mathbb{P}}0.
$$

The equality also proves measurability of the supremum.

∎

The fields $B_Q^G$ need not satisfy a metric composition identity. The corollary only uses their pathwise position between the seed and Poisson fields. It concerns restarted profiles in $\mathcal{I}$, rather than arbitrary macroscopic initial data for the KPZ fixed point.

<a id="sec-14-3"></a>

### 14.3 Proof of Theorem 14.3

<a id="lemma-14-5"></a>

#### Lemma 14.5

Under the graphical coupling, $B_n\le P_n$ on $U$. If $0<a<9/13$, then, for each fixed $z\in U$, $P_n(z)-B_n(z)\to0$ in probability.

*Proof.* The first assertion follows from (2.13). Fix $z=(x,s;y,t)$ and write $h=t-s$ and $\xi=y-x$. For large $n$, the corresponding physical box has duration and number of rows

$$
V_n=T_nh+\tau_n\xi,\qquad
m_n=\lfloor K_nt\rfloor-\lfloor K_ns\rfloor+1=K_nh+O(1).
$$

By (2.15), $\sigma_n(P_n(z)-B_n(z))$ has the law of $(L-h_S^\circ)(V_n,m_n)$ for independent Poisson rows. Moreover, $m_n=V_n^{a+o(1)}$ and

$$
\sigma_{V_n,m_n}=\sqrt{V_n}\,m_n^{-1/6}
\sim h^{1/3}\sigma_n.
$$

Apply Lemma 14.1 along the sequence $(V_n,m_n)$.

∎

The following observation transfers hypograph convergence without requiring a directed-metric structure for the smaller kernel.

<a id="lemma-14-6"></a>

#### Lemma 14.6 (Transfer by domination)

Let $U_0\subset U$ be countable and dense. Let $f_n,g_n:U\to[-\infty,\infty)$ be random functions with measurable hypographs and evaluations, and let $f:U\to\mathbb{R}$ be random and continuous. Suppose that, for each $z\in U_0$, $g_n(z)$ is almost surely finite for all sufficiently large $n$. Suppose also that $f_n\le g_n$,

$$
(\mathfrak{h} g_n,g_n|_{U_0})\Longrightarrow(\mathfrak{h} f,f|_{U_0}),
$$

and $g_n(z)-f_n(z)\to0$ in probability for every $z\in U_0$. When $g_n(z)$ is finite, interpret this difference as $+\infty$ if $f_n(z)=-\infty$; assign it any value on $\{g_n(z)=-\infty\}$, whose probability tends to zero. Then $\mathfrak{h} f_n\Rightarrow\mathfrak{h} f$, jointly with evaluations at any finite subset of $U_0$.

*Proof.* Work with the product of the closed-set spaces and the countable products of $[-\infty,\infty]$. These are compact metrizable spaces. Consider a subsequential limit of

$$
(\mathfrak{h} f_n,\mathfrak{h} g_n,g_n|_{U_0},f_n|_{U_0}),
$$

and realize the convergence almost surely by Skorokhod's theorem. Write the limit as $(H,H',Z,Z')$. By the assumptions, $(H',Z)$ has the law of $(\mathfrak{h} f,f|_{U_0})$, and the pointwise closeness gives $Z'=Z$. We may therefore take $f$ to be the continuous extension of $Z$, so that $H'=\mathfrak{h} f$ almost surely.

The inclusions $\mathfrak{h} f_n\subset\mathfrak{h} g_n$ pass to the limit and give $H\subset\mathfrak{h} f$. For each $z\in U_0$, the points $(z,f_n(z))$ converge to $(z,f(z))$, hence belong to $H$ in the limit. The set $H$ remains downward closed in its vertical coordinate. It therefore contains $\{z\}\times[-\infty,f(z)]$ for every $z\in U_0$. Density of $U_0$, continuity of $f$ and closedness of $H$ imply $\mathfrak{h} f\subset H$. Thus $H=\mathfrak{h} f$, identifying every subsequential limit, including the stated evaluations.

∎

We next match our row convention with the one used in [[5](#ref-5)]. Reverse the row index and write $F_j(v)-F_j(u)=Q_{-j}((u,v])$. On $\mathbb{R}\times\tfrac12\mathbb{Z}$, let $d_Q$ be the last-passage value generated by the edges

$$
\begin{array}{ll}
(u,j)\to(v,j):&F_j(v)-F_j(u),\quad u<v,\\
(u,j)\to(u,j-\tfrac12):&0,\\
(u,j+\tfrac12)\to(u,j):&F_j(u)-F_j(u-),
\end{array}\qquad j\in\mathbb{Z}. \tag{14.7}
$$

The value is $-\infty$ when there is no path, and the empty path has weight zero. Define

$$
J(u,v)=
\begin{cases}(u,-v),&v\in\mathbb{Z},\\
(u,\lfloor-v\rfloor+\tfrac12),&v\notin\mathbb{Z},
\end{cases}
\qquad
\Psi_n(x,s)=J(T_ns+\tau_nx,K_ns),
$$

and $\varpi_n(u,j)=\beta_nu-\sqrt{\ell_n}\,j$. The interpolated reference kernel is

$$
\widetilde P_n(x,s;y,t)
=\frac{d_Q(\Psi_n(x,s),\Psi_n(y,t))
-\varpi_n(\Psi_n(y,t))+\varpi_n(\Psi_n(x,s))}{\sigma_n}.
\tag{14.8}
$$

<a id="theorem-14-7"></a>

#### Theorem 14.7 (Poisson LPP input)

With the scales (14.5), $\mathfrak{h}\widetilde P_n\Rightarrow\mathfrak{h}\mathcal{L}$ whenever $K_n\to\infty$ and $K_nT_n\to\infty$. In particular, this applies in the near-axis regime considered here.

This is [[5](#ref-5), Corollary 13.3], using the interpolation in equations (6.1)–(6.3) and Lemma 7.3 of that reference. For completeness, let $G_K(T)=T+2\sqrt{TK}$. The scaling formulas in [[5](#ref-5)] are

$$
\beta=G_K'(T),\qquad
\tau^3=\frac{2G_K'(T)}{G_K''(T)^2},\qquad
\sigma^3=\frac{G_K'(T)^2}{-2G_K''(T)}.
$$

Since $G_K'(T)=1+\sqrt{K/T}$ and $G_K''(T)=-\sqrt K/(2T^{3/2})$, they give exactly (14.5). Also, $\varpi_n(T_ns+\tau_nx,-K_ns)=g_ns+\beta_n\tau_nx$.

Once the physical rows have been matched, changing the convention for including marks at the two time endpoints changes a Poisson LPP value by at most two. This holds simultaneously at random endpoints as well, because almost surely there are no simultaneous marks in different rows. We use this bound only for Poisson LPP: a single update may change an OSBD height by much more than one.

<a id="lemma-14-8"></a>

#### Lemma 14.8 (Rounding the row coordinates)

For $(x,s)$, put $j=\lfloor K_ns\rfloor$ and

$$
\varrho_n(x,s)=\left(x+\frac{T_n}{\tau_n}\left(s-\frac j{K_n}\right),\frac j{K_n}\right).
$$

Let $\varrho_n$ act on both endpoints of a point of $U$. Then

$$
|\varrho_{n,2}(x,s)-s|\le K_n^{-1},\qquad
|\varrho_{n,1}(x,s)-x|\le\frac{T_n}{K_n\tau_n}=O(K_n^{-2/3}).
$$

On every compact subset of $U$, for large $n$, almost surely

$$
P_n(z)=\widetilde P_n(\varrho_nz)+e_n(z),\qquad
\sup_z|e_n(z)|\le\frac{\sqrt{\ell_n}+2}{\sigma_n}=o(1),
$$

simultaneously for all $z$ in that compact set.

*Proof.* The bounds on $\varrho_n$ follow directly from its definition. Since $\Psi_n(\varrho_n(x,s))=(T_ns+\tau_nx,-j)$, both last-passage values use the physical times $u=T_ns+\tau_nx$, $v=T_nt+\tau_ny$, and the rows $j_s=\lfloor K_ns\rfloor,\ldots,j_t=\lfloor K_nt\rfloor$. A path in (14.7) collects a chain of marks in this box, including entrance marks except in its first row. Conversely, chains can be represented by such paths. Thus the two values differ only in their endpoint conventions, by at most two. For the centering terms,

$$
\varpi_n(v,-j_t)-\varpi_n(u,-j_s)-\chi_n(z)
=\sqrt{\ell_n}\bigl[(j_t-j_s)-K_n(t-s)\bigr].
$$

Its absolute value is less than $\sqrt{\ell_n}$, and $\sqrt{\ell_n}/\sigma_n=K_n^{-1/3}\beta_n^{-2/3}\to0$.

∎

*Proof of Theorem 14.3.* By Theorem 14.7 and Skorokhod's theorem, couple $H_n=\mathfrak{h}\widetilde P_n$ and $\mathfrak{h}\mathcal{L}$ so that $H_n\to\mathfrak{h}\mathcal{L}$ almost surely. To retain the graphical coupling, let $\nu_n(H,\cdot)$ be a regular conditional law of the Poisson environment given its reference hypograph. Such a law exists because the space of point configurations is standard Borel. On an extension, sample $Q_n$ from $\nu_n(H_n,\cdot)$ and construct $\widetilde P_n,P_n,B_n$ from $Q_n$. Then $Q_n$ has its original Poisson law, its reference hypograph is $H_n$ almost surely, and Lemma 14.5 still applies. The continuous field $\mathcal{L}$ is recovered measurably from its hypograph. By (14.3) and Lemma 14.8,

$$
\limsup_nP_n(z_n)\le\mathcal{L}(z)
\qquad\text{whenever }z_n\to z\in U. \tag{14.9}
$$

Fix $z=(x,s;y,t)$, and use $h=t-s$, $\xi=y-x$, $V_n$ and $m_n$ as in Lemma 14.5. Equation (2.14) says that $\sigma_nP_n(z)+\chi_n(z)$ has the law of $L(V_n,m_n)$. Taylor expansion gives

$$
\frac{\widehat\sigma(V_n,m_n)}{\sigma_n}\longrightarrow h^{1/3},
\qquad
\frac{V_n+2\sqrt{V_nm_n}-g_nh-\beta_n\tau_n\xi}{\sigma_n}
\longrightarrow-\frac{\xi^2}{h}. \tag{14.10}
$$

Indeed, $\widehat\sigma(V,m)=\sqrt V\,m^{-1/6}(1+\sqrt{m/V})^{2/3}$ and $\sqrt{m_n/V_n}\sim\ell_n^{-1/2}\to0$. The linear term in the expansion is $\beta_n\tau_n\xi$; the quadratic term is $-\sqrt{K_n}\tau_n^2\xi^2/(4T_n^{3/2}h)=-\sigma_n\xi^2/h$. The cubic remainder and the error from changing the number of rows by $O(1)$ are $O(\sqrt{\ell_n})=O(K_n^{-1/3}\sigma_n)$. Hence (3.1) and (14.2) imply

$$
P_n(z)\Longrightarrow h^{1/3}\mathrm{TW}_{\mathrm{GUE}}
-\frac{\xi^2}{h}
\overset d=\mathcal{L}(z). \tag{14.11}
$$

We use the following elementary fact. If $\limsup_nX_n\le X$ almost surely, $X$ is finite and $X_n\Rightarrow X$, then $X_n\to X$ in probability. To prove it, take $\psi=\arctan$, with $\psi(-\infty)=-\pi/2$. The bounded positive part of $\psi(X_n)-\psi(X)$ tends to zero almost surely and hence in $L^1$. Since $\mathbb{E}\psi(X_n)\to\mathbb{E}\psi(X)$, the negative part also tends to zero in $L^1$. Apply the inverse of $\psi$, which is continuous at the finite random value $\psi(X)$.

Together with (14.9), (14.11) therefore gives $P_n(z)\to\mathcal{L}(z)$ in probability for each fixed $z$, and jointly for any finite family. On a countable set $U_0$, every subsequence has a further subsequence on which all these convergences hold almost surely. If $U_0$ is dense, (14.9) and (14.4) give hypograph convergence along that further subsequence. Consequently,

$$
(\mathfrak{h} P_n,P_n|_{U_0})
\Longrightarrow(\mathfrak{h}\mathcal{L},\mathcal{L}|_{U_0}).
$$

For a prescribed finite family of deterministic points, choose a countable dense $U_0$ containing it and apply Lemma 14.6 with $f_n=B_n$ and $g_n=P_n$, using Lemma 14.5.

∎

<a id="remark-14-9"></a>

#### Remark 14.9 (Observation at the terminal time)

The conclusion remains valid when OSBD is observed at $v$, rather than immediately before $v$, so that the marks of $[u,v]$ are used. Indeed, this version satisfies

$$
B_Q^{\mathrm{right}}\le P_Q^{[u,v]}\le P_Q+1,
$$

where $P_Q^{[u,v]}$ includes marks at the terminal time. At deterministic endpoints the two OSBD versions agree almost surely. Lemma 14.6 applies with reference kernel $P_n+1/\sigma_n$.

<a id="remark-14-10"></a>

#### Remark 14.10 (Scope of the convergence)

Theorem 14.3 and Corollary 14.4 concern closed hypographs and finite-dimensional evaluations. This topology is weaker than uniform convergence on compact sets; see [[5](#ref-5), Example 13.13]. The next subsection proves convergence of optimal paths using the full Poisson hypograph input. Sections 14.5 and 14.6 then establish compact convergence for Poisson LPP when $a<1$ and for OSBD when $a<3/5$. These statements do not address evolution from arbitrary macroscopic initial profiles for the KPZ fixed point.

<a id="sec-14-4"></a>

### 14.4 Convergence of optimal paths

The Poisson input also gives convergence of optimal OSBD paths. For this purpose we use its full hypograph formulation in [[5](#ref-5), Corollary 13.3], rather than only its restriction to $U$ in Theorem 14.7. Extend $\mathcal{L}$ to pairs of points in $\mathbb{R}^2$ by setting it equal to $-\infty$ outside $U$ and to zero on the point diagonal. In the coupling of the reference metrics $\widetilde P_n$, full hypograph convergence implies

$$
\limsup_n\widetilde P_n(a_n,b_n)\le\mathcal{L}(a,b)
\quad\text{if }(a_n,b_n)\to(a,b),\quad a\ne b.
$$

This includes distinct points at the same time. That extra information will prevent an optimal path from making an excursion near an endpoint.

The following observation is the almost-optimal-path version of the argument in [[5](#ref-5), Proposition 8.1 and Theorem 8.5].

<a id="lemma-14-11"></a>

#### Lemma 14.11 (Stability of almost optimal paths)

Let $d$ be a spacetime metric in the sense of [[5](#ref-5), Definition 8.2], and suppose that there is a unique $d$-geodesic $\Gamma$ from $a=(x,s)$ to $b=(y,t)$, where $s<t$. Suppose $a_n\to a$, $b_n\to b$, and the functions $d_n$ satisfy

$$
d_n(a_n,b_n)\longrightarrow d(a,b),\qquad
\limsup_n d_n(p_n,q_n)\le d(p,q)
\quad\text{whenever }(p_n,q_n)\to(p,q),\ p\ne q.
$$

Let $\Gamma_n$ be compact connected sets containing $a_n,b_n$, and assume that, for some $\varepsilon_n\to0$, every $w\in\Gamma_n$ satisfies

$$
d_n(a_n,w)+d_n(w,b_n)
\ge d_n(a_n,b_n)-\varepsilon_n.
$$

Then $\Gamma_n\to\Gamma$ in the Hausdorff topology on compact subsets of $\mathbb{R}^2$.

*Proof.* Choose a compact rectangle $K$ with $\Gamma\subset\operatorname{int}K$. If $w_n\in\Gamma_n\cap K$ and $w_n\to w\notin\{a,b\}$, the assumptions give

$$
d(a,b)\le d(a,w)+d(w,b)\le d(a,b).
$$

Both terms on the right must be finite. In particular, the time of $w$ lies strictly between $s$ and $t$. Concatenating geodesics from $a$ to $w$ and from $w$ to $b$ shows that $w\in\Gamma$, by uniqueness. The same conclusion is immediate when $w=a$ or $b$.

Consequently, $\Gamma_n\cap\partial K$ is empty for all sufficiently large $n$: otherwise a subsequential limit of points in this intersection would belong to both $\Gamma$ and $\partial K$. Since $a_n,b_n$ are then in $\operatorname{int}K$, connectedness forces $\Gamma_n\subset K$. Every subsequential Hausdorff limit is therefore a connected subset of $\Gamma$ containing $a,b$. A geodesic of a spacetime metric is the graph of a continuous function of time, so such a subset must be all of $\Gamma$.

∎

We specify the path embedding used in the next statement. Write

$$
(u_n,i_n)=\Phi_n(x,s),\qquad (v_n,j_n)=\Phi_n(y,t),
\qquad
A_n(u,r)=\left(\frac{u-T_nr/K_n}{\tau_n},\frac r{K_n}\right).
$$

An OSBD path is completed by its horizontal occupation segments and its unit vertical jumps at arrival marks. An optimizer for $B_Q^{G_n}$ may start in a column $p_n\ge i_n$. We first append the vertical segment $\{u_n\}\times[i_n,p_n]$ at its beginning and then apply $A_n$.

<a id="corollary-14-12"></a>

#### Corollary 14.12 (Convergence of optimal paths)

Suppose $K_n=T_n^{a+o(1)}$ with $0<a<9/13$, and let $G_n\in\mathcal{I}$ be any deterministic sequence. Fix $(x,s;y,t)\in U$ and choose any measurable optimizer for $B_Q^{G_n}((u_n,i_n),(v_n,j_n))$. Let $\Gamma_n$ be its completed, rescaled path as above. Then

$$
\Gamma_n\ \Longrightarrow\ \Gamma_{x,s;y,t}
$$

in the Hausdorff topology, where $\Gamma_{x,s;y,t}$ is the almost surely unique directed-landscape geodesic between the indicated endpoints. The conclusion remains valid after removing the appended initial segment. It holds jointly with the convergence in Corollary 14.4 and, jointly, for any finite family of deterministic pairs of endpoints. On the event that no admissible path exists, the path may be defined arbitrarily; the probability of this event tends to zero.

*Proof.* Let $W_n$ be the number of Poisson marks collected by the chosen path, without its initial weight. Since $G_n\le0$ and $G_n(1)=0$,

$$
B_Q((u_n,i_n),(v_n,j_n))
\le B_Q^{G_n}((u_n,i_n),(v_n,j_n))
\le W_n\le P_Q((u_n,i_n),(v_n,j_n)).
$$

Lemma 14.5 consequently gives

$$
\frac{P_Q((u_n,i_n),(v_n,j_n))-W_n}{\sigma_n}
\xrightarrow{\mathbb{P}}0.
$$

It also implies that the seed path exists with probability tending to one, which justifies the convention in the statement.

The completed path has weight exactly $W_n$ in the Poisson metric $d_Q$ of (14.7). Indeed, each arrival mark is counted by the vertical edge into its row and is excluded from the following horizontal increment. At a departure time the row being left has no mark, since distinct rows have no simultaneous marks. The deterministic times $u_n,v_n$ have no marks in any row, almost surely; in particular, the appended initial segment has weight zero. Thus there is no error accumulating over the rows.

The centering in (14.8) is a difference of potentials and telescopes along the path. Cutting at any point $w\in\Gamma_n$ and bounding the weights of the two pieces by their Poisson last-passage values gives

$$
\widetilde P_n(a_n,w)+\widetilde P_n(w,b_n)
\ge\widetilde P_n(a_n,b_n)-\varepsilon_n,
\qquad
\varepsilon_n=\frac{P_Q((u_n,i_n),(v_n,j_n))-W_n}{\sigma_n},
$$

where $a_n=A_n(u_n,i_n)=\varrho_n(x,s)$ and $b_n=A_n(v_n,j_n)=\varrho_n(y,t)$. At these deterministic endpoints the conventions for $d_Q$ and $P_Q$ agree almost surely.

Construct the coupling from the proof of Theorem 14.3 using the full reference hypographs, rather than only their restrictions to $U$. Lemma 14.8 and that proof give $\widetilde P_n(a_n,b_n)\to\mathcal{L}(x,s;y,t)$ in probability. Along any subsequence we may take a further subsequence on which this convergence and $\varepsilon_n\to0$ hold almost surely. The limiting geodesic is almost surely unique [[4](#ref-4), Theorem 1.7]. Lemma 14.11 now proves the asserted path convergence, jointly with the fields. The same argument applies to finitely many endpoint pairs on the same coupling.

Finally, compact containment bounds the horizontal displacement of the appended initial segment, which is $T_n(p_n-i_n)/(K_n\tau_n)$. Since $\tau_n/T_n\to0$, its time span $(p_n-i_n)/K_n$ tends to zero. Every limit point of this segment therefore lies at time $s$ on the limiting geodesic, hence equals $(x,s)$. Its diameter tends to zero, so removing it does not change the limit.

∎

<a id="sec-14-5"></a>

### 14.5 Compact convergence of the Poisson reference field

For Poisson LPP, the hypograph convergence used above can be strengthened throughout the power-law near-axis regime $0<a<1$. The additional input is log-concavity of the largest particle in the Charlier ensemble. The result below concerns the Poisson reference field. Section 14.6 adds the uniform comparison needed to transfer it to OSBD for $a<3/5$.

<a id="lemma-14-13"></a>

#### Lemma 14.13 (Uniform one-point tails)

There exist $m_0\in\mathbb{N}$ and constants $C,c>0$ such that, for $m\ge m_0$, $V\ge m$ and $r\ge0$,

$$
\mathbb{P}\left(\left|L(V,m)-V-2\sqrt{Vm}\right|
>r\widehat\sigma(V,m)\right)\le Ce^{-cr},
\qquad
\widehat\sigma(V,m)=\sqrt V\,m^{-1/6}
(1+\sqrt{m/V})^{2/3}.
$$

*Proof.* RSK identifies $L(V,m)+m-1$ with the largest particle of the Charlier ensemble with $m$ particles and parameter $V$. Its mass function is log-concave by [[2](#ref-2), Theorem 4 and Corollary 1]. The same is true after the integer shift by $m-1$.

Write $Z_{V,m}=(L(V,m)-V-2\sqrt{Vm})/\widehat\sigma(V,m)$. By (3.1), $Z_{V,m}$ converges to $\mathrm{TW}_{\mathrm{GUE}}$ along every sequence with $m\to\infty$ and $V\ge m$. Consequently, there are $A\ge1$ and $m_0$ such that

$$
\mathbb{P}(|Z_{V,m}|\ge A)\le\tfrac14,
\qquad m\ge m_0,\quad V\ge m.
$$

Indeed, failure of this assertion would produce a sequence contradicting (3.1).

Here is the elementary tail argument. For an integer-valued random variable $X$ with log-concave mass function, both $F(j)=\mathbb{P}(X\le j)$ and $S(j)=\mathbb{P}(X\ge j)$ are log-concave sequences. This follows by summing the mass function against the indicator of a half-line, or directly from its decreasing successive ratios. Suppose that $X$ has centre $b$ and scale $v\ge1$ satisfying the preceding quantile bound. Put $l=\lfloor b-Av\rfloor$, $r=\lceil b+Av\rceil$ and $d=r-l$. Then $F(l),S(r)\le1/4$ and $F(r),S(l)\ge3/4$. Concavity of the logarithms gives, for every integer $j\ge0$,

$$
F(l-jd)\le\tfrac14\,3^{-j},\qquad
S(r+jd)\le\tfrac14\,3^{-j}.
$$

The assertions are immediate when a tail is zero. Since $d/v\le2A+2$, these inequalities give a uniform exponential bound on $|(X-b)/v|$. Apply this with $X=L(V,m)$ and $v=\widehat\sigma(V,m)\ge1$.

∎

<a id="proposition-14-14"></a>

#### Proposition 14.14 (Compact convergence of Poisson LPP)

Let $T_n\to\infty$ and $K_n=T_n^{a+o(1)}$ with $0<a<1$. With the scales and centre in (14.5)–(14.8), there is a coupling with a directed landscape $\mathcal{L}$, preserving the joint law of the two Poisson fields at each $n$, such that, almost surely, for every compact $C\subset U$,

$$
\sup_{z\in C}|P_n(z)-\mathcal{L}(z)|
+\sup_{z\in C}|\widetilde P_n(z)-\mathcal{L}(z)|
\longrightarrow0.
$$

In particular, both Poisson fields converge locally uniformly to the directed landscape in this coupling.

*Proof.* We verify the lower-bound chaining criterion of [[5](#ref-5), Propositions 11.1 and 11.3] for the interpolated directed metrics $\widetilde P_n$. Corollary 13.3 of that reference supplies the required joint convergence of hypographs and evaluations on a countable dense set. Suppress $n$ and write $T=T_n$, $K=K_n$, $\ell=T/K$, $\sigma=\sigma_n$, $\tau=\tau_n$ and $\Lambda=\log(2+TK)$.

For $p=(x,s)$, let $p_j^+$ be a nearest point of $2^{-2j/3}\mathbb{Z}\times2^{-j}\mathbb{Z}$ whose time coordinate belongs to $[s+2^{-j},s+2^{1-j})$. Define $p_j^-$ in the same way, with time coordinate in $(s-2^{1-j},s-2^{-j}]$. Fix a deterministic rule for ties. Consecutive points in each chain have time separation comparable to $2^{-j}$ and spatial separation at most $C2^{-2j/3}$. In a bounded set there are at most $C2^{5j/3}$ different links at level $j$. We stop at

$$
J=\left\lfloor\frac34\log_2 K\right\rfloor.
$$

Consider a link with time increment $h\asymp2^{-j}$ and spatial increment $\xi$ satisfying $|\xi|\le Ch^{2/3}$, where $j\le J$. Its physical duration and number of Poisson rows satisfy

$$
V=Th+\tau\xi\asymp Th,\qquad
m=Kh+O(1)\asymp Kh\ge cK^{1/4}.
$$

Indeed, $|\tau\xi|/(Th)\le C(Kh)^{-1/3}=o(1)$ uniformly over these links. In particular, $V\ge m$ for all sufficiently large $n$. The additive centring of the interpolated metric is

$$
c_n=\beta_nV+\sqrt\ell\,Kh+O(\sqrt\ell).
$$

The $O(\sqrt\ell)$ term accounts for the half-integer row convention. The local fluctuation scale obeys $\widehat\sigma(V,m)\asymp\sigma h^{1/3}$. Moreover,

$$
|V+2\sqrt{Vm}-c_n|\le C\sigma h^{1/3}.
$$

To check the latter estimate, first replace $m$ by $Kh$, at cost $O(\sqrt\ell)$, and use the exact identity

$$
2\sqrt{VKh}-\frac V{\sqrt\ell}-\sqrt\ell\,Kh
=-\frac{(\sqrt V-\sqrt{Th})^2}{\sqrt\ell}.
$$

Its absolute value is at most $C\sigma\xi^2/h$; the row-rounding error is also at most $C\sigma h^{1/3}$ since $Kh\ge cK^{1/4}$. Endpoint marks cause a bounded additional error.

Lemma 14.13 therefore gives, for every $\varepsilon>0$,

$$
\mathbb{P}\left(\widetilde P_n(p_{j+1}^+,p_j^+)
<-\frac{\varepsilon}{j^2}\right)
\le C\exp\left\{-c\varepsilon\frac{2^{j/3}}{j^2}\right\},
$$

uniformly over $j\le J$ and starting points in a fixed bounded set. The same estimate holds for the backward links. The series

$$
\sum_{j\ge1}2^{5j/3}
\exp\left\{-c\varepsilon\frac{2^{j/3}}{j^2}\right\}
$$

converges. Thus the sums of negative link increments below any fixed coarse level tend to zero in probability as that level tends to infinity, uniformly in $n$.

It remains to control the terminal links $(p,p_J^+)$ and $(p_J^-,p)$, whose endpoints need not lie on a grid. Their physical durations are at most $H=CT2^{-J}$, and they traverse at most $CK2^{-J}$ rows. On the physical window corresponding to any fixed bounded set, with probability tending to one,

$$
Q_r((u,v])\ge v-u-C\{\sqrt{H\Lambda}+\Lambda\}
\quad\text{for all }r,u,v\text{ with }0\le v-u\le H.
$$

For completeness, restrict first to integer endpoints. There are $O(KT^2)$ intervals and rows to check, and the Poisson lower-tail inequality gives the assertion by a union bound. Rounding an arbitrary interval inward loses at most two units of its length. Increasing $C$ absorbs this loss and covers all intervals simultaneously.

A Poisson path can collect the marks of any one internal row and make its other row transitions at the endpoints. Consequently, the preceding bound and the additive centring give

$$
\inf_p\widetilde P_n(p,p_J^+),\quad
\inf_p\widetilde P_n(p_J^-,p)
\ge
-C\left\{
K^{2/3}2^{-J}
+K^{1/6}2^{-J/2}\sqrt\Lambda
+\frac{\Lambda}{\sigma}
\right\}
$$

with probability tending to one, where the infima range over the fixed bounded set. The right side tends to zero: its first two terms are $O(K^{-1/12})$ and $O(K^{-5/24}\sqrt\Lambda)$, and $\Lambda=O(\log K)$ in the stated regime.

These are the two hypotheses of [[5](#ref-5), Proposition 11.3]. Together with Proposition 11.1 and Corollary 11.5 there, they give convergence in the metrizable graph space. Apply Skorokhod's theorem and reconstruct each Poisson environment from its conditional law given the reference graph, as in the proof of Theorem 14.3. Graph convergence to the finite continuous field $\mathcal{L}$ implies uniform convergence on compact subsets of $U$ in this coupling. Finally, Lemma 14.8 writes $P_n=\widetilde P_n\circ\varrho_n+e_n$ on each compact set, with $\varrho_n\to\mathrm{id}$ and $e_n\to0$ uniformly. Continuity of $\mathcal{L}$ transfers compact convergence to $P_n$. A countable compact exhaustion of $U$ makes these assertions simultaneous for every compact subset.

∎

<a id="sec-14-6"></a>

### 14.6 Compact convergence of the deposition fields

The comparison can also be made uniform in the endpoints, although the argument below gives a smaller range than Theorem 14.3. Two features of the preceding proofs are useful. The contribution of the boundary rows in Theorem 3.1 is bounded deterministically, and the repair has a linear cost on the event that its runs are short. We use the first observation on coarse scales and the second on fine scales.

<a id="lemma-14-15"></a>

#### Lemma 14.15 (Separating the boundary contribution)

Fix $\varepsilon\in(0,1/2)$ and $b>0$. There are constants $C,A,B<\infty$ with the following property. Let $V\ge2$, $2\le m\le V$, $\lambda=\log(2Vm)$ and $\ell'=V/m$, and suppose

$$
\ell'\ge C\lambda^6,
\qquad (\ell')^{\varepsilon/2}\ge C\lambda^2.
$$

In the reflected representation of a deterministic rectangle, put

$$
R_0=C_R\sqrt m\,\lambda,\qquad
N_{\mathrm{bulk}}
=\sum_{\substack{1\le r<m\\\min(r-1,m-r)\ge R_0}}
\mathbf{1}_{\{\theta_r=0\}}.
$$

Then

$$
\begin{aligned}
\mathbb{E} N_{\mathrm{bulk}}
&\le C\lambda^B
\bigl[m(\ell')^{-1+\varepsilon}
+m^{3/4}(\ell')^{-1/2+\varepsilon}\bigr]
+Cm(Vm)^{-30}\log\ell'.
\end{aligned} \tag{14.12}
$$

There is an event $\mathcal{A}$ such that

$$
\mathbb{P}(\mathcal{A}^c)
\le e(V,m):=C(Vm)^{-20}
+C(Vm)^2\lambda^A(\ell')^{-b}, \tag{14.13}
$$

and, on this event, $D=L(V,m)-h_S^\circ(V,m)$ satisfies both

$$
\begin{aligned}
0\le D&\le C\lambda N_{\mathrm{bulk}}
+C\sqrt m\,\lambda^2+C\lambda^5,\\
0\le D&\le C(m\lambda+\lambda^5).
\end{aligned} \tag{14.14}
$$

The constants may depend on $\varepsilon,b$, but not on the rectangle.

*Proof.* In the proof of Theorem 3.1, sum the bounds only over $\min(q,p)\ge R_0$. This gives (14.12): the additional term $C\lambda^4(\ell')^{-1/2}$ is absorbed by its second term, and the errors from Proposition 11.1 and Lemma 10.3 have total at most $Cm(Vm)^{-30}\log\ell'$. There are at most $2R_0+2$ remaining rows, so $N_0\le N_{\mathrm{bulk}}+2R_0+2$ deterministically.

Choose $c_\star$ so that $b<b_{c_\star+1}$. Intersect the event $G_w\cap\{\max_j e_j<c_\star\}$ of Section 12 with the initial-condition comparison event of Theorem 3.3. Lemma 12.1, Corollary 12.5 and Theorem 3.3 give (14.13), after enlarging the constants. On this event, the first row of each repair run has $\theta_r=0$, and its length is at most $c_\star$. Thus Lemma 12.2 gives $L-h_F^\circ\le C\lambda N_0$. Adding $h_F^\circ-h_S^\circ\le C\lambda^5$ proves the first bound in (14.14). Alternatively, $\sum_j e_j^2\le c_\star\sum_j e_j\le c_\star m$ gives the second bound. Reflection transfers these assertions to the graphical kernels for every deterministic rectangle.

∎

<a id="theorem-14-16"></a>

#### Theorem 14.16 (Compact convergence of OSBD)

Let $T_n\to\infty$ and $K_n=T_n^{a+o(1)}$ with $0<a<3/5$, and use the normalization (14.5)–(14.6). On the graphical coupling, for every compact $C\subset U$,

$$
\sup_{z\in C}\{P_n(z)-B_n(z)\}\xrightarrow{\mathbb{P}}0.
\tag{14.15}
$$

There is consequently a coupling with a directed landscape $\mathcal{L}$, preserving the graphical joint law at each $n$, such that, for every compact $C\subset U$,

$$
\sup_{G\in\mathcal{I}}\sup_{z\in C}
|B_n^G(z)-\mathcal{L}(z)|\xrightarrow{\mathbb{P}}0. \tag{14.16}
$$

In particular, this holds for every sequence $G_n\in\mathcal{I}$.

*Proof.* Suppress $n$ and write $T,K,\ell,\sigma,\tau$ for the scales in (14.5), and $\Lambda=\log(2+TK)$. We first control short connectors uniformly over a fixed bounded set of space-time points.

*Choice of scales.* Choose $\alpha\in(1/2,2/3)$ and $\gamma\in(0,2/3)$ such that

$$
\begin{aligned}
\gamma&>\frac76-\frac1{2a},\\
\frac{13}{6}-\frac3{2a}+\alpha\gamma&<0,\\
\frac{17}{12}-\frac1a+\left(\alpha+\frac14\right)\gamma&<0.
\end{aligned} \tag{14.17}
$$

These choices are possible for every $a<3/5$. If $a>3/7$, let $\alpha$ decrease to $1/2$ and $\gamma$ decrease to $7/6-1/(2a)$. The last two expressions then tend to $11/4-7/(4a)$ and $55/24-11/(8a)$, which are negative for $a<7/11$ and $a<3/5$, respectively. If $a\le3/7$, take $\gamma>0$ sufficiently small. Fix $\varepsilon\in(0,1/2)$ so small that adding $\varepsilon(1/a-1)$ to each of the last two expressions in (14.17) leaves them negative. Finally choose

$$
\max\{2/3,\gamma\}<\eta
<\min\left\{\frac34,\frac1{3(1-\alpha)}\right\}.
$$

Put $h_j=2^{-j}$, $J_0=\lceil\gamma\log_2K\rceil$ and $J=\lfloor\eta\log_2K\rfloor$.

For $p=(x,s)$, round $x$ to a nearest point of $h_j^\alpha\mathbb{Z}$, and let $p_j^+$ and $p_j^-$ have this spatial coordinate and time coordinates

$$
h_j\bigl(\lceil s/h_j\rceil+1\bigr),\qquad
h_j\bigl(\lfloor s/h_j\rfloor-1\bigr),
$$

respectively. Fix a rule for spatial ties. A forward chain runs from $p$ through $p_J^+,p_{J-1}^+,\ldots$; a backward chain has the reversed order. Consecutive grid points have time separation $h\asymp h_j$ and spatial separation $|\xi|\le Ch_j^\alpha$. In a bounded set there are at most $Ch_j^{-(1+\alpha)}$ different links at level $j$. For $j\le J$, each physical link has

$$
V=Th+\tau\xi\asymp Th_j,\qquad
m=Kh+O(1)\asymp Kh_j\ge cK^{1-\eta},\qquad
V/m\asymp\ell. \tag{14.18}
$$

Indeed, $|\tau\xi|/(Th)\le CK^{-1/3}h_j^{\alpha-1}=o(1)$ by the choice of $\eta$. In particular, all these links are physically ordered for large $n$.

*Poisson increments.* The calculation in Proposition 14.14, with the row-rounding error retained, gives

$$
\widehat\sigma(V,m)\asymp\sigma h_j^{1/3},\qquad
|V+2\sqrt{Vm}-\chi_n|\le
C\sigma(h_j^{2\alpha-1}+h_j^{1/3})+C\sqrt\ell.
$$

The last term is absorbed by $C\sigma h_j^{1/3}$, since $\sqrt\ell/\sigma\asymp K^{-1/3}$ and $Kh_j\to\infty$. For every $u>0$, Lemma 14.13 therefore implies, once $j$ is sufficiently large in terms of $u$,

$$
\mathbb{P}\{P_n(\text{link})<-u/j^2\}
\le C\exp\{-cu\,2^{j/3}/j^2\}.
$$

The union bound is summable after multiplication by $C2^{(1+\alpha)j}$. Consequently the total negative Poisson increment along every chain below level $L$ tends to zero in probability as $L\to\infty$, uniformly in large $n$.

*Comparison on the grid.* Apply Lemma 14.15 to every link, with the same $\varepsilon,b$ and with its local $\lambda\le C\Lambda$. All its hypotheses hold uniformly by (14.18), since $\ell$ grows as a positive power of $K$. The probability of any exceptional event (14.13) tends to zero. To check this explicitly, there are at most $CK^{\eta(1+\alpha)}$ links,

$$
Vm\ge cTK^{1-2\eta}
=K^{1/a+1-2\eta+o(1)},\qquad Vm\le CTK,
$$

and $1/a+1-2\eta>7/6$. The contribution of $(Vm)^{-20}$ therefore vanishes. The other contribution vanishes upon choosing $b$ so large that

$$
b(1/a-1)>2/a+2+\eta(1+\alpha)+1.
$$

The same bounds show that the summed residual term $Cm(Vm)^{-30}\log\ell'$ in (14.12), including the Markov factors $C\lambda j^2/\sigma$, tends to zero.

On levels $L\le j\le J_0$, use the first estimate in (14.14). The deterministic contributions along a chain sum to at most

$$
\frac C\sigma\sum_{j=L}^{J_0}
(\sqrt{Kh_j}\,\Lambda^2+\Lambda^5)
\le C\frac{\sqrt K\,\Lambda^2+\Lambda^6}{\sigma}=o(1).
\tag{14.19}
$$

Here $\sqrt K/\sigma=K^{2/3-1/(2a)+o(1)}\to0$, since $a<3/5<3/4$. Only the bulk contribution requires Markov's inequality. For any fixed $u>0$, the probability that some coarse link has $C\lambda N_{\mathrm{bulk}}/\sigma>u/j^2$ is bounded, apart from a vanishing residual, by

$$
C_u\Lambda^{B'}\left[
\frac{K\ell^{-1+\varepsilon}}{\sigma}K^{\alpha\gamma}
+\frac{K^{3/4}\ell^{-1/2+\varepsilon}}{\sigma}
K^{(\alpha+1/4)\gamma}
\right]=o(1). \tag{14.20}
$$

Indeed, multiply (14.12) by the number of links and $j^2/\sigma$, and sum the resulting geometric series. The powers of $K$ in (14.20) are precisely the last two expressions in (14.17), with $\varepsilon(1/a-1)$ added, up to $o(1)$.

For $J_0<j<J$, use the second estimate in (14.14). Simultaneously for every chain, the sum of these finer comparison errors is at most

$$
C\frac{K2^{-J_0}\Lambda+\Lambda^6}{\sigma}=o(1), \tag{14.21}
$$

because its first term has power $7/6-1/(2a)-\gamma<0$. Combining (14.19)–(14.21) with the Poisson estimates controls all grid increments of $B_n$.

*Terminal connectors.* We still have to join an arbitrary $p$ to $p_J^+$, and $p_J^-$ to $p$. These links have duration at most $H=CTK^{-\eta}$ and traverse at most $CK^{1-\eta}$ rows. On the physical window under consideration, with probability tending to one, every Poisson gap has length at most $w=C\Lambda$, and

$$
Q_r([u,v))\ge v-u-C\{\sqrt{H\Lambda}+\Lambda\}
\quad\text{whenever }0\le v-u\le H. \tag{14.22}
$$

The gap estimate follows as in Lemma 12.1. For the second estimate, use Poisson lower tails and a union bound over integer endpoints and rows, then round arbitrary intervals inward. There are only $O(KT^2)$ integer intervals and rows to consider.

An OSBD path can make its successive arrival jumps in at most $mw$ units of physical time and then stay in its final row. Since $V/m\asymp\ell\gg\Lambda$, it reaches that row before the terminal time. Estimate (14.22) gives its weight at least $V-C\{m\Lambda+\sqrt{H\Lambda}+\Lambda\}$, uniformly over the terminal connectors. The centring satisfies

$$
\chi_n-V=2\sqrt{TK}\,h+(\beta_n-1)\tau\xi,
\qquad h\asymp K^{-\eta},\quad |\xi|\le CK^{-\alpha\eta}.
$$

It follows that their $B_n$-values are bounded below by minus

$$
C\left[
K^{2/3-\eta}+K^{1/3-\alpha\eta}
+\frac{K^{1-\eta}\Lambda}{\sigma}
+K^{1/6-\eta/2}\sqrt\Lambda+\frac{\Lambda}{\sigma}
\right]=o(1). \tag{14.23}
$$

All exponents are negative by our choices; for the third term use $a<1$ and $\eta>2/3$.

Concatenation of arrival-mark paths gives, whenever the physical points are ordered,

$$
B_n(p,q)\ge B_n(p,r)+B_n(r,q).
$$

The centring is additive, so this inequality has no rounding error. Summing along the chains, the preceding estimates prove that for every bounded set $D\subset\mathbb{R}^2$ and every $u>0$,

$$
\lim_{L\to\infty}\limsup_{n\to\infty}
\mathbb{P}\left\{
\inf_{p\in D}\min\{B_n(p,p_L^+),B_n(p_L^-,p)\}<-u
\right\}=0. \tag{14.24}
$$

*Passage to a compact set.* Fix a compact $C\subset U$, and let $D$ contain its endpoint projections and the grid points used above. For sufficiently large fixed $L$, every pair $(p_L^+,q_L^-)$ with $(p,q)\in C$ has time separation bounded away from zero. These pairs form a finite deterministic set $E_L$. Choose a compact $C'\subset U$ containing $C$ and all these sets $E_L$, for large $L$, and set

$$
R_{n,L}=\max_{z\in E_L}\{P_n(z)-B_n(z)\},\qquad
\omega_n(\delta)=
\sup_{\substack{z,z'\in C'\\|z-z'|\le\delta}}
|P_n(z)-P_n(z')|.
$$

Lemma 14.5 gives $R_{n,L}\to0$ in probability for each fixed $L$. Proposition 14.14 and continuity of its limit imply, for every $u>0$,

$$
\lim_{\delta\downarrow0}\limsup_{n\to\infty}
\mathbb{P}\{\omega_n(\delta)>u\}=0.
$$

Superadditivity yields

$$
B_n(p,q)\ge B_n(p,p_L^+)+B_n(p_L^+,q_L^-)+B_n(q_L^-,q).
$$

On the event that all the connectors in (14.24) are at least $-u$, we consequently have the direct graphical bound

$$
0\le\sup_{z\in C}\{P_n(z)-B_n(z)\}
\le\omega_n(Ch_L^\alpha)+R_{n,L}+2u.
$$

Let $n\to\infty$, then $L\to\infty$, and finally $u\downarrow0$. This proves (14.15) in the original graphical coupling.

For (14.16), use the coupling of Proposition 14.14 and reconstruct the Poisson environments conditionally as in the proof of Theorem 14.3. Form the OSBD fields from these environments; their graphical joint laws, and hence (14.15), are preserved. Since $B_n\le B_n^G\le B_n^F\le P_n$ simultaneously for all $G\in\mathcal{I}$, (14.15) and $P_n\to\mathcal{L}$ locally uniformly imply (14.16). Its supremum over $G$ is measurable: for absolute deviations from $\mathcal{L}$, the two extremal profiles $S,F$ already attain the largest value.

∎

<a id="remark-14-17"></a>

#### Remark 14.17 (Range of the compact convergence result)

Theorem 14.16 proves locally uniform convergence for $a<3/5$. Hypograph convergence and convergence of optimal paths continue to hold throughout $a<9/13$. The argument above does not settle locally uniform convergence when $3/5\le a<9/13$: the bulk Markov estimate in (14.20) loses a power when summed over the endpoint grid. The threshold $3/5$ is a restriction of this proof, not a claim that uniform convergence fails beyond it. The conclusion remains about the restarted fields associated with $\mathcal{I}$, rather than arbitrary macroscopic initial profiles for the KPZ fixed point.

<a id="sec-15"></a>

## 15 Further questions

The comparison of initial conditions holds throughout the near-axis regime $a<1$. Extending the fluctuation result therefore requires a better understanding of $L-h_F$. A variance estimate would allow us to replace the present centering by one that includes the mean comparison error.

<a id="proposition-15-1"></a>

#### Proposition 15.1 (Recentering by the mean error)

Let $k=t^{a+o(1)}$, where $0<a<1$, and set $\mu_F=\mathbb{E}[L(t,k)-h_F(t,k)]$. If $\operatorname{Var}(L-h_F)=o(\sigma_{t,k}^2)$, then, under the graphical coupling,

$$
\sup_{G\in\mathcal{I}}
\frac{|L(t,k)-h_G(t,k)-\mu_F|}{\sigma_{t,k}}
\xrightarrow{\mathbb{P}}0.
$$

Consequently, for every sequence $G=G_t\in\mathcal{I}$,

$$
\frac{h_G(t,k)-t-2\sqrt{tk}+\mu_F}{\sigma_{t,k}}
\Longrightarrow\mathrm{TW}_{\mathrm{GUE}}.
$$

*Proof.* The difference $L-h_F$ is bounded by the total number of marks in the $k$ rows during $[0,t]$, so its mean and variance are finite. Chebyshev's inequality gives $(L-h_F-\mu_F)/\sigma_{t,k}\to0$ in probability. Choose $c_\star$ so that $b_{c_\star+1}>2(1+a)/(1-a)$ and then choose $b$ between these two quantities. Theorem 3.3 gives

$$
\sup_{G\in\mathcal{I}}\frac{h_F-h_G}{\sigma_{t,k}}
\xrightarrow{\mathbb{P}}0,
$$

because $\Lambda^5=o(\sigma_{t,k})$. The triangle inequality proves the first assertion. The Poisson LPP limit (3.1), together with $\widehat\sigma(t,k)/\sigma_{t,k}\to1$, proves the second.

∎

For $a<9/13$, the present estimates imply $\mu_F=o(\sigma_{t,k})$. To check the expectation, choose $c_\star$ and $b$ so that $3(1+a)/(1-a)<b<b_{c_\star+1}$, and let $A$ be the good event used in the proof of Theorem 3.2. If $M_{\mathrm{tot}}\sim\operatorname{Poisson}(kt)$ is the total number of marks, then (12.6), Theorem 3.1 and Cauchy–Schwarz yield

$$
\begin{aligned}
\mu_F
&\le\mathbb{E}[(L-h_F^\circ)\mathbf{1}_A]
+(\mathbb{E} M_{\mathrm{tot}}^2)^{1/2}\mathbb{P}(A^c)^{1/2}\\
&\le C_\varepsilon R_\varepsilon(t,k)\Lambda^{B_\varepsilon}
+2kt\,\varepsilon_{t,k}^{1/2}.
\end{aligned}
$$

The first term is $o(\sigma_{t,k})$ by Lemma 14.1. The second even tends to zero, since its square is bounded by a negative power of $kt$ plus a logarithmic factor times $(kt)^3\ell^{-b}=t^{3(1+a)-b(1-a)+o(1)}$.

The simulations reported in this draft suggest that $\operatorname{Var}(L-h_F)$ has the same order as its mean, approximately $k/\ell$. If one could prove

$$
\operatorname{Var}(L-h_F)\le C\Lambda^C(1+k/\ell),
$$

Proposition 15.1 would give a Tracy–Widom limit with the corrected centering for every $0<a<6/7$. Indeed, $(k/\ell)/\sigma_{t,k}^2=t^{7a/3-2+o(1)}$. This variance bound remains open.

Our arguments also leave open the regime $k\asymp t$. They use polynomial growth of $\ell=t/k$ in the stationary comparison, in the windows of the dyadic argument and in the union bound over terminal boxes. New estimates would be needed when $\ell$ stays bounded.

<a id="references"></a>

## References

<a id="ref-1"></a>

**[1]** Yu. Baryshnikov. GUEs and queues. *Probability Theory and Related Fields* **119** (2001), 256–274.

<a id="ref-2"></a>

**[2]** J. Baslingker, M. Krishnapur and M. Madiman. *Log-concavity in one-dimensional Coulomb gases and related ensembles*. arXiv:2412.15116v2 (27 January 2026), Theorem 4 and Corollary 1.

<a id="ref-3"></a>

**[3]** D. Dauvergne, M. Nica and B. Virág. *Uniform convergence to the Airy line ensemble*. arXiv:1907.10160v3 (2023), Corollary 6.5.

<a id="ref-4"></a>

**[4]** D. Dauvergne, J. Ortmann and B. Virág. *The directed landscape*. arXiv:1812.00309v7 (2022), Theorems 1.3 and 1.7, Definition 10.1 and Theorem 10.9.

<a id="ref-5"></a>

**[5]** D. Dauvergne and B. Virág. *The scaling limit of the longest increasing subsequence*. arXiv:2104.08210v3 (2022), equations (6.1)–(6.3), Lemma 7.3, Proposition 8.1, Theorem 8.5, Propositions 11.1 and 11.3, Corollaries 11.5 and 13.3, and Example 13.13.

<a id="ref-6"></a>

**[6]** S. Fallat, S. Lauritzen, K. Sadeghi, C. Uhler, N. Wermuth and P. Zwiernik. Total positivity in Markov structures. *Annals of Statistics* **45** (2017), 1152–1184; arXiv:1510.01290v2, Proposition 3.4(ii).

<a id="ref-7"></a>

**[7]** P. Groisman, A. F. Ramírez, S. Saglietti and S. Zaninovich. *GUE fluctuations near the axis in one-sided ballistic deposition*. arXiv:2504.15837v2 (2025), Theorem 1.1, Propositions 2.3–2.4 and Lemma 2.7.

<a id="ref-8"></a>

**[8]** J. Gravner, C. A. Tracy and H. Widom. Limit theorems for height fluctuations in a class of discrete space and time growth models. *Journal of Statistical Physics* **102** (2001), 1085–1132.

<a id="ref-9"></a>

**[9]** L. Gross. Logarithmic Sobolev inequalities. *American Journal of Mathematics* **97** (1975), 1061–1083.

<a id="ref-10"></a>

**[10]** S. Karlin and J. McGregor. Coincidence probabilities. *Pacific Journal of Mathematics* **9** (1959), 1141–1164.

<a id="ref-11"></a>

**[11]** J. Komlós, P. Major and G. Tusnády. An approximation of partial sums of independent RV's, and the sample DF. I. *Zeitschrift für Wahrscheinlichkeitstheorie und Verwandte Gebiete* **32** (1975), 111–131.

<a id="ref-12"></a>

**[12]** G. Last and M. Penrose. *Lectures on the Poisson Process*. IMS Textbooks, vol. 7. Cambridge University Press, 2018. Theorem 4.1.

<a id="ref-13"></a>

**[13]** M. Ledoux and B. Rider. Small deviations for beta ensembles. *Electronic Journal of Probability* **15** (2010), 1319–1343. Theorem 1 and equation (1.4).

<a id="ref-14"></a>

**[14]** P. Massart. The tight constant in the Dvoretzky–Kiefer–Wolfowitz inequality. *Annals of Probability* **18** (1990), 1269–1283.

<a id="ref-15"></a>

**[15]** E. Nelson. The free Markoff field. *Journal of Functional Analysis* **12** (1973), 211–227.

<a id="ref-16"></a>

**[16]** N. O'Connell. A path-transformation for random walks and the Robinson–Schensted correspondence. *Transactions of the American Mathematical Society* **355** (2003), 3669–3697; arXiv:math/0203177v3. Theorems 6.6, 7.1 and 8.1.

<a id="ref-17"></a>

**[17]** N. O'Connell and M. Yor. A representation for non-colliding random walks. *Electronic Communications in Probability* **7** (2002), 1–12. Theorems 3 and 5.

<a id="ref-18"></a>

**[18]** M. Reitzner. Poisson point processes: large deviation inequalities for the convex distance. *Electronic Communications in Probability* **18** (2013), no. 96. Theorem 1.1.
