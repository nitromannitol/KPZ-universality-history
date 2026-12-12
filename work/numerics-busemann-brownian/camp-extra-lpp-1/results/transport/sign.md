# Signs at separated antidiagonal slopes

Use the hypotheses preceding [Theorem TP](proof.md), including (TP1), without assuming diffusive tightness. Assume also that each outgoing increment is measurable in the weights of the forward quadrant of its starting vertex, as for the point-to-point limit. Write $a=e_1-e_2$, $H_i=B(ia,0)$ and $D_i=H_i-H_{i+1}$.

**Proposition TS, proved.** For every pair $i<j$ of integers, there exist bounded nondecreasing functions $f,g$ such that
$$
 \operatorname{Cov}(f(D_i),g(D_j))>0 .
 \tag{TS1}
$$
This holds also for two nonempty blocks separated by a gap of arbitrary finite length, using their sums as the two arguments. In particular negative association of the antidiagonal slopes fails at every fixed minimum separation. For the uniform law and direction of [01, Corollary 2](../../main/results/01-moments/proof.md), there are also bounded nondecreasing functions with strictly negative covariance at separation one.

The positive covariance comes from a deterministic bound on peaks of a recovering profile. The two individual tails needed to use that bound follow from iterating a finite rectangle of fresh services. The last assertion uses the strict inequality in [LI5](../ladder/interpolation.md).

## Step 1, proved. Both tails are unbounded

We first show that each fixed horizontal or vertical block of positive length has an arbitrarily small nonnegative total with positive probability. We explain the horizontal case and use reflection for the other. Read rows right to left, set $A_i^j=B((-i,-j),(-i+1,-j))$, $Y_i^j=B((-i,-j),(-i,-j+1))$, $W_i^j=W_{(-i,-j)}$. The outgoing $A_i^j,Y_i^j$ satisfy (RN1) in [the row notation](../stationary/renewal.md) with input $A_i^{j-1}$ and output $A_i^j$. For $n$ fixed and $d>0$ so small that $\mathbb P(W\geq4d)>0$, choose $l$ with $\mathbb P(\sum_{i=1}^n A_i^0\leq3ld)>0$. Impose $W_0^j\geq4d$ and $W_i^j\leq d$ for $1\leq i\leq n$ and $1\leq j\leq l$. This event is independent of the upper inputs and has positive probability. The induction for (FM1) in [Step 1 of FM](../stationary/finite.md) uses only the recursion and these inequalities. Explicitly, setting $S_i^j=\sum_{r=1}^i A_r^j$ gives
$$
 S_i^j=W_i^j+\max(S_i^{j-1}-Y_0^j,S_{i-1}^j),\qquad
 S_i^j\leq id+\max(0,S_n^0-3jd)
$$
for these $i,j$, using $S_0^j=0$ and $Y_0^j\geq4d$. Thus $S_n^l\leq nd$. Stationarity gives the asserted positive probability. This argument uses no hidden Markov representation.

In a fresh row, independently require $W_i^1\geq4d$ for $1\leq i\leq n$ while $S_n^0\leq nd$. The recursion gives $Y_n^1\geq\sum_{i=1}^n(W_i^1-A_i^0)\geq3nd$. Thus the vertical increment has unbounded support, and reflection gives the horizontal assertion. At the vertex $ia-e_2$ whose north and east neighbors are $ia,(i+1)a$, the horizontal and vertical increments are respectively $W+(D_i)^+$ and $W+(-D_i)^+$. The boundedness of $W$ proves that $D_i$ has unbounded support on both sides.

For an integer $s>0$ the same is true of $H_i-H_{i+s}=\sum_{k=i}^{i+s-1}D_k$. Use the common predecessor $z=ia-s e_2$ and write
$$
 H_i-H_{i+s}=B(z,z+s e_1)-B(z,z+s e_2).
$$
To make this positive and arbitrarily large, start with $B(z,z+e_1)$ arbitrarily large. If the first horizontal step in a recovering path occurs after $k<s$ vertical steps, its prefix cost through that horizontal step is at most $(k+1)b$. Subtracting the nonnegative vertical cocycle from $z+e_1$ to $z+e_1+k e_2$ shows $B(z,z+e_1)\leq(k+1)b$. Thus on $B(z,z+e_1)>sb$ all the first $s$ steps are vertical, giving $B(z,z+s e_2)\leq sb$, while $B(z,z+s e_1)\geq B(z,z+e_1)$. Reflection gives the negative tail.

## Step 2, proved. A peak bound

For $d<e$ and $d<r<e$, recovery through $l=e-d$ steps gives
$$
 H_r\leq \max(H_d,H_e)+bl .
 \tag{TS2}
$$
In fact the columns at level $l$ reachable from the two outer starts cover the ones reachable from the middle. Each outer height dominates the terminal heights of all its reachable vertices by nonnegativity and additivity. A recovering path from the middle adds at most $bl$ to its terminal height.

Take $d<r\leq s<e$ with $X=H_d-H_r$, $Y=H_s-H_e$. For $M=b(e-d)$ the events $X<-M$ and $Y>M$ are disjoint. Otherwise (TS2) fails at $r$ if $H_d\geq H_e$ and at $s$ otherwise. Both probabilities are strictly positive by Step 1. Thus
$$
 \operatorname{Cov}(\mathbf1_{\{X\geq-M\}},\mathbf1_{\{Y>M\}})
 =\mathbb P(X<-M)\mathbb P(Y>M)>0 .
$$
This gives (TS1) including the two-block assertion.

## Step 3, proved for the uniform law at the cited direction. The opposite sign

Let $A_i=D_i^+$, $Q_i=(-D_i)^+$, $m=\mathbb EW$, $\tau^2=\operatorname{Var}W$, and $C_j=\operatorname{Cov}(A_0,Q_j)$. The required second moments follow from [01, Theorem 1](../../main/results/01-moments/proof.md). At the previous level the slope at index $i$ is $A_i-Q_{i+1}+W_i-W_{i+1}$ with fresh i.i.d. weights independent of the $D$ field. This follows by subtracting two neighboring recursions. As in [the antidiagonal calculation (AD2)](../../main/notes/diffusivity/REPORT.md), equating lag $k$ covariances gives, for $R_j=C_j-C_{1-j}$,
$$
 R_{k+1}-R_k=\tau^2(2\mathbf1_{\{k=0\}}-\mathbf1_{\{k=1\}}-\mathbf1_{\{k=-1\}}).
$$
Mixing under translation by $a$ gives $C_j\to0$ at both ends, so $C_1-C_0=\tau^2$. Since $A_0Q_0=0$, and the two means are $\mu_1-m,\mu_2-m$ by Step 1,
$$
 C_1=\tau^2-(\mu_1-m)(\mu_2-m)>0 .
$$
Indeed [LI5](../ladder/interpolation.md) gives $\mu_1<m+u\tau$ and $\mu_2<m+\tau/u$ for the unique $u>0$ satisfying $\tau(u-1/u)=\mu_1-\mu_2$. Both differences from $m$ are positive by (TP1). Hence $A_0$ and $-Q_1$ have strictly negative covariance, and truncating both at a sufficiently large absolute value preserves the strict sign by second moments.

## Scope

The tests in Step 2 depend on the span of the two blocks. The argument provides no quantitative lower bound at a fixed scale of typical fluctuations. It leaves open sign estimates up to a summable error and the Brownian limit itself.
