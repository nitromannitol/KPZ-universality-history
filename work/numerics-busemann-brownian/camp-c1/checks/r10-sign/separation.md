# A negative ordinary mean at a positive fraction of scales

Use the independent uniform weights and direction $t$ of [01, Corollary 2](../../results/01-moments/proof.md), with $R_{m,x}(y),U_{m,x},D_m,a_m,e_m,A_m=e_m+D_m,j_m,w_m$ as in [the box estimates](boxes.md). Write $J_m$ for the displacement maximizing $U_m=U_{m,0}$ and $b_m=-\mathbb E U_m$.

**Theorem 1.** Proved at author level, pending check. For every $C_0\geq1$, $0<\delta<1$ and $\eta>0$ there are $m_0<\infty$ and $c>0$, depending only on these parameters, the law and direction, such that for every dyadic $m\geq m_0$,
$$
 A_h\leq C_0(h/m)^\delta A_m\quad\hbox{for every dyadic }h\leq m,
 \qquad D_m\geq\eta A_m
 \quad\Longrightarrow\quad b_m\geq c A_m\,.
\tag{SP1}
$$

**Corollary 2.** Proved at author level, pending check. There are fixed constants $C_0\geq1$, $\delta,c,\eta>0$ depending only on the law and direction such that, for every sufficiently large integer $n$, at least $\eta n$ indices $i\in[0,n]$ have $m=2^i$ satisfying
$$
 A_h\leq C_0(h/m)^\delta A_m\quad\hbox{for every dyadic }h\leq m,
 \qquad b_m\geq c A_m\,.
\tag{SP2}
$$

The theorem uses [the upper moments and path confinement, (BX3)](boxes.md) and the deterministic-column crossing in [the mean costs, (IN12)](intrinsic.md). The corollary uses the estimate immediately following (IN12) and the lower power [in the terminal test, (TW2)](terminal.md).

A path obtained by taking the ordinary maximum separately in each slab has independent successive scores. If the negative mean is small, the expected gain from optimizing over a fixed number of slabs at once is also small. We compare the successive maxima with another path which first moves away from them at bounded cost and then collects higher scores in later slabs. The relative displacement attached to a high score can differ from that attached to a low score. We place the second path on the side where this difference helps keep the paths apart.

## Proof of Theorem 1

**Step 1. Two limiting coordinates, proved under the contrary assumption.** Suppose there is a sequence $m\to\infty$ obeying the two hypotheses of (SP1) but with $b_m/A_m\to0$. Write $A=A_m$, $w=w_m$, and let
$$
 X=U_m/A,\qquad Y=(J_m-j_m)/w\,.
$$
By (BX3) the positive parts $X^+$ have uniform exponential tails. For $X^-$ this holds by [the lower tail estimate, Step 11](intrinsic.md). The same holds for $|Y|$, since the path ending at $(J_m,m-1)$ has last transverse coordinate $J_m-j_m+j_m/m$, the ratio $j_m/m$ is bounded, and its score divided by $A$ is $X$. More precisely the probability of this maximizing path ever leaving a tube $|x-rj_m/m|\leq L w$ is at most $C e^{-c L}$. Use (BX3) outside the event $X<-cL/2$ with the coefficient $c$ of (BX3).

Along a subsequence the pair $(X,Y)$ converges in law to $(X_*,Y_*)$, with $\mathbb E X_*=0$ and $\mathbb E|X_*|\geq\eta$ by uniform integrability. Also $w\to\infty$ by [the terminal test, (TW2)](terminal.md) and (IN2). Choose two points $(x_+,y_+)$, $(x_-,y_-)$ in the support of the limiting law with $x_+>x_-$. Put $a=(x_+-x_-)/2>0$.

**Step 2. A choice for the initial separation, proved under the contrary assumption.** We claim that after a subsequence there exist a sign $\sigma\in\{-1,1\}$, integers $y_m\geq0$ and constants $p,d,L>0$ such that
$$
 \sigma(y_+-y_-)\geq0,\qquad
 \mathbb P\{\sigma(y_m-J_m)\geq d w,\ X\leq L\}\geq p,\qquad
 a_m(y_m)\leq L A\,.
\tag{SP3}
$$

First suppose $Y_*$ is not constant. Choose $\sigma$ to satisfy the first inequality. Choose real $u_1<u<u_2$ such that $Y_*$ has positive probability strictly below $u_1$ and strictly above $u_2$. Take $y_m$ to be a nearest integer to $j_m+u w$. It is nonnegative for large $m$ since $J_m\geq0$ and the lower tail below $u_1$ has positive probability along the sequence. The second inequality follows for suitable $d,L,p$ by convergence in law on these two open tails and tightness of $X$.

To check the third inequality choose a fixed $C_1$ large enough that both events
$$
 \{\text{some }j\geq y_m\text{ with } |j-j_m|\leq C_1 w,\
                      R_{m,0}(j)\geq-C_1 A\}
$$
and the corresponding event for $j\leq y_m$ have probability at least $p_1>0$ for all large $m$. This follows by the tail choices, using the maximizing column and tightness. As in [the mean costs, Step 9, (IN12)](intrinsic.md), reverse the second event about the terminal vertex at $y_m$ and use Harris's inequality. On the intersection the path from zero ending at or beyond $y_m$ crosses a path starting at some $z\in[0,2 C_1 w]$ and ending at $y_m$. Thus
$$
 \mathbb P\{R_{m,0}(y_m)+\max_{0\leq z\leq2C_1 w}U_{m,z}
                                   \geq-2C_1 A\}\geq p_1^2\,.
$$
The ordinary maximum over the stated interval is at most $C_2 A$ except on probability below $p_1^2/2$ by [the stopping bound, (ST1)](stopping.md). Then [the mean cost comparison, (IN9)](intrinsic.md) gives $a_m(y_m)\leq C_3 A$. Increase $L$ as required.

If $Y_*$ is constant, then $y_+=y_-$ and either sign is allowed. One endpoint $y_m$ of the interval of $w$ displacements of cost at most $2A$ is at distance at least $(w-1)/2$ from $j_m+wY_*$, where $Y_*$ here denotes its constant value. Take a subsequence on which the side of this endpoint is fixed and use the corresponding $\sigma$. Now $Y$ converges in probability to $Y_*$, giving (SP3) for some fixed $d>0$ by $w\to\infty$ and tightness of $X$.

**Step 3. The first slabs, proved under the contrary assumption.** Start two paths at zero. One path takes the ordinary maximizing displacement in each successive slab of $m$ rows. Call this path $P$. The comparison path $P'$ uses displacement $y_m$ in each of the first $k$ slabs, maximizing at that fixed displacement. We will choose the integer $k$ later, independently of $m$.

Given the starts at the beginning of any such slab, the field of that slab has its original law. The ordinary maximizing displacement and the score divided by $A$ for $P$ have the law in (SP3). The reward of $P'$ divided by $A$ has negative part of expectation at most $L+1$, since its positive part is bounded by the ordinary maximum from that start. Thus with conditional probability at least $p/2$ the event in (SP3) holds and $P'$ has reward at least $-2(L+1)A/p$ on this slab. This uses only a union bound even if the two starts are close.

Consequently with probability at least $(p/2)^k$ the two paths enter row $km$ at columns $z,z'$ satisfying $\sigma(z'-z)\geq k d w$ and the total score of $P'$ is at most $k C_4 A$ below the score of $P$, where $C_4=L+2(L+1)/p$.

**Step 4. The subsequent slabs, proved under the contrary assumption.** Choose a fixed integer $B\geq1$ with $B a\geq C_4+1$. Take neighborhoods of the two support points of Step 1 small enough that whenever $(X',Y')$ is in the plus neighborhood and $(X,Y)$ in the minus neighborhood,
$$
 X'-X\geq a,\qquad \sigma(Y'-Y)\geq-d/(2B)\,.
\tag{SP4}
$$
This is possible by (SP3). Each open neighborhood has probability bounded below by a single fixed $p_2>0$ along the sequence for large $m$. In the next $B k$ slabs, both paths take ordinary maximizing displacements from their respective starts. If they begin a slab more than $2R w$ apart, the probability of the plus event for $P'$ and the minus event for $P$ together is at least $p_3>0$, with fixed $R,p_3$ depending only on the chosen neighborhoods and the preceding constants. Indeed restrict each maximizing path to its own tube of radius $R w$ about the line of slope $j_m/m$ from its start. The restricted pairs are independent. By the confinement in Step 1, each restricted pair agrees with the unrestricted one except on probability at most $C e^{-cR}$. First take $R$ large enough that this error is smaller than $p_2^2/16$, and use a union bound to pass from the product of the two restricted probabilities to the joint unrestricted event. This proof applies conditionally given the two starts.

![The comparison path and the path taking the successive ordinary maxima](separation.svg)

During the first $k$ slabs the displacements of the comparison path are prescribed. In the later slabs the two paths have disjoint tubes on the chosen event.

Take $k$ large enough that $k d/2>2R$. On successive occurrences of (SP4) the signed separation remains at least $k d w/2$, since the displacement difference on each later slab lowers it by at most $d w/(2B)$. By conditional independence of each new slab from earlier slabs, the event of Step 3 and all $Bk$ subsequent successes has probability at least
$$
 p_4=(p/2)^k p_3^{B k}>0
$$
independently of large $m$. On this event $P'$ has higher total score than $P$ by at least $k(Ba-C_4)A\geq k A$.

Let $n=(1+B)k$. The ordinary maximum $U_{nm}$ is at least the total score of $P$ always and exceeds it by at least $kA$ on the event just described. The mean score of $P$ is $-n b_m$ by translation invariance and independence of the slabs. Hence
$$
 p_4 k A\leq n b_m-b_{nm}\leq n b_m\,,
$$
contradicting $b_m/A\to0$.

## Proof of Corollary 2

**Step 5. A positive density of earlier records, proved.** Put $\delta=1/10$. The running maximum of $\log_2 A_{2^i}-\delta i$ up to index $n$ is at least $n/10-C$ by (TW2), since $A_m\geq D_m$. It increases by at most two at any step since $A_{2m}\leq4 A_m$. Thus it strictly increases at least $c_5 n$ times for all large $n$. At each such index the height $l$ satisfies $A_h\leq(h/l)^\delta A_l$ for all dyadic $h\leq l$.

There is a fixed dyadic integer $K$ sufficiently large that for all these records $l\geq K$, putting $m=l/K$ gives $D_m\geq c_6 A_l$. To see this, apply [the estimate following (IN12), Step 9](intrinsic.md) at $l$. It uses only $A_m\leq K^{-\delta}A_l$ and $w_l\leq C(K) w_m$, the latter from (IN4). The resulting bound is
$$
 A_l\leq C (D_l+A_m)+C(K) D_{l+m}
$$
with $C$ independent of $K$. Choose $K$ with $C K^{-\delta}\leq1/2$. By concatenating $K$ and $K+1$ ordinary maxima, $D_l\leq2K D_m$ and $D_{l+m}\leq2(K+1)D_m$, proving the stated lower bound for $D_m$.

At each shifted height $m$, therefore, $D_m\geq c_6 A_m$ and $A_h\leq c_6^{-1}(h/m)^\delta A_m$ for all dyadic $h\leq m$. Theorem 1 applies with these uniform constants for all large $m$. The fixed shift of indices retains at least a fixed positive fraction of the indices in $[0,n]$ for every large $n$, proving (SP2).
