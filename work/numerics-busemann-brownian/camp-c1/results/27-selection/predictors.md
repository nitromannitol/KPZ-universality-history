# Predictions from distant rows at a single horizontal mean

Use [the notation of Theorem 1](selection.md), for the independent uniform model at one horizontal mean $a>1/2$. Assume
$$
 \Lambda(N)/\Lambda(n)\ge c_0(N/n)^\chi
 \quad(N\ge n\ge1),\qquad 0<\chi<1,\quad c_0>0.
 \tag{SL10}
$$
By Theorem 1 this holds with $\chi=1/3$ at the selected points (SL1). It also holds under $E|S_n|\asymp n^\alpha$ at this mean alone, for $0<\alpha<1$, with $\chi=\alpha$, by [20, (PF2)–(PF3),(PF14)](../20-profile/proof.md). Here $S_n=B_a(0,n e_1)-a n$ for the cocycle from [20](../20-profile/proof.md). Let
$$
 I_i=B_a(i e_1,(i+1)e_1),\qquad X_i=I_i-a,\qquad
 \mathcal F_T=\sigma(\omega_{(x,t)}:t\ge T),\qquad
 U_T Z=E[Z\mid\mathcal F_T].
$$
The operator $U_T$ here is a conditional expectation. The free score in a slab is denoted by $U_i^T$ as in [19](../19-tilts/basic.md). Let $I_i'$ be the increments obtained by replacing the rows at and above $T$ by independent copies. Write $W=w_T$, $A=A_T$.

**Theorem 2. Author claim under (SL10).** There is a unique contact $\rho$, and for some $\delta>0$ and every $T\ge H\ge1$,
$$
 c(T/H)^\delta\le w_T/w_H\le C(T/H)^{1-\delta}.
 \tag{SL11}
$$
For every $q\ge1$ finite,
$$
 \left\|E[|I_i-I_i'|\mid\mathcal F_T]\right\|_q
 \le C_q A/W\qquad (T\ge1,\ i\in\mathbb Z).
 \tag{SL12}
$$
Let $F,G$ be functions of the centered increments on two fixed finite sets $J,K$ with coordinate Lipschitz constants $L_i$ and $M_j$, respectively. Write $L=\sum_{i\in J}L_i$, $M=\sum_{j\in K}M_j$. For $T\ge1$ and distance $D=\min_{i\in J,j\in K}|i-j|\ge1$,
$$
 \|U_T F-E F\|_q\le C_q L A/W,\qquad
 |\operatorname{Cov}(F,G)|\le C L M\,\Lambda(D)^2/D^2 .
 \tag{SL13}
$$
All constants may depend on a compact mean interval containing $a$ and on the two constants in (SL10). In particular at each single mean satisfying (GT1) of [22](../22-gaussian/proof.md) we have $|\operatorname{Cov}(X_0,X_j)|\le C/j$ for $j\ge1$.

The bounds follow by comparing an interval of starts to two fixed terminal columns. The random paths select their columns, but the integrated cost of the comparison between fixed columns is deterministic. We first need polynomial control of the cost of columns a large multiple of $W$ from the characteristic one. The moment assumption at a single label is replaced by (SL10) throughout.

## Proof

**Step 1. Growth of the width.** Take $\beta<1$ from [19, (TU21)](../19-tilts/proof.md) and [20, (PF2)](../20-profile/proof.md) with $\beta\ge\chi$. The comparison (PF4) and (SL10) put all heights in (NY2) with one $B$ for a fixed $\alpha<\min(\chi,1/3)$. Thus (SL9) from [the record estimate](../26-records/smooth.md) and (PF16) gives
$$
 T/H\le C(w_T/w_H)(A_T/A_H)^2
       \le C'(w_T/w_H)^{1+2\beta}
 \tag{SL14}
$$
first at multiples of large $H$ and then for all $T\ge H$ as in Theorem 1, Step 4. This proves the lower power.

For the upper power write $s_H=A_H/H$. At every large $H$, [26, (NY3)](../26-records/record-cost.md) gives $|\psi_a'|\le C A_H/w_H$ on the whole sublevel at $2 s_H$. Both outer endpoints are interior. Increasing the level from $s_H$ to $2s_H$ therefore adds at least $c w_H/H$ in length on each side. By (TU1)
$$
 \ell_a(2s_H)\ge (1+c')\ell_a(s_H).
$$
For every sufficiently small $s>0$ there is a large dyadic $H$ with $s\le s_H\le C s$, by taking the last dyadic height with $s_H\ge s$ and using $A_H\le C A_{2H}$ and $s_H\to0$. Thus $\ell_a(2 C s)\ge(1+c')\ell_a(s)$. Iteration gives $\ell_a(u)/\ell_a(v)\le C (u/v)^\zeta$ for some $\zeta>0$ and all small $u\le v$. This gives a unique contact and (SL11) by $s_T/s_H\le C(T/H)^{-\eta}$ in [19, (TU14)](../19-tilts/height.md) and (TU1), enlarging constants for bounded heights or bounded ratios. For bounded $H$ compare with a sufficiently large fixed height.

**Step 2. Deterministic endpoints.** Put $a_T(d)=-E R_0^T(d)$. For a fixed constant $P<\infty$ we have
$$
 0\le a_T(d)\le C A(1+|d-\rho T|/W)^P\quad(d=0,1,\dots).
 \tag{SL15}
$$
At every large $h$ the interval $|d-\rho h|\le c_1 w_h$ lies inside $h\psi_a(d/h)\le A_h$ for sufficiently small $c_1>0$. Indeed each boundary point is at distance at least $c w_h/h$ from $\rho$ by (NY3). The mean cost there is bounded by $C A_h$ by the second part of (NY3).

Set $L_0=1+|d-\rho T|/W$ and take $k=\lceil(C_* L_0)^{1/\delta}\rceil$. If $T/k$ is sufficiently large, split the height into $k$ slabs of heights $h$ equal to $\lfloor T/k\rfloor$ or $\lceil T/k\rceil$. At the intermediate cumulative heights $r$ prescribe column $\lfloor rd/T\rfloor$. Each displacement differs from $\rho h$ by at most $1+L_0 Wh/T$. By (SL11) this is at most $1+C L_0 k^{-\delta} w_h$, at most $c_1 w_h$ by the choice of $C_*$ and $w_h\to\infty$. Concatenation and (TU1) give $a_T(d)\le C k A$. Otherwise $T\le C k$, and $a_T(d)\le C(T+d)\le C' k L_0$ by the nonnegative weights and $W\le C T$. This proves (SL15). By (TU4), (TU2), at those endpoints also
$$
 \|R_0^T(d)\|_q\le C_q A(1+|d-\rho T|/W)^P .
 \tag{SL16}
$$
Indeed the positive part is dominated by the positive free score and the negative part has an exponential tail at its absolute first moment scale.

**Step 3. Bracketing by two fixed columns.** Use a pair of fields agreeing below row $T$, each marginally a product field. Let $Y_i,Y'_i$ be the two first entrance columns into row $T$ of the recovering paths from $(i,0)$. For $i=0$ put
$$
 R=1+W^{-1}\max_{i=0,1}\max(|Y_i-\rho T|,|Y_i'-\rho T|).
$$
For $l\ge1$ with $l W\le c_* T$ take $y_\pm=\lfloor\rho T\pm2 l W\rfloor$ where $c_*$ is small and $T$ large. On $R\le l$, both centered increments lie between
$$
 D(y_+)\quad\text{and}\quad D(y_-),\qquad
 D(y)=R_0^T(y)-R_1^T(y).
$$
In fact $D$ is nonincreasing for $y\ge1$ by crossing. In each field, use the entrance from 0 as a competitor from 1 for the upper bound and the entrance from 1 as a competitor from 0 for the lower bound. Both are accessible since $y_-\ge1$. The centered top reward cancels from each comparison. Consequently, with $Z=|I_0-I'_0|$,
$$
 E[ Z\mathbf1_{\{R\le l\}}\mid\mathcal F_T]\le E[D(y_-)-D(y_+)]\le C l^P A/W .
 \tag{SL17}
$$
Here $\mathcal F_T$ is from the first field. The lower rows are independent of it. The last inequality follows by $E D(y)=a_T(y-1)-a_T(y)$ and convexity of $a_T$ from [19, Step 1](../19-tilts/basic.md). Each first difference lies between secants using $W$ columns on its left and right. Apply (SL15) and nonnegativity on their endpoints, decreasing $c_*$ if needed to keep all columns nonnegative.

We verify an estimate on a whole translated interval that does not require joint stationarity of the two fields. For $0\le i<W$ let $Z_i=|I_i-I'_i|$ and let $R_i$ be the analog of $R$ measured from $i+\rho T$. Then
$$
 \left\|\sum_{0\le i<W}Z_i\right\|_q\le C_q A,
 \qquad
 \mathbb P\{\max_{0\le i<W}R_i>l\}\le C e^{-c l^\eta}\quad(l\ge1).
 \tag{SL18}
$$
For the probability use (PF16) at the extreme starts $0,W$ in both fields and ordering of the paths in each. For the norm use [(VC3)](../../checks/r24/variation.md), [checked here](../../checks/helper-10b.md). Alternatively, on $\max R_i\le l$ take the same endpoints $\lfloor\rho T\pm3 lW\rfloor$ for all starts and telescope the bracket differences. The four scores remaining at starts $0,W$ have $2q$ norm at most $C_q l^P A$ by (SL16). On dyadic ranges for $\max R_i$ use Hölder with the probability estimate. This applies until $l W\le c_* T$. Beyond the last such range the crude $2q$ norm $C_q W$ from (PF3) at unit length suffices because $T/W\ge c T^\delta$ by (SL11). Bounded heights are absorbed by increasing constants.


For the independent replacement in (SL12) the pair is jointly stationary. By averaging over $W$ sites and applying (SL18),
$$
 E[Z\mathbf1_{\{R>l\}}]\le C(A/W)e^{-c l^\eta}.
$$
On $l/2<R\le l$, the conditional expectation of the restricted $Z$ is nonnegative, bounded by (SL17), with first norm given by this last estimate at $l/2$. Interpolation gives $q$th norm at most $C_q (A/W) l^P e^{-c_q l^\eta}$. Sum over dyadic $l$ up to $c_* T/W$, using (SL17) directly for $l=1$. Again use the unit moments and (SL11) on the remainder. This proves (SL12). The copy $F'$ is independent of $\mathcal F_T$, so the triangle inequality gives the first conclusion of (SL13).

**Step 4. Spatial separation.** We give details of the localization with a random shift used in [the covariance comparison (DP14)–(DP15)](../../notes/direction/decay.md). For dyadic $T\ge1$ put $V_T=U_T-U_{2T}$. Include $V_0=U_0-U_1$ with $A=W=1$ in this step. Then
$$
 \operatorname{Cov}(F,G)=\sum_T E[V_T F\,V_T G],\qquad
 \|V_T F\|_q\le C_q L A/W ,
 \tag{SL19}
$$
and the same bound with $G,M$. Indeed both observables are measurable in the weights at and above row zero, and approximation by finitely many weights gives convergence of their upper conditional means in second norm to their expectations. Use orthogonality and the first conclusion of (SL13). The case $T=0$ uses the triangle inequality after subtracting the value of $F$ at the zero vector.

For $D\ge64W$ let $k$ be independent uniform on the integers from 0 to $W-1$. In rows $T,\ldots,2T-1$, or just row zero for $T=0$, keep the sites within horizontal distance $D/4$ of some $i+k+\rho r$ on row $r$ for $i\in J$. Replace the remaining sites of those rows by independent uniforms. Let $\widetilde V_T F$ be $V_T F$ computed with this field. We claim for each $s>0$
$$
 \|V_T F-\widetilde V_T F\|_2\le C_s L(A/W)(W/D)^s .
 \tag{SL20}
$$
The difference is a conditional integral of the difference of the two $F$ values with identical rows below $T$, since the upper term at $2T$ does not change. For a fixed $i\in J$, the expected absolute change of $I_i$ is at most $C_s (A/W)(W/D)^s$. To see this, translate all sites by $-k$ in the horizontal coordinate. The resampling region becomes deterministic and the tested sites $i-k$ fill an interval of $W$ sites uniformly. All increments in that interval agree unless some recovering path from their endpoints in one of the two fields leaves the retained region in the changed rows. Indeed the original and modified maximizing paths can then be tested in each other's fields with unchanged scores and with a common upper normalization. The probability of the exception is at most $C_{s'}(W/D)^{s'}$ for every $s'>0$ by (PF16) at height $2T$, path order, and $w_{2T}\le C W$. For $T=0$ use height one. The shift is at most $W$ and the endpoints add at most one to the distance. Apply Cauchy–Schwarz and the translated (SL18) on this interval, using the unit moments at $T=0$. This proves the asserted first norm bound upon division by $W$. Sum with the Lipschitz constants and use Jensen. The fourth norm of the difference is at most $C L A/W$ by (SL19) for each copy. Interpolating with the first bound at power $3s$ proves (SL20).

Use the same $k$ for $G$, retaining the regions with $j\in K$, with separate fresh weights. The two retained regions are disjoint. Conditional on the common upper rows at the next height and on $k$, the two modified predictors are independent with mean zero. By (SL19)–(SL20), for all $D\ge1$,
$$
 |E[V_T F\,V_T G]|\le C_s LM (A/W)^2(1+D/W)^{-s}.
 \tag{SL21}
$$
By (SL11) only boundedly many dyadic heights give widths in each dyadic range. For $W\le D$, $A/W\le C(\Lambda(D)/D)(D/W)$ by (PF2),(PF4). For $W>D$, $A/W\le C(\Lambda(D)/D)(D/W)^{1-\beta}$. Sum (SL21) with $s>2$ in (SL19). This gives (SL13). $\square$

The predictor in (SL12) uses distant rows. The horizontal ray in the dyadic condition (J1) includes observations from row zero, so (SL12) does not supply that prediction bound.

