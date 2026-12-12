# Close positions of two paths by an upward competition interface

The model and heights are those of [the pair theorem](basin.md), using the selected uniform law. Write $H(x)=B(x,0)$ and use $u_{s,i}=(i,s-i)$, now counting levels **up** from the starting points
$$
 A=u_{0,0},\qquad B_0=u_{0,m},\qquad m\ge1.
$$
The terminal positions of their recovering paths on level $s$ are indexed by $Y_s(0)$ and $Y_s(m)$. Put
$$
 d_s=Y_s(m)-Y_s(0),\quad p_s(m)=\mathbb P(d_s>0),
 \quad r_s(m,k)=\mathbb P(1\le d_s\le k).
$$
Thus $p_s(1)=p_s$ of [the pair theorem](basin.md). Let $D=H(A)-H(B_0)$ and couple $\tilde D$ by keeping the weights of levels below $T$ and redrawing all the others independently. Write $V_T(m)=\mathbb E|D-\tilde D|$. The quantity $V_T(1)$ agrees with (TF4) in [the two-field proof](twofields.md). Translate the common slab to see this. In particular $V_T(1)$ is bounded and tends to zero by the deterministic Busemann limits and $L^2$ martingale convergence.

**Theorem 1. Author proof.** There is a constant $C$ independent of $T,m,k$ such that for $T\ge2$, $1\le m,k\le T$,
$$
 \sum_{s=T}^{2T-1}r_s(m,k)
 \le C\sqrt{T(k+\log(2T))\log(2T)}\,V_T(m)
       + C\log(2T)\,p_T(m)+C T^{-6}. \tag{UP1}
$$
For $m=1$ the sequence $r_s(1,k)$ is nonincreasing in $s$. Thus uniformly for $1\le k\le T$, $T\ge4$,
$$
 r_T(1,k)\le C\sqrt{\frac{(k+\log(2T))\log(2T)}T}\,
 V_{\lfloor T/2\rfloor}(1)
 + C T^{-1}\log(2T)\,p_{\lfloor T/2\rfloor}+C T^{-7}. \tag{UP2}
$$
In particular the chance that **two adjacent sites on one terminal layer both receive paths from the layer $T$ steps below** is $o(T^{-1/2}\log(2T))$. This is a bound for the triple of inverse cuts, as distinct from the triple of ordinary paths in (B2).

## Predictable scores

For a fixed $s\ge1$ let $L_A(j)$ and $L_B(j)$ denote the ordinary maximum scores from $A,B_0$ to $u_{s,j}$, omitting the terminal weight, with value $-\infty$ at inaccessible sites. Suppress their dependence on $s$. We have
$$
 H(A)=\max_j(L_A(j)+H(u_{s,j})),\qquad
 H(B_0)=\max_j(L_B(j)+H(u_{s,j})).
$$
For use in taking differences of these equations one may always subtract a common reference at a fixed site above level $s$. Then each terminal height is its own fresh weight $w_{s,j}$ plus a random quantity measurable on strictly higher levels. In particular the maximizing indices are almost surely unique.

On the union of the two reachable sets define $x_s(j)=L_A(j)-L_B(j)$ with values $\pm\infty$ when needed. On the overlap this function is nonincreasing in $j$. This follows by intersecting and exchanging tails of paths from $A$ to the larger index and $B_0$ to the smaller. If there is a gap between the reachable sets, extend $x_s$ there by $+\infty$. The extended values on $[0,m+s]$ are nonincreasing, starting at $+\infty$ and ending at $-\infty$. For each real $\theta$ set
$$
 J_s(\theta)=\max\{j:x_s(j)\ge\theta\},\qquad
 \mathcal J_s(\theta)=[J_s(\theta)-K+1,J_s(\theta)]\cap[0,m+s]\cap\mathbb Z,
$$
where $K\ge1$ is an integer. These sites are known before drawing the level-$s$ weights. If $d_s>0$ then
$$
 x_s(Y_s(0))>D>x_s(Y_s(m)),
 \qquad Y_s(0)\le J_s(D)<Y_s(m).                         \tag{UP3}
$$
Indeed the two optimizing terminals win strictly against each other's scores in their respective starts.

Let $\psi(w)=w(1-w)$. For $R>0$, put
$$
 Z_\theta=\sum_{s=T}^{2T-1}\ \sum_{j\in\mathcal J_s(\theta)}(2w_{s,j}-1).
$$
The following exact identity is the key to (UP1).
$$
 \int_{-R}^R\mathbb E[\mathbf1_{\{D\ge\theta\}}Z_\theta]\,d\theta
 =
 \mathbb E\left[\mathbf1_{\{|D|<R\}}
 \sum_{s=T}^{2T-1}\psi(w_{s,Y_s(0)})
   \mathbf1_{\{d_s>0,\ Y_s(0)\in\mathcal J_s(D)\}}\right]. \tag{UP4}
$$
To prove it, for a fixed $s,j$ condition on all weights except $w_{s,j}=u$. The interval membership as a function of $\theta$ is fixed. Integrate the threshold indicator times that membership in $\theta$ before integrating against $2u-1$. This gives a Lipschitz function of $D$, namely the indefinite integral of $\mathbf1_{\{|\theta|<R,\ j\in\mathcal J_s(\theta)\}}$ up to $D$. The argument $D$ is piecewise affine in $u$ with slope
$$
 \mathbf1_{\{Y_s(0)=j\}}-\mathbf1_{\{Y_s(m)=j\}}
$$
almost everywhere. The composition has the usual derivative on each nonconstant piece except at finitely many points, and has derivative zero on the constant pieces. Integration by parts against $2u-1$ integrates this derivative against $\psi(u)$. On a negative-slope piece, $j=Y_s(m)$ and $d_s>0$, hence $j>J_s(D)$ by (UP3). On a positive-slope piece $j=Y_s(0)$ and $d_s>0$. This proves (UP4) by summation. No coefficient depending on a future recovery path is treated as predictable.

## Bounds for (UP4)

For fixed $\theta$, conditionally on the layers below $T$, $Z_\theta$ is a sum of centered fresh variables with predictable selection and at most $TK$ summands. The conditional exponential moment estimate for bounded centered summands gives
$$
 \mathbb P\{|Z_\theta|>C_1\sqrt{TK\log(2T)}\}\le T^{-30}
$$
for a sufficiently large constant. The conditional mean of $Z_\theta$ is zero and, given these layers, the redrawn $\tilde D$ is independent of it. Subtract $\mathbf1_{\{\tilde D\ge\theta\}}$ inside the expectation on the left of (UP4). Using the bound $|Z_\theta|\le TK$ on the exceptional event, that side is at most
$$
 C_1\sqrt{TK\log(2T)}\,V_T(m)+2R TK T^{-30}.              \tag{UP5}
$$
Here the integral of the absolute difference of the two indicators is at most $|D-\tilde D|$ for each sample.

Take $L=\lceil C_2\log(2T)\rceil$, $K=k+L$ and $R=C_3m\log^4(2T)$. Assume first that $T$ is large enough that $L<T$. Except with probability at most $T^{-20}$ we have $|D|<R$ by [01, (M1)](../../results/01-moments/proof.md), representing $D$ by $2m$ signed unit increments. Also, except with probability at most $T^{-20}$, each segment of $L$ successive weights along any up-right path within the indicated cones in levels $T$ through $2T-1$ has at least $L/2$ weights in $[1/128,127/128]$. For a specified starting vertex there are at most $2^L$ paths and on each path the probability of failure is at most $2^L(2/128)^{L/2}$. The possible starting vertices are $O(T^2)$, so $C_2$ can be taken large enough.

Write $\tau=\inf\{s:d_s=0\}$ with the value $+\infty$ allowed. For a visit $s\in[T,2T)$ with $1\le d_s\le k$, $s+L\le 2T$ and $\tau\ge s+L$, every $s\le t<s+L$ has $1\le d_t\le k+L$. By (UP3), $Y_t(0)$ is then in the selected window at $\theta=D$. On the good event, the sum of the $L$ corresponding terms on the right of (UP4) is at least $cL$. Each $t$ can be used at most $L$ times. The number of visits omitted because of the last layer or coalescence is at most $2L\mathbf1_{\{d_T>0\}}$ since the paths stay together after meeting. Consequently the right side of (UP4) is at least
$$
 c\left(\sum_{s=T}^{2T-1}r_s(m,k)-2L p_T(m)-2 T^{-19}\right).
$$
Combine with (UP5) to get (UP1), enlarging constants for the finitely many smaller values of $T$.

## Translation and monotonicity

For $m=1$, translate the starts to level $-s$ and the terminals to level zero. Use $P_s$ of [the pair proof](basin.md), and put $\mathcal O_s=P_s(\mathbb Z)$. For each realized map the indices $i$ with $1\le P_s(i+1)-P_s(i)\le k$ correspond bijectively by $i\mapsto P_s(i)$ to the occupied sites $j\in\mathcal O_s$ with some other occupied site in $(j,j+k]$. Indeed the map is nondecreasing and $i\le P_s(i)\le i+s$, so a given occupied site has a last preimage. Translating this correspondence and summing the finitely many possible offsets gives
$$
 r_s(1,k)=
 \mathbb P\{0\in\mathcal O_s,\ \mathcal O_s\cap[1,k]\ne\varnothing\}.
$$
The sets $\mathcal O_s$ decrease with $s$. This proves monotonicity and the interpretation at $k=1$. To apply (UP1) at $\lfloor T/2\rfloor$ when $k$ is slightly larger than that quantity, the proof of (UP1) works unchanged for $k\le3T$ there, with larger numerical constants. This yields (UP2).

For example a bound $v_A(l)\le C l^\beta$ with $1<\beta<2$ would give, for some $\zeta'>0$,
$$
 r_T(1,k)\le C'\sqrt{k+\log(2T)}\,\sqrt{\log(2T)}\,
 T^{-3/(2(1+\beta))-\zeta'}
$$
using the last step of [the two-field proof](twofields.md) and the bound $p_T\le C T^{-1/(1+\beta)-\zeta}$ of [the delayed score calculation](../../results/18-delayed/proof.md). Indeed $V_T(1)\le C p_T^{1-\beta/2}$ and $1/2+(1-\beta/2)/(1+\beta)=3/(2(1+\beta))$. This last example is conditional.

**Open.** The upward estimate is not a summability result for the inverse triple. Moreover two paths selecting a target under different upper profiles need not have adjacent positions at a deterministic intermediate level. I have not yet obtained control of the outer event of [(TC2)](contact.md) from (UP1).
