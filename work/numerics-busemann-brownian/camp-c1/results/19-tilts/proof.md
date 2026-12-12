# A power comparison of ordinary cost and transverse width

Let the vertex weights be independent and uniform on $[0,1]$, and write $G(x)=g(x,1)$ for the last-passage shape with up-right paths. For a horizontal mean $a>1/2$ set
$$
 \mathfrak b(a)=\sup_{x\ge0}\{G(x)-ax\},\qquad \psi_a(x)=ax+\mathfrak b(a)-G(x).
$$
Take $m$ rows of weights. Let $R_i^m(y)$ be the maximum reward from $(i,0)$ to $(y,m-1)$ counting both endpoints, less $a(y-i)+\mathfrak b(a)m$. Write
$$
 \begin{split}
 U_i^m&=\max_{y\ge i} R_i^m(y),\quad D_m=\mathbb E|U_0^m|,\quad a_m(y)=-\mathbb E R_0^m(y),\\
 A_m&=D_m+\min_{y\ge0}a_m(y),\qquad
 w_m=\#\{y\ge0:a_m(y)\le 2 A_m\}.
 \end{split}
$$
The indices in these definitions are integers. The same definitions at a different label $b$ will use a superscript or argument indicating that label.

**Theorem 3. Author claim.** For each compact interval $I\subset(1/2,\infty)$ there exist $0<\beta<1$ and $C<\infty$ such that for every $a\in I$ and all integers $N\ge H\ge1$,
$$
 \frac{A_N}{A_H}\le C\left(\frac{w_N}{w_H}\right)^\beta .
 \tag{TU21}
$$
In particular $A_N\le C' w_N^\beta$ at every height. This includes the label of the selected direction [01, (M2)](../01-moments/proof.md).

We use [Proposition 1](basic.md) and [Proposition 2](height.md). The idea of charging transversal motion by testing two supporting planes comes from [Janjigian, Rassoul-Agha and Seppäläinen, §3](../../sources/2611.33433v1.pdf). Here the planes vary with the scale. If the ratio of width to cost barely changes over a long range of costs, the shape in rescaled variables approaches a cone. At a support along one side of this cone, an earlier, smaller cost budget gives an arbitrarily large interval of possible starts. Independent translates of a profitable crossing would then give positive expected ordinary reward. This forces a penalty for transversal motion across each slab. Paths paying little of this penalty stay in a narrow interval, where they meet slabs of strictly negative reward.

## Proof

**Step 1. Choice of scales and the limiting shape.** Write $Q_j=w_j/A_j$, $s_j=A_j/j$, and choose any contact $\rho$ of the plane at the current label. We first rule out a sequence of labels in $I$ and heights satisfying
$$
 N\ge H\ge1,\qquad A_N/A_H\longrightarrow\infty,\qquad
 Q_N/Q_H\le C_0 .
 \tag{TU22}
$$
Suppose such a sequence exists. Throughout the proof limits refer to it, passing to subsequences when needed. All quantities, including the label and the shape deficit, may vary along this sequence.

Take a fixed large $K$ and consider the first heights $m_j$ in $H,2H,4H,\ldots$ with $A_{m_j}\ge K^j A_H$, for $1\le j\le J$, where $J$ is the largest index for which $K^j A_H\le c_0 A_N$ with $c_0$ a sufficiently small constant. By (TU1) the first dyadic multiple at least $N$ has cost at least $c A_N$, so these heights exist and are at most $2N$.
We have $J\to\infty$ and $A_{m_j}\le4 K^j A_H$ by (TU6). Choose $K>4$ sufficiently large that
$s_{m_{j+1}}\le s_{m_j}/2$.
Indeed $m_{j+1}/m_j$ is bounded below by $(K/(4C))^{1/(1-\eta)}$ by (TU14), and $s_{m_{j+1}}/s_{m_j}\le C(m_{j+1}/m_j)^{-\eta}$.

For $s>0$ let $\ell_\sigma(s)$, $\sigma=\pm1$, be the length of the part of $\{\psi_a\le s\}$ on side $\sigma$ of $\rho$, so $\ell=\ell_++\ell_-$. By convexity about $\rho$, each $\ell_\sigma(s)/s$ is nonincreasing in $s$. By (TU1), $\ell(s_j)/s_j\asymp Q_j$ at each height $j$. By (TU15), for the chosen heights $c Q_H\le Q_{m_j}\le C Q_{2N}\le C' Q_N$, the last inequality using (TU6) and (TU1). The change in the logarithm of $\ell(s)/s$ between the first and last selected levels is therefore bounded.

Take a central index $j_*$ with $J/4<j_*<3J/4$ so that the change of this logarithm over a growing window of indices about $j_*$ tends to zero. Such a choice follows by partitioning the middle half into disjoint consecutive blocks of length $\lfloor\sqrt J\rfloor$ and taking the middle of a block with least change. Write
$$
 m=m_{j_*},\qquad A=A_m,\qquad s=A/m,\qquad W=m\ell(s)\asymp w_m .
$$
After extraction there are $\alpha_\sigma\ge0$ with $\alpha_++\alpha_-=1$ such that, for each fixed offset $d\in\mathbb Z$, $k=m_{j_*+d}$, and each fixed $r>0$,
$$
 \frac{\ell_\sigma(r s_k)}{r s_k}\,\frac A W\ \longrightarrow\ \alpha_\sigma .
 \tag{TU23}
$$
Indeed we extract at $m,r=1$. Each $r s_k$ lies in the same window eventually by the geometric decrease. The two summands vary in the same direction, and so each change divided by $\ell(s)/s$ tends to zero.

We have $A\to\infty$, $m\to\infty$, $s\to0$ by (TU1). Moreover $W/m\to0$. For every fixed $r>1$, $\ell(r s)/\ell(s)\to r$ and $\ell(rs)$ stays bounded by a common constant for large indices by the linear gap at large ratios. Let $r\to\infty$. Also $A/W\to0$. For any fixed $R>0$, $\psi_a(\rho+x)=o(|x|)$ uniformly as $x\to0$ by uniform continuity of $G'$ on a compact neighborhood of all contacts. Thus $[-R s,R s]+\rho\subset\{\psi_a\le s\}$ eventually.

Inverting (TU23) gives, for $t>0$ and $k$ as there,
$$
 \frac{\psi_a(\rho+\sigma t (W/A)s_k)}{s_k}\ \longrightarrow\
 \begin{cases}t/\alpha_\sigma&\alpha_\sigma>0,\\
 +\infty&\alpha_\sigma=0.
 \end{cases}
\tag{TU24}
$$
Here $(W/A)s_k\sim\ell(s_k)\to0$ by the same boundedness argument, so all ratios are in the interior eventually. To see the inverse statement compare $t$ with $r\alpha_\sigma$ for any fixed $r$ giving strict inequality, using the definition of the two lengths. The convergence also holds for arguments $t$ tending to a positive constant by monotonicity on each side.

**Step 2. A comparison plane with many inexpensive columns.** Fix a sign with $\alpha_\sigma>0$, and let $b=G'(\rho+\sigma W/m)$ be the new horizontal coefficient. Its vertical coefficient is $\mathfrak b(b)$. By (TU24) at $k=m$ and convexity,
$$
 (a-b)W/A\longrightarrow\sigma/\alpha_\sigma,\qquad
 \psi_b(\rho)=o(s).
 \tag{TU25}
$$
Indeed the derivative of the left hand side of (TU24) as a function of $t$ at 1 is squeezed by its secant slopes to $1/2$ and 2. Subtract the tangent at that ratio from the rescaled deficit to obtain the second estimate. Thus $b$ belongs to a fixed compact interval in $(1/2,\infty)$, where both propositions apply as well.

For every sufficiently small fixed $\delta>0$ we can take $h=m_{j_*-d}$ at a sufficiently large fixed positive offset $d$ so that eventually
$$
 A_h(b)\le\delta A,\qquad w_h(\delta A;b)/W\longrightarrow\infty .
 \tag{TU26}
$$
In fact with $X=R_i^h(y)$ and $\widetilde X$ the same reward at $b$,
$$
 \widetilde X=X+(a-b)(y-i-\rho h)-h\psi_b(\rho).
 \tag{TU27}
$$
The same identity holds at every height. Test $y-i=j_h$ at the original label. By (TU1), (TU23) and (TU25),
$$
 |j_h-\rho h|\le C w_h\le C'(W/A) A_h,\qquad h\psi_b(\rho)=o(A_h)
$$
for each fixed $d$, since $s_h\ge s$. The constants are independent of the fixed offset. As $\mathbb E|X|\le e_h+2D_h$, this comparison gives $\mathbb E|\widetilde X|\le C'' A_h$. It bounds $e_h(b)$, and bounds $D_h(b)$ up to a factor two by nonpositive mean of the free maximum. Since
$$
 K^{-d}/4\le A_h/A\le4K^{-d},
$$
take $d$ large for the first inequality of (TU26).

For every fixed $T>0$, (TU24) at $h$ gives
$$
 h\psi_b(\rho+\sigma T W/h)=o(A).
$$
Indeed use $t=T A/A_h$ in (TU24), bounded above and away from zero for this fixed offset, passing to a further convergent subsequence of $t$ if needed. The term $\sigma T(a-b)W$ cancels the limiting linear cost by (TU25), and $h\psi_b(\rho)=o(A)$. Together with the deficit at $\rho$ this gives an interval of length $T W/h$ at deficit at most $\delta A/h$ for $b$. By (TU1) at parameter $\delta A$ we have $w_h(\delta A;b)\ge c T W$. Since $T$ was arbitrary this proves (TU26), including when $h/m\to0$.

**Step 3. Penalty for crossing a slab.** Let $l$ be any deterministic integer height with $m/2\le l\le2m$, possibly varying along the sequence. By (TU1), (TU14) and (TU15),
$$
 A_l\asymp A,\qquad w_l\asymp W .
\tag{TU28}
$$
For the width use $Q_n\ge c Q_j$ and $w_n\le C(n/j)w_j$ for $n\ge j$, together with the cost comparison. We claim that for every fixed $R\ge1$, on any deterministic interval $J$ of at most $R W$ consecutive starts,
$$
 \left[\sup_{i\in J,y\ge i}\left\{
 \frac{R_i^l(y)}A+c_0\frac{|y-i-\rho l|}W\right\}\right]^+
 \longrightarrow0
\tag{TU29}
$$
in probability and every fixed finite norm, with $c_0>0$ independent of $R$. By (TU2), (TU28), and a covering of $J$ by boundedly many intervals of length $w_l$, a uniform exponential tail holds here for $c_0$ sufficiently small. Moreover the probability of a positive value at distances $|y-i-\rho l|>M W$ tends to zero uniformly as $M\to\infty$ by using twice this $c_0$ in the same estimate. The change from the displacement on the last counted row to the entrance displacement costs at most $\rho$ before rescaling. It remains to prove the probability assertion with $|y-i-\rho l|\le M W$ at any fixed $M$.

For the label $b$ of Step 2,
$$
 \left[\sup_{i\in J,\ |y-i-\rho l|\le M W}
    R_i^l(y;b)/A\right]^+\longrightarrow0
 \quad\text{in probability}.
\tag{TU30}
$$
Suppose on a subsequence there is a probability at least $p>0$ of a path with reward at $b$ above $\epsilon A$ for some $\epsilon>0$. By (TU27) such a path has reward at $a$ at least $-C(M) A$. By (TU2) and (TU28) we may insist that the whole path stays in the tube $|x-i_0-\rho r|\le C(R,M,p)W$, where $i_0=\min J$ and $r$ is the row, with probability still at least $p/2$. Test the existence of such a path in each of $L$ disjoint horizontal translates of the tube. The tests are independent and all starting columns lie in an interval of length $C(R,M,p,L)W$ by placing the tubes side by side.

![Disjoint translates and a selected connection](translates.svg)

Three disjoint translates of a tube have possible starting columns marked in blue. After selecting a crossing, we reach its start from a fixed point using the lower slab.

On success in at least one test, take one qualifying path. On complete failure take an optimal path from a fixed start in the first interval with displacement $j_l$ at the original label. Its negative part at $b$ has second norm at most $C A$ by (TU4), (TU27), (TU28) and $|j_l-\rho l|\le C w_l$. The expected reward at $b$ of the selected path is therefore at least
$$
 \epsilon A\{1-(1-p/2)^L\}-C A(1-p/2)^{L/2}
$$
by Cauchy–Schwarz. Fix $L$ so this is at least $\epsilon A/2$. With $\delta<\epsilon/8$ take $h$ from (TU26). The interval of possible starts fits within a translate of the interval of mean cost $\le2\delta A$ at height $h$ and label $b$, for all sufficiently large indices. Thus we can prepend $h$ independent rows from one deterministic start, choosing the connection upon seeing the selected column. The full expected reward is strictly positive at $b$, contradicting (TU3) at $h+l$. This proves (TU30).

For displacement on side $\sigma$ with $\alpha_\sigma>0$, (TU27) and (TU30) give (TU29) within the prescribed distance, provided $c_0<1/2$. If $\alpha_\sigma=0$, we claim that for fixed $\epsilon>0$ and $T>0$,
$$
 \mathbb P(\exists i\in J,\ y\ge i:\ 
 \sigma(y-i-\rho l)\ge\epsilon W,\ R_i^l(y)\ge-TA)\longrightarrow0.
 \tag{TU31}
$$
In fact for $d$ the nearest integer to $\rho l+\sigma\epsilon W/2$, we have $a_l(d)/A\to\infty$ by (TU3) and (TU24) at $k=m$ with the rescaled displacement tending along subsequences to a value in $[\epsilon/4,\epsilon]$. The column is accessible since $W/m\to0$. The same argument gives $\sigma(j_l-\rho l)\le o(W)$ since the minimizing cost is $O(A)$.

Choose a mesh of columns with spacing $\lfloor\epsilon W/4\rfloor$ and round $i$ in direction $\sigma$ to $x$ on that mesh. There are boundedly many possibilities since $W\to\infty$. Put $z=x+d$. For large indices,
$$
 \sigma(x-i)\ge0,\quad \sigma(y-z)\ge0,\quad \sigma(z-x-j_l)>0.
$$
Cross the given path first with the optimum from $x$ to $x+j_l$, then the resulting path from $x$ to $y$ with the optimum from $z-j_l$ to $z$. The orders at the starts and ends are reversed or equal in each step. Exchanging tails gives
$$
 R_x^l(z)\ge R_i^l(y)+R_x^l(x+j_l)+R_{z-j_l}^l(z)-U_i^l-U_{z-j_l}^l .
$$
The two comparison scores divided by $A$ are tight uniformly over this finite mesh by (TU28) and their first absolute moments. The positive parts of the two maxima divided by $A$ are tight even after taking the supremum over the stated choices, by (TU2) and (TU28). But at each possible $x$ the probability of $R_x^l(z)\ge-T'A$ tends to zero for every fixed $T'$ by the second estimate in (TU4) and $a_l(d)/A\to\infty$. This proves (TU31). For displacement on this side below $\epsilon W$, (TU30) for the opposite side and (TU27) give the bound $C\epsilon+o_{\mathbb P}(1)$ on the positive part in (TU29). Let $\epsilon\downarrow0$. This proves (TU29) in all cases.

**Step 4. A negative event uniform over an interval of starts.** We have
$$
 \liminf D_m/A>0,\qquad \liminf(-\mathbb E U_0^m)/A>0.
 \tag{TU32}
$$
Otherwise, since the positive part divided by $A$ tends to zero in first norm by (TU29), we could pass to a subsequence with $D_m/A\to0$. Use the median crossing in the proof of [Proposition 2, Step 2](height.md) at this height. More explicitly the maximizing displacement lies within $C w_m$ of $j_m$ with probability at least $7/8$ by (TU5) and Markov, and the maximum exceeds $-\epsilon A$ with probability tending to one for fixed $\epsilon>0$. For an integer median $y$ of the displacement, each side in the window offers such reward with probability at least $1/4$, including $y$ on both sides. Harris's inequality with one half reversed as in (TU10) gives
$$
 \mathbb P\{R_0^m(y)+\max_{0\le i\le 2C w_m}U_i^m\ge-2\epsilon A\}\ge1/16 .
$$
By (TU29) the probability that the second term exceeds $\epsilon A$ vanishes. By (TU4) at probability $1/32$ we obtain $e_m\le C'(\epsilon A+D_m)$. Letting $\epsilon\downarrow0$ contradicts $e_m/A\to1$.

Choose $h=m_{j_*-d}$ at a fixed positive offset large enough that $2 A_h\le -\mathbb E U_0^m/2$ by (TU32). We have $h\le m/2$ and $w_h\ge c(d) W$ by (TU1), (TU23) and $A_h/A\ge K^{-d}/4$. Set $l=m-h$. For an interval $J'$ of at most $w_h$ starts in row $h$, choose the one with greatest $U_i^l$ in the upper $l$ rows. Prepending $h$ rows from a fixed start at mean cost $\le2 A_h$ as in Proposition 1 gives
$$
 \mathbb E\max_{i\in J'} U_i^l\le\mathbb E U_0^m+2A_h\le-c A .
$$
The negative part of this maximum has second norm at most $C A$ by (TU4), (TU28) at one start. By Cauchy–Schwarz there exist $b_0,p>0$ such that with probability at least $p$ the maximum is at most $-b_0 A$. By Harris's inequality for decreasing events this gives for each fixed $R>0$
$$
 \mathbb P\{\max_{i\in J} U_i^l\le-b_0 A\}\ge p_R>0
 \quad\text{if } |J|\le R W
\tag{TU33}
$$
by a covering with a bounded number of intervals. Here and below $J$ denotes an interval. For the unrestricted maxima, apply the inequality first with a finite cutoff on the displacements and pass to the limit.

**Step 5. Summing over groups of slabs.** Use the test (TU16)–(TU17) at height $l$, parameter $A_l$, cell width $w_l$, shift $d_l=\lfloor\rho l\rfloor$ per slab. The constants $\theta,\delta,C_1$ in that test are uniform. Consider $q$ successive slabs with $q$ fixed while taking limits along the sequence. A path starts in cell 0 and enters the successive rows of the partition at columns $x_1,\ldots,x_q$, with initial column $x_0$. Write
$$
 V=\sum_{j=1}^q |x_j-x_{j-1}-\rho l|/W .
$$
For every fixed $D>0$, simultaneously for all paths whose cell lists have total absolute jump length at most $D$, the total reward divided by $A_l$ is at most
$$
 -c_1 V+o_{\mathbb P}(1)
\tag{TU34}
$$
by (TU28) and (TU29) on the $q$ slabs. Indeed the possible starts on each partition row lie within $C(D+1)W$ of $j d_l$ for the corresponding slab index $j$. We may use one nonnegative error term tending to zero for the finite collection of maxima. On lists ending in cell $t$, $V\ge (w_l/W)(|t|-1)-q/W$. Consequently for each fixed $q,t$ and $\epsilon>0$,
$$
 \mathbb P\{T_{q,t}>-c_2(|t|-1)^++\epsilon\}\longrightarrow0 .
\tag{TU35}
$$
To include the omitted lists use the bound following (TU16). The probability that some list of jump length above $D$ gives a score greater than any fixed threshold $u$ in these units is at most $e^{-2\theta u} C_1^q e^{-\delta D}$. Let $D\to\infty$ after taking the upper limit.

For each fixed $F>0$,
$$
 \lim_{q\to\infty}\limsup_{\text{sequence}}
 \mathbb P\{T_{q,t}>-F\}=0 .
\tag{TU36}
$$
In fact on the bounded lists with $V\ge 2 F/c_1$, (TU34) suffices. On the other lists all boundary columns satisfy $|x_j-j\rho l|\le w_l+2 F W/c_1$. Each slab has probability at least $p_{R(F)}>0$ to give score at most $-b_0 A$ simultaneously from all these possible entrance columns by (TU33). These events are independent across the slabs. On the remaining slabs (TU29) bounds the sum of the positive parts of the maximized scores divided by $A_l$ by $o_{\mathbb P}(1)$ for each fixed $q$. Thus a fixed number of the negative events suffices, depending only on $F,b_0$ and (TU28). The probability of fewer such events is bounded by the corresponding binomial lower tail, which tends to zero as $q\to\infty$. Remove the jump restriction first at fixed $q$ as in (TU35).

For each fixed $q$, (TU16) gives uniform integrability of $e^{\theta T_{q,t}}$ and a uniform bound tending to zero on the sum of their expectations over $|t|>L$ as $L\to\infty$, by Cauchy–Schwarz. Write $E_{q,t}=\limsup_{\text{sequence}}\mathbb E e^{\theta T_{q,t}}$. By (TU35) and uniform integrability at fixed $q$,
$$
 E_{q,t}\le e^{-\theta c_2(|t|-1)^+}.
$$
The contribution of $T_{q,t}>1$ vanishes in the same inner limit. On $T_{q,t}\le1$ the exponential is bounded by $e^\theta$, so (TU36) gives $\limsup_{q\to\infty}E_{q,t}\le e^{-\theta F}$ for each $F>0$. Consequently $\sum_t E_{q,t}\to0$ by dominated convergence. This contradicts $1\le\sum_t E_{q,t}$ for each fixed $q$ by (TU17) and the uniform tail on the cell sum. This rules out (TU22).

**Step 6. Iteration.** There is $L>1$ such that $A_N\ge L A_H$ for $N\ge H$ implies $Q_N\ge 2 Q_H$. Otherwise (TU22) holds with $C_0=2$. Beginning at $H$, take the first later integer height through $N$ where the cost has increased by a factor at least $L$, and repeat until there is no such height. Each increase is at most a factor $C L$ by (TU14) at consecutive heights. If there are $k$ increases, $A_N/A_H< L(C L)^k$ and $Q_N/Q_H\ge c\,2^k$ by (TU15). Hence $Q_N/Q_H\ge c'(A_N/A_H)^\nu$ with $\nu=\log 2/\log(C L)>0$, and $w_N/w_H\ge c'(A_N/A_H)^{1+\nu}$. This proves (TU21) with $\beta=1/(1+\nu)$.

**Scope.** The exponent in (TU21) is existential. No upper bound $\beta\le1/2$ follows. The adjacent covariance lower bound [05, (B4)](../05-slab/proof.md) remains open.
