# Doubling from tight spatial maxima and two nonvanishing tails

Use the laws, profiles and notation in [266](../266-maximum-quantile/proof.md). On an open set of slopes assume, locally uniformly,
$$
 \begin{split}
     &\lim_{B\to\infty}\sup_{d,\ l\in\mathbb N_{>0}}
                \mathbb P\{M_l^d>B\sqrt l\}=0,
           \qquad M_l^d=\max_{|j|\le l}(Z_j^d(0)-Z_0^d(0)),\\
     &\text{for each }a>0\text{ and all sufficiently large }l,
      \qquad \min_{\pm}\mathbb P\{\pm(Z_l^d(0)-Z_0^d(0))>a\sqrt l\}
                                                  \ge c_a>0 . \tag{TD1}
 \end{split}
$$
In the supremum $d$ ranges over the compact under consideration and $l$ over positive integers. Under the first condition the second holds if the absolute centered single increments divided by $\sqrt l$ are uniformly integrable, by (B11) of [138](../138-bounded-theorem/proof.md).

**Theorem.** Under (TD1) the velocity variation doubles locally,
$$
           m(d,2h)\le C m(d,h)\qquad(0<h\le h_0).             \tag{TD2}
$$
In particular if the weak second-moment estimate
$$
              \mathbb P(|Z_l^d(0)-Z_0^d(0)|>u)\le C l/u^2    \tag{TD3}
$$
holds together with just tightness of the upper maxima as in the first part of (TD1), then (UM1) and the full Brownian conclusion hold locally by [261 §2](../261-maximum-criterion/proof.md) and [253](../253-one-condition/proof.md). This use of (TD3) does not presume the existence of limiting second moments.

Assume for a contradiction that there is a sequence as in [260](../260-doubling-maximum/proof.md) on a compact enlargement, with
$$
        h\to0,\quad m(d,h)/R_*\to0,\quad R_*=m(d,2h),\quad
        A=1/h,\quad W=A^2,\quad N=W/R_* .
$$
Work in physical coordinates as in that proof. Set $v=v(d)$, $x=(i-vt)/W$ and $P_e(i,t)=B^e((i,t-i),0)+ei+b(e)t$, $P=P_d$. Use initial charge, omitting the last vertex. For every fixed $K$ the estimates of 266 at $d$ hold through time $K N$ eventually with constants independent of $K$. The maximum and the characteristic centered height in (MQ2) are tight in units of $A$ on fixed width windows and at fixed stations respectively. More precisely the maxima on radius $L W$ cost $O_{\mathbb P}(\sqrt L\,A)$ uniformly in $L\ge1$. The bounds at any given probability in (MQ2) and (MQ4) follow from 266 §2 and (TD1). An absolute height increment at a single fixed displacement also obeys the tight spatial bound by translation.

## 1. Producing a crossing without the expectation of a terminal correction

We prove (MX12) of 260 for $T=\lceil K N\rceil$ with a sufficiently large fixed $K$. Use (MQ3) for the ordinary upper bounds and the fixed one-end extensions of 266 §3. The crossing count in 260 §1 gives the following alternative, with constants independent of $K$.

* With probability at least $\eta$ there is a full path with
$$
             |x_{\rm start}|\le L_0,\quad c_0\le|\Delta x|\le L_0,
                               \quad R_d/A>-M .                \tag{TD4}
$$
Here $\eta,c_0>0$ and $L_0,M$ are fixed.
* Otherwise
$$
       \mathbb E\left(\sup_{\pi:(0,0)\to(\cdot,T)}
                            (R_d/A+10|\Delta x|)\right)^+\le C_* .
                                                               \tag{TD5}
$$

To check the changed constants in that count, use $M_0=40D_0$ and the same $D_0$ as there. With the increased penalty the cost before the capped terms in that proof is $-M_0 l+10(l+1)D_0$, and the trivial bound at $n\le l<2n$ is $20D_0 n+U_0^+$. The $n^{1-3\gamma}$ exceptional estimate and the $5/2$ moment are both available by (MQ3) at every translated unit bin. The means of the capped terms are still bounded in sum by $lD_0+C$ when the probability of a crossing is small. The positive margin $40-10-(\exp(1)-1)$ gives the same summable exponential bound on the independent sums. Thus only the ordinary upper test and the extensions are required for this alternative.

We contradict (TD5) in probability. By reflection suppose $v-v(d+2h)\ge R_*/2$. Put $a=d+2h$ and for $a\le s\le a+h$ put
$$
          D(s)=T(v-v(s)),\qquad D_0'=D(a)\ge K W/2 .
$$
By the interval choice in [265 §1](../265-one-sided-origins/proof.md) with $p=2$, for any fixed small $\delta>0$ there are $e,\rho$ with $[e-\rho,e+\rho]\subset[a,a+h]$ and, writing $D=D(e)$,
$$
             T m(e,\rho)\le\delta D,\qquad
             \rho\ge c\delta h\sqrt{D_0'/D}.                  \tag{TD6}
$$
Here $D(s)=D_0'+T(v(a)-v(s))$ as required there. At $e$ take a recovering path from the origin to time $T$. Its endpoint station $y$ satisfies
$$
                   |y-Tv(e)|\le D/4
$$
outside probability $1/20$. Indeed use (AC2) of [264](../264-characteristic-center/proof.md) at $\beta=1/2$ with the fixed quantile from (TD1). The radius there divided by $D$ is at most $C(B^2/(\delta^2 K)+\delta)$. Take $\delta$ small enough and then $K$ large enough. The change to the physical convention simply follows a recovering path from the initial point instead of a maximizing ancestry into the end.

At this same label, (MQ2) with radius $\rho$ bounds the centered height at the nominal displacement by $C(\rho^{-1}+\sqrt{T m(e,\rho)})\le C'\sqrt D$ in absolute value except for probability $1/20$. The upper spatial adjustment over the window of the endpoint is at most $C''\sqrt D$ outside another such error by (TD1). Thus with probability at least $4/5$, this path satisfies
$$
      R_e\ge-C_6\sqrt D,\qquad
          3D/4\le |y-Tv|\le 5D/4 .
$$
Here $C_6$ is independent of $K$ once $\delta$ is fixed. By convexity of $b$,
$$
 R_d=R_e+(e-d)(y-Tv)+T[b(e)-b(d)+(e-d)v]
                    \ge -C_6\sqrt D-15hD/4 .
$$
It follows that $R_d/A+10|\Delta x|\ge (15/4)D/W-C_6\sqrt{D/W}$ on this event. Since $D/W\ge K/2$, this contradicts (TD5) for a fixed sufficiently large $K$. Reflection when the other half of $R_*$ is larger preserves the score by exchange of the axes, negates the centered transverse coordinate and transfers the fixed probability bounds. This proves (TD4).

## 2. Repeated bounded tests

As in 260 §2, we claim that for some $\gamma_*>0$ and each fixed $L$ there is probability at least $p_L>0$ eventually of the event
$$
                 R_d/A\le-\gamma_*
             \quad\text{for every full path from }|x|\le L .    \tag{TD7}
$$
We give the argument to check the weaker spatial and temporal assumptions. If the assertion fails, by the covering and positive association argument there one can pass to a subsequence with $\epsilon_n\downarrow0$ on which a path from $|x|\le\epsilon_n$ of normalized score $>-\epsilon_n$ exists with probability tending to one. Choose it by the slab only with a fixed measurable rule. Write $a=\lfloor vT\rfloor$ and $D_n$ for the terminal displacement relative to $a$ divided by $W$, set to zero on failure. These variables are tight by (MQ3).

In $k$ successive slabs for fixed $k$, translate the choice to the preceding end, using displacement $a$ on failure. The final station is $Y=ka+W\sum_{l=1}^k D_{n,l}$ with independent copies. The positive adjustment for each chosen start relative to its center tends to zero in probability in units of $A$ by (TD1) at lengths at most $\epsilon_n W$. The center only uses earlier layers, independent of the profile differences at that cut. Use the upper window maximum to allow the selected displacement. Thus with probability tending to one
$$
     (P(0,0)-P(ka,kT))/A\ge
             (P(Y,kT)-P(ka,kT))/A-o_{\mathbb P}(1).
$$
The left side is tight uniformly in the sense that its limiting upper tail as $n\to\infty$ is bounded by a common function tending to zero for every fixed $k$. This follows by (MQ2) at each fixed error and the vanishing rounding cost, at most $k$ stations tested at fixed $k$. The terminal profile is independent of all slabs. On $|\sum_l D_{n,l}|>B$, $B\ge1$, the conditional probability of the terminal difference divided by $A$ exceeding $\sqrt B$ is bounded below by a common positive constant using (TD1). Therefore for every weak limit $D_\infty$ the sums of $k$ independent copies form a tight family over $k$. Indeed apply the open set bound and the upper tail just obtained at threshold $\sqrt B/2$. The characteristic function argument of 260 forces $D_\infty=0$ almost surely. This proves $D_n\to0$ in probability.

Use (TD4) and the finite grid construction of 260 §2. For clarity, take centers on a fixed grid of mesh smaller than $c_0/16$ in a fixed enlargement of $[-L_0,L_0]$, rounding to stations. With probability tending to one every center supplies the preceding near-zero path with terminal displacement relative to its center plus $a$ smaller than $c_0 W/16$. Also every full path from $|x|\le L_0$ has score at most $C_0 A$ except on probability $\eta/4$, by (MQ3) on finitely many unit bins. Intersect these events with (TD4), of resulting probability at least $\eta/2$ eventually. A grid path whose center lies between $c_0/4$ and $c_0/2$ scaled units from the crossing start towards its displaced end must meet the crossing. Switching their tails and using the $C_0 A$ upper bound gives a path from that same grid path start with score at least $-(M+C_0+1)A$ and end at least $c_0 W/8$ from the grid center plus $a$.

At some deterministic center $i$ the probability of the extra path is bounded below, by the fixed grid size. The near-zero path gives $X_i^- \to0$ in probability for $X_i=(P(i,0)-P(i+a,T))/A$. The initial correction again uses the upper maximum. At the terminal cut the chosen displacement is $o_{\mathbb P}(W)$ independently of the profile, so use the tight single increment in both signs after restricting to $o(W)$ or first to $\delta W$ and sending $\delta\downarrow0$. The second path has conditional probability bounded below of a terminal increment exceeding $(M+C_0+3)A$ by the second part of (TD1). Thus $\mathbb P(X_i\ge1)\ge c_1>0$ eventually.

Repeat this last test on $k$ consecutive slabs with deterministic centers $i,i+a,\ldots,i+(k-1)a$. The count of terms at least one has mean at least $k c_1$, so it is at least $k c_1/2$ with probability at least $c_1/2$ since the count is at most $k$. Outside a vanishing probability at fixed $k$, every term exceeds $-c_1/4$. Consequently the telescoping sum exceeds or equals $k c_1/4$ with limiting lower probability at least $c_1/2$. This contradicts the common tightness bound proved above for large $k$. We have proved (TD7).

## 3. Restricting the final test to a fixed strip

Let $t_*=kBT$, using here positive integers $B,k$ for a group size and count. The following estimates hold eventually for every such fixed choice, with common constants independent of those choices. A recovering path at $d$ from zero over the entire duration has endpoint within $C W$ of $\lfloor vt_*\rfloor$ with probability at least $19/20$ by (AC2) of 264. Its score is at least $-C' A$ outside total error $3/20$ by (MQ2) and (TD1) for the upper terminal correction. By (MQ3) applied over the entire duration and increasing constants, its diameter in $x$ is bounded by some fixed $F\ge1$ outside total error $1/5$. This last bound follows because $R_d/A+\kappa\operatorname{diam}_x\pi$ is bounded above with probability at least $19/20$ for every such path. The time condition holds since $t_*m(d,h)/W\to0$ for all these fixed choices.

Let $E$ be the event of an ordinary full path from the origin inside $|x|\le F$ with $R_d/A\ge-C'$. Thus $\mathbb P(E)\ge4/5$. For each group of $B$ slabs, impose in each of its slabs (TD7) for $L=F+1$, translating the strip by rounding the local origin. This group event has probability at least $p_{F+1}^B$. The group events are independent. From (MQ3) on the prefix starting at zero and on the suffix starting in the fixed strip, outside probability $1/5$ both scores divided by $A$ are at most $C_F$ for all possible such paths. The required finite cover of starts has size depending only on $F$. These tests are independent of the selected group and include empty pieces with score zero. Take $B$ fixed so large that $2 C_F-B\gamma_*<-C'$. Then the conditional probability of $E$ given each group event is at most $1/5$.

Apply Bessel's inequality to the centered indicator of $E$ with the independent centered group indicators. A group event of probability $p$ has indicator variance at most $p$ and absolute covariance with $\mathbf1_E$ at least $(3/5)p$. Thus
$$
                    1\ge k(3/5)^2 p_{F+1}^B .
$$
Choosing $k$ large and then going far enough down the sequence is impossible. This proves (TD2). The last assertion follows since (TD3) supplies uniform integrability and is exactly the other input of the upgrade in 261 §2. $\square$
