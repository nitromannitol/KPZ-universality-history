# Propagating an excess of the horizontal slope to longer intervals

Use independent uniform vertex weights on $[0,1]$ and the cocycles from [01](../../results/01-moments/proof.md). Use the **horizontal mean** as the parameter $a$, and write $B_a$ for the cocycle with means $(a,b(a))$. Here and below the horizontal mean parametrization is different from using $f'(t)$ as the label in [the direction report](../direction/REPORT.md). The change between these parameters is increasing and bi-Lipschitz on interior compact intervals. Indeed $a=f(t)+(1-t)f'(t)$, $b(a)=f(t)-t f'(t)$ and comparing two tangents at the two points gives
$$
 (1-t')\{f'(t)-f'(t')\}\le a(t)-a(t')
 \le (1-t)\{f'(t)-f'(t')\}\qquad(t<t').
$$
Labels with the same derivative have the same cocycle almost surely by monotonicity and equality of the means. All means in the open range $(1/2,\infty)$ occur by continuity and the two boundary asymptotics as in [Theorem 9](scale.md). Define
$$
 S^a_x(n)=B_a(x,x+ne_1)-an,\qquad
 v_a(n)=\mathbb E(S^a_0(n))^2 .
$$

**Theorem 23.** Conditional author proof pending the lead's check. Suppose $J\subset (1/2,\infty)$ is an open interval with
$$
 v_a(n)\le C_0 n\qquad(a\in J,\ n\ge1).
 \tag{MV12}
$$
For each compact subinterval $I\subset J$ and every $\epsilon>0$, $p>0$, a constant $C=C(I,J,C_0,\epsilon,p)$ satisfies
$$
 \sup_{a\in I}\mathbb P\{|S_0^a(n)|>n^{1/2+\epsilon}\}
 \le C n^{-p}\qquad(n\ge1).
 \tag{MV13}
$$
This makes no hypothesis on lower moments of the sums. In particular if no strict supporting direction of this law has unbounded variance divided by length, [Corollary 3](contact.md) supplies such intervals in every open parameter interval. This conditional conclusion does not establish (MV12) at the selected $t_*$.

The ordinary bounds come from [15](../../results/15-all-lengths/proof.md) and [17](../../results/17-variance-power/boxes.md). We use a record of the ordinary cost, or increase the cost parameter at a deterministic cutoff height. A high or low value of the stationary slope then forces an interval at least twice as long in a higher row with the same deviation up to a small loss. The length can increase by an arbitrarily large factor in that step.

## An ordinary slab with many inexpensive terminal columns

Take a compact $I'\subset J$ containing $I$ in its interior. All constants in this part are uniform in $a\in I'$. Temporarily suppress the superscript of a fixed mean $a$. For a slab of height $m$ and integer $i\le y$, let
$$
 R_{m,i}(y)=L((i,0),(y,m-1))+\omega_{(y,m-1)}-a(y-i)-b(a)m,\qquad
 U_{m,i}=\max_{y\ge i} R_{m,i}(y).
$$
The paths use both endpoints and would enter row $m$ at column $y$ by a further vertical step. Retain the notation of 15,
$$
 \begin{split}
 d_m(j)&=-\mathbb E R_{m,0}(j),\quad
 e_m=\min_{j\ge0} d_m(j),\quad
 D_m=\mathbb E|U_{m,0}|,\quad A_m=D_m+e_m,\\
 w_m(V)&=\#\{j\ge0:d_m(j)\le2V\}\quad(V\ge A_m),\qquad
 w_m=w_m(A_m).
 \end{split}
$$
Here $d_m$ is denoted by $a_m$ in 15. Write $j_m$ for the least minimizer of $d_m$.

**Step 1. Uniform ordinary estimates, author verification.** We specify the inputs that do not require a quadratic lower tangent bound. Uniformly at $a\in I'$,
$$
 0\le j_m\le C m,\qquad
 c A_m\le w_m,\qquad
 D_m^2 w_m\ge c m,\qquad
 1/4\le A_m\le C\sqrt{m\log(2m)} .
 \tag{MV14}
$$
Indeed the directions for these means range in a compact subset of $(0,1)$. The two means are bounded above and strictly above $1/2$ by a uniform gap. The tangent deficit at $(j,m)$ for $j\ge C m$ is at least $c j$ with uniform constants as in [Theorem 2, Step 1](contact.md), by continuity at the horizontal axis. This gives existence and the upper displacement tails of the ordinary maximum and the stated bound on $j_m$, since $e_m\le d_m(0)\le C m$. With [01, (M3)](../../results/01-moments/proof.md) at a column rounding the characteristic displacement it gives the upper bound on $A_m$. More explicitly $e_m$ is bounded by the first absolute moment there and $D_m$ by twice this moment, since $\mathbb E U_{m,0}\le0$ by [03, (E5)](../../results/03-exits/proof.md). Also $D_m\ge1/4$ by the independent root weight. All $d_m(j)\ge0$ by that same nonpositive mean. Convexity of $d_m$ follows by exchanging two crossing paths as in 15, so the low-cost columns are a single integer interval. Extending horizontally costs at most the bounded $a$ in mean per step, giving $w_m\ge c A_m$.

We use [15, (AT3), (AT5), (AT6), (AT8), (AT28)–(AT29)](../../results/15-all-lengths/proof.md). The verification for uniformity agrees with [the direction helper, regularity, Steps 1 and 2](../direction/regularity.md) up to the lower absolute moment hypothesis there, which is used neither for (MV14) nor for the following estimates. In detail, log-concavity of the distribution functions of $R_{m,i}(y),U_{m,i}$, their nonpositive means, convexity of the mean costs, and translation and crossing give (AT5), (AT28) and (AT3) as in Step 1 of 15. The terminal score in (AT29) uses only the uniform weight law, translation of the selection and the first $m$ sites. The last argument of Step 1 there with this score gives $D_m^2 w_m\ge c m$. The comparison of $w_{2m}$ with $w_m$ in Step 2 uses (AT3) in both orientations and the bound $A_{2m}\le4A_m$. The remaining comparisons of (AT6) use only convexity, concatenation, $A_m\ge1/4$ and $w_m\ge c A_m$. In (AT8) the constants of the crossing at a median and the appended slab comparison require only (AT3), (AT28), the width comparison in (AT6) and the absolute mean costs on the low-cost intervals. In particular, for every fixed $\delta>0$ there are a fixed dyadic $K_0\ge2$ and $c>0$ with
$$
 m\ge K_0\text{ dyadic},\qquad A_{m/K_0}\le K_0^{-\delta}A_m
 \quad\Longrightarrow\quad D_{m/K_0}\ge c A_m.
 \tag{MV15}
$$

For $0<\delta<1$, suppose $m$ is dyadic and $V\ge A_m$ with
$$
 A_h\le(h/m)^\delta V\qquad(h\le m\text{ dyadic}).
 \tag{MV16}
$$
By [17, (BX3) and Corollary 2](../../results/17-variance-power/boxes.md), with $w=w_m(V)$,
$$
 \mathbb P\left\{\sup_{y\ge0}
   \left(\frac{R_{h,0}(y)}V+c\frac{|y-h j_m/m|}{w}\right)>z\right\}
 \le C e^{-c z}\qquad (1\le h\le m,\ z\ge0).
 \tag{MV17}
$$
For precision the event in (BX3) uses the last vertex $(y,h-1)$, and the cost of replacing $h-1$ with $h$ is uniformly bounded since $j_m/m\le C$ and $w\ge1$. The constants are uniform here. In Step 1 of the box proof the needed ordinary bounds are $A_h\ge1/4$, $w_h\ge c A_h$, $j_h/h\le C$ and the concatenations and interval comparisons of (AT6). Under (MV16) use the augmented scales of Step 6 there. The upper bound at height a fixed multiple of $m$ in (BX7) uses concatenation, the interval comparison and convexity. Steps 2 and 3 use the independent rows, the costs of those connections and the uniform disjoint occurrence inequality. Step 4 uses the [stopping estimate (ST1)](../../results/17-variance-power/stopping.md), whose proof uses convexity and the affordable interval, boundedness of $a$, $V\ge1/4$ and nonpositive mean of the ordinary maximum. The decomposition of traversals in Step 5 then uses just these bounds. These are the same uniformity checks as in the cited direction note. No upper bound on the width from a tangent deficit is used in (MV17).

**Step 2. A width lower bound at a record, author proof under (MV12).** In (MV16) suppose $V=A_m$ and $m\ge K_0$ with the constant of (MV15). We claim
$$
 w_m\ge c A_m^2\log^{-5}(2m).
 \tag{MV18}
$$
Put $s=m/K_0$, $A=A_m$, $w=w_m$ and $j=j_s$. By (AT6) and $A_s\le A$, $|j-s j_m/m|\le Cw$. For this $s$ let
$$
 P(y)=B_a((j,s),(y,s))-a(y-j),\quad
 H=\max_{y\ge0}\{R_{s,0}(y)-P(y)\}.
$$
Write $K$ for the maximizing column in $H$ and $J_s$ for the maximizing column of $U_{s,0}$. By the maximization formula [05, (B9)](../../results/05-slab/proof.md), $H$ is the centered cocycle to $(j,s)$ and $K$ is the first entrance of the recovering path at row $s$. In particular $\mathbb E H=0$. The upper profile $P$ is independent of the ordinary slab. Put
$$
 Z=\mathbb E|P(K)|,\quad
 Y=1+\mathbb E|K-j|+\mathbb E|J_s-j|,\quad \ell=\log(2m).
$$
Using (MV17) at $h=s$ and (AT5) at $R_{s,0}(j)$ gives
$$
 Y\le C w(1+Z/A).
 \tag{MV19}
$$
Indeed $R_{s,0}(J_s)\ge R_{s,0}(j)$ and $R_{s,0}(K)\ge R_{s,0}(j)+P(K)$, while $\mathbb E|R_{s,0}(j)|\le e_s+2D_s\le 2A$. The supremum in (MV17) has bounded expected positive part.

Under (MV12) the same maximal argument as in [Theorem 2, Step 2](contact.md) gives
$$
 Z\le C\sqrt{Y}\,\ell^{3/2}.
 \tag{MV20}
$$
For completeness the maximum of $|P(y)|$ over $|y-j|\le L$ has second norm at most $C\sqrt L\log(2L)$ by binary subdivision, using (MV12) on every piece. At each dyadic distance $L\le C m^2$ multiply this norm at radius $2L$ by the square root of the probability of the annulus for $K$. Cauchy–Schwarz in the $O(\ell)$ annuli and $\sum L\mathbb P(L\le|K-j|<2L)\le Y$ give the bound. The rest contribute $O(1)$ by the entrance tails [05, (B7)](../../results/05-slab/proof.md), as in the cited proof. Those tails use only the fixed compact range of directions.

The quantile comparison of [04, Step 2, (P8)–(P10)](../../results/04-spread/proof.md) yields
$$
 D_s\le C(1+(Z+\sqrt Y)\ell).
 \tag{MV21}
$$
Here we detail the centering and the endpoint exponent. Independence of $J_s$ and $P$ gives $\mathbb E P(J_s)=0$ and $H\ge U_{s,0}-P(J_s)$. Also $U_{s,0}\ge H+P(K)$ and $\mathbb E U_{s,0}\le0$. Hence $|\mathbb E U_{s,0}|\le Z$ and $\mathbb E|U_{s,0}-H|\le2Z$ by bounding the negative part of $U_{s,0}-H$. Translate the pair by an integer distance $d$ to get $U_{s,d}$ and $H_d$. Then $\|H-H_d\|_2\le2\sqrt{C_0d}$ by additivity and (MV12). The probability the two ordinary maximizing paths have the same terminal column is at most $2Y/d$, since the two displacement errors from $j$ must add up to at least $d$. Otherwise the two maximizers are disjoint by uniqueness of continuation. The disjoint occurrence estimate (P10) therefore applies with this $Y$. For the difference $w'(p)$ of the $1-p$ and $p$ quantiles of $U_{s,0}$, take $d=\lceil32Y/p\rceil$. The two disagreement events immediately after (P10) each have probability between $p/16$ and $p$ and the integral of $|U_{s,0}-U_{s,d}|$ on either event is at most $4Z+2\sqrt{C_0 p d}$. This gives
$$
 p\{w'(3p/4)-w'(p)\}\le C(Z+\sqrt Y)\qquad(0<p\le1/2).
$$
Sum over $p=(3/4)^i/2$ to the first value at most $m^{-4}/2$ as in 04. The discarded quantile integral is bounded by $C m\sqrt{m^{-4}}$ by the second moment estimate of [Theorem 2, (MC2)](contact.md). This proves (MV21).

Putting (MV15), (MV20) and (MV21) together gives $A\le C\sqrt Y\ell^{5/2}$. Combining (MV19)–(MV20) and solving the quadratic inequality for $\sqrt Y$ gives
$$
 \sqrt Y\le C(\sqrt w+w\ell^{3/2}/A).
$$
Thus $A\le C(\sqrt w\,\ell^{5/2}+w\ell^4/A)$, proving (MV18) by considering the larger term.

**Step 3. Choosing a height at a prescribed width, author proof under (MV12).** For every fixed $0<\eta<1/4$ and every sufficiently large integer $n$, there is a deterministic dyadic $m\le 2n^4$ depending on $a,n,\eta$ with an integer interval $[l,r]$ of displacements satisfying
$$
 0\le l< r\le C n^4,\qquad r-l\ge 4 n ,
$$
such that for any deterministic starting column $i$,
$$
 \mathbb P\left\{
 U_{m,i}>n^{1/2+\eta}\ \text{ or }\
 \min_{j\in\{l,r\}} R_{m,i}(i+j)<-n^{1/2+\eta}
 \right\}\le C\exp(-c n^{\eta/3}).
 \tag{MV22}
$$
These assertions hold in every deterministic translate of the slab.

Take $\delta=\eta/16$, $B=n^{1/2+\eta/4}$ and let $m_*$ be the least dyadic number at least $n^4$. Take the first dyadic $m\le m_*$ with $A_m\ge Bm^\delta$ if it exists. In that case $m\to\infty$ uniformly by (MV14), and $V=A_m\le4Bm^\delta$ by (AT6). Condition (MV16) holds, and (MV18) gives
$$
 w_m(V)\ge c B^2\log^{-5}(2m)>4n+1
$$
for large $n$. If there is no such $m$, take $m=m_*$ and $V=Bm^\delta$. Then (MV16) still holds. Now
$$
 w_m(V)\ge w_m\ge c m/D_m^2\ge c m/V^2>4n+1
$$
by (MV14) and $V\le C n^{1/2+\eta/2}$. This last upper bound on $V$ holds in both cases.

Take the extreme low-cost columns $l,r$ at parameter $V$. Their size bound follows from $d_m(j)\ge c j$ for $j\ge C m$. The first event in (MV22) is bounded by (MV17), and the other by (AT5), since $\mathbb E|R_{m,0}(j)|\le d_m(j)+2D_m\le 4V$ at the two chosen columns. This proves the claim.

## From one interval to a longer interval

**Step 4. A deterministic comparison, author proof.** Fix a mean $a\in I$ for the stationary profile. For an interval $[0,n]$ on the bottom row choose any other horizontal mean $c'\in I'$. Use the ordinary slab scores of Step 3 at this **other** mean, denoted here by $R_i(y)$, with the corresponding height $m$, columns $l,r$, and threshold $h=n^{1/2+\eta}$. Suppose the inequalities in (MV22) hold without failure for both $i=0,n$. On the top row use the height
$$
 P'(y)=B_a((y,m),(0,m))+c'y.
$$
Set $H_i'=\max_{y\ge i}\{R_i(y)+P'(y)\}$ and let $Y_i$ be the maximizing terminal. The two terms involving $c'y$ cancel at every terminal. Thus these are the actual stationary optimizing terminals at mean $a$, and
$$
 \begin{split}
 T&=H_0'-H_n'=S_0^a(n)-(c'-a)n,\\
 P'(x)-P'(y)&= S_{(x,m)}^a(y-x)-(c'-a)(y-x)\quad(x<y).
 \end{split}
$$
For $y\ge n$, $D(y)=R_0(y)-R_n(y)$ is nonincreasing in $y$. For $y<z$ in this range the paths from zero to $z$ and from $n$ to $y$ meet in the slab, so exchanging their remaining parts gives $D(y)\ge D(z)$. Both linear subtractions cancel in this comparison.

If $T>2h$, then $Y_0<n+l$. Otherwise
$$
 T\le D(Y_0)\le D(n+l)\le 2h
$$
by the ordinary bound at zero and the lower comparison for $n+l$ from $n$. Testing instead at $n+r$ from $n$ gives
$$
 T\le2h+P'(Y_0)-P'(n+r).
$$
There is therefore a top interval $[Y_0,n+r]$ of length greater than $4n$ whose actual stationary slope exceeds $c'$. If $T<-2h$, then $Y_n>r$, since otherwise
$$
 T\ge D(Y_n)\ge D(r)\ge-2h.
$$
Testing at $l$ from zero gives $T\ge-2h+P'(l)-P'(Y_n)$. The interval $[l,Y_n]$ of length greater than $4n$ has stationary slope below $c'$. In both cases the new **left** endpoint has horizontal displacement at most $C n^4$ from the old left endpoint, whether or not the new length has a deterministic upper bound. These arguments apply with the same conclusions after translation.

**Step 5. Iteration, author proof under (MV12).** It suffices to take $0<\epsilon<1/4$. Set $\eta=\epsilon/4$, $\alpha=1/2-\epsilon/2$. Fix an initial length $N$ sufficiently large and a mean $a\in I$. For $n\ge N$ define
$$
 d_*=\tfrac14 N^{-1/2+\epsilon},\qquad
 d_n=d_*+n^{-\alpha},\qquad e_n'=d_*+3n^{-\alpha}/4.
$$
Then $d_N<N^{-1/2+\epsilon}$ for all sufficiently large $N$. Also $e_n'\ge d_k$ for $k\ge4n$, and
$$
 (d_n-e_n')n=\tfrac14 n^{1/2+\epsilon/2}>2n^{1/2+\eta}.
$$
Both means $c'=a\pm e_n'$ lie in $I'$ for all $n\ge N$ by compact containment. Choose the ordinary slabs of Step 3 deterministically at both means for every such $n$.

Each step of Step 4 increases the row by at most $2n^4$ and moves the left endpoint horizontally by at most $C n^4$, with the next length at least $4n$. Starting at zero, the possible left endpoints at any stage of current length $n$ therefore belong to $[0,C_1 n^4]^2$ with a fixed $C_1$. This follows by summing the fourth powers geometrically backwards from the current length. By (MV22) and a union bound, except on probability at most
$$
 C\sum_{n\ge N} n^8 \exp(-c n^{\eta/3}) ,
 \tag{MV23}
$$
the two ordinary comparisons required at each of the two means hold for every one of these translated intervals at every length $n\ge N$.

If $S^a_0(N)>N^{1/2+\epsilon}$ on this event, then the initial excess slope is greater than $d_N$. At any interval of length $n$ where it exceeds $d_n$, take $c'=a+e_n'$. The condition $T>2h$ in Step 4 holds. The resulting interval of length $k>4n$ has excess greater than $e_n'\ge d_k$. This gives an infinite sequence of tested intervals with excess greater than $d_*$. For the other sign take $c'=a-e_n'$ and use the case $T<-2h$ to propagate the deficit instead.

For each fixed $N,a$, the threshold $d_*>0$ is fixed. By [09, (L1)](../../results/09-labels/proof.md) for horizontal sums and a union bound over the indicated polynomial number of translates, almost surely only finitely many lengths have a tested interval with absolute excess slope exceeding $d_*$. There is no need for uniformity of (L1) in this last step. Thus (MV23), with constants uniform in $a\in I$, bounds the probability in (MV13). Its sum is smaller than every inverse power of $N$ up to a constant, which proves the theorem.

**Consequence.** For any fixed finite $q\ge1$ and $\epsilon>0$, uniformly over $a\in I$,
$$
 \left\|\max_{1\le k\le n}|S_0^a(k)|\right\|_q
 \le C_{q,\epsilon} n^{1/2+\epsilon}.
 \tag{MV24}
$$
Indeed on a dyadic block of lengths $l\le k<2l$ the excess event has probability at most $C_p l^{1-p}$ by (MV13). Its contribution in the indicated norm is at most $C_q l\,(C_p l^{1-p})^{1/(2q)}$ by uniform unit moments and Hölder. Use $p>1+2q$ and sum over blocks, bounding each good part by $(2l)^{1/2+\epsilon}$. This argument applies to all polynomially many tested blocks of comparable length by increasing $p$.
