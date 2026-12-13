# Separation of affine maximizing inputs from one spatial quantile

Let the vertex weights $W$ be real, i.i.d., with a finite second moment and mass at the upper endpoint strictly below $p_c$. Use the arriving convention of [117](../117-limits/proof.md), starting on the deterministic line of slope $f$,
$$
 F_i^f(0)=fi,\qquad F_i^f(s+1)=W_{i,s+1}+\max(F_{i-1}^f(s),F_i^f(s)).
$$
Use the same array for all slopes. Denote the set of initial stations winning at output zero at time $T$ by $\mathcal I^f$, and write
$$
            X_k^f(s)=F_k^f(s)-F_0^f(s)-fk.
$$

**Theorem.** For every $0<\eta<1$ there are $\epsilon>0$ and $C<\infty$ depending only on the law and $\eta$ such that the following holds for integers $T,k\ge1$, $c\in\mathbb R$, $h>0$. Suppose
$$
 \begin{split}
  &\mathbb P\{|X_k^f(T)|>\epsilon hk\}\le\epsilon
                         \quad(f=c+jh,\ -2\le j\le2,\ j\in\mathbb Z),\\
  &\frac1T\sum_{s=0}^{T-1}\mathbb P\{X_k^c(s)-X_k^{c-h}(s)<-hk/2\}
                                            \le\epsilon .
 \end{split}                                                    \tag{AS1}
$$
Then
$$
    T\ge C k(1+hk)^2\quad\Longrightarrow\quad
    \mathbb P\{\min\mathcal I^{c+2h}-\max\mathcal I^{c-2h}\le k\}<\eta .
                                                                  \tag{AS2}
$$
This applies uniformly to all sufficiently high two-sided clips. For example, the first test of (AS1) with $\epsilon$ halved and imposed at all times through $T$ suffices for both tests when $\epsilon\le1/2$. Only length $k$ occurs. There is no assumption on the shape or on the absolute positions of the inputs.

## 1. A close pair forces three heights into deterministic intervals

By the subcritical path estimate of [93 §4](../93-bounded/proof.md), as in [257 §3](../257-spread-quantiles/proof.md), choose $a_0<a_1$, $p_1=\mathbb P(W\ge a_1)>0$ and $0<\rho\le1$ so that outside probability $C_0 e^{-c_0T}$ every path ending at zero has at least $\rho T$ charged weights at most $a_0$. This uses the indicator field above $a_0$ at parameter below $p_c$ and reversal of the path. Keep these parameters fixed throughout.

Write $Y$ for the event in (AS2) and set $R=hk$. Choose $0<\delta<\eta/100$ and an integer $M$ with $(1-\delta)^M\le\delta$. At stations $i=10k,20k,\ldots,10Mk$, require
$$
     |F_i^f(T)-F_0^f(T)-fi|\le R
                            \qquad(f=c+jh,\ -2\le j\le 2).
$$
The total failure probability is at most $50M\epsilon$ by summing adjacent length $k$ errors and using translation invariance if $10M\epsilon\le1$. Indeed spatial translation by $l$ adds $fl$ to the height field in joint law.

The height at a fixed station is the maximum of affine functions of $f$ with slopes the corresponding inputs. On $Y$ the four successive secants between the five tested labels at output zero lie in an interval of length $k$. Each lies between the largest winning input at the lowest slope and the smallest winning input at the highest slope. At a translated output $i$ each secant differs from its counterpart at zero plus $i$ by at most $2k$ on success of the spatial tests. Therefore for each central label $f=c-h,c,c+h$ the sets of winning inputs at the $M$ translated outputs lie in disjoint intervals, since the enclosing intervals have length at most $5k$ and their offsets differ by at least $10k$. For this fixed $f$, maximizing paths to distinct translated outputs cannot meet. A meeting would allow exchanging their optimal prefixes, giving a common winning input.

For each central label take a deterministic lower $\delta$-quantile $a_f$ of $F_0^f(T)$, so
$$
   \mathbb P(F_0^f(T)<a_f)\le\delta,\qquad
   \mathbb P(F_0^f(T)>a_f)\le1-\delta .
$$
If also $F_0^f(T)>a_f+2R$, all $M$ strict tests $F_i^f(T)-fi>a_f$ have disjoint witnessing paths. Their probability of disjoint occurrence is at most $(1-\delta)^M$, by the product estimate in the disjoint occurrence subsection of [92](../92-full/tex/paths.tex). Indeed all tests are increasing in independent site weights, the affine starting scores are deterministic, and a qualifying path certifies the strict inequality. The finite binary approximation there applies also with atoms and both unbounded tails by approximating each quantile from below, allowing $-\infty$ at probability zero and using almost sure convergence at the sampled uniforms.

Consequently there is an event $E\subset Y$ of probability at least $\mathbb P(Y)-6\delta-50M\epsilon$ on which
$$
           a_f\le F_0^f(T)\le a_f+2R
                            \qquad(f=c-h,c,c+h).                 \tag{AS3}
$$
Here we retain the spatial tests. We can take $\epsilon$ small enough that $6\delta+50M\epsilon\le\eta/4$.

## 2. A predictable window on each cut

Write
$$
       A_i(s)=F_i^c(s)-F_i^{c-h}(s),\qquad B_i(s)=F_i^{c+h}(s)-F_i^c(s).
$$
Convexity gives $A_i\le B_i$. The sequence $A_i(s)$ is nondecreasing in $i$, by induction from $A_i(0)=hi$. In the next layer $A_i(s+1)$ lies between $A_{i-1}(s)$ and $A_i(s)$ because the same weight is added and the two maxima use the same pair of indices. In particular $h(i-s)\le A_i(s)\le hi$.

Choose a maximizing path to zero at $c$ by a deterministic tie rule, with station $i_s$ at time $s$. Testing its suffix at $c-h$ and $c+h$ gives
$$
         A_0(T)\le A_{i_s}(s)\le B_{i_s}(s)\le B_0(T).
$$
On $E$, $B_0(T)-A_0(T)\le2R$ by the secants on $Y$. Thus with $b=a_c-a_{c-h}-3R$ deterministic,
$$
                b<A_{i_s}(s)\le b+7R\qquad\text{on }E .           \tag{AS4}
$$
At time $s<T$ let $x_s$ be the unique integer with $A_{x_s}(s)< b\le A_{x_s+1}(s)$. It is measurable using only the layers through $s$. On $E$ we have $i_s\ge x_s+1$, and $i_s>x_s+32k$ implies $A_{x_s+32k}(s)\le b+7R$.

We check the bias from selecting the crossing cell. At fixed $s$ omit $s$ and for $x\in\mathbb Z$ let
$$
        D_x=\{t:A_x<t\le A_{x+1},\ A_{x+32k}\le t+7R\}.
$$
The random sets translate in joint law with level shift $hl$ under spatial displacement $l$. Hence
$$
 \begin{split}
 \mathbb P(A_{x_s+32k}\le b+7R)
  &=\sum_{x\in\mathbb Z}\mathbb P(b\in D_x)\\
  &=\frac1k\mathbb E\sum_{j=0}^{k-1}\#\big(D_j\cap(b+h\mathbb Z)\big).
 \end{split}                                                      \tag{AS5}
$$
For each $j$ the expectation in the second line counts the same translated sum as the first line. The $D_j$ are disjoint by the half-open convention. For $0\le j<k$ they lie in $[A_{32k}-7R,A_k]$. This contains at most $7k+1$ points of the lattice and is empty unless $A_{32k}-A_k\le7R$. The latter event forces at least one of the $31$ successive length $k$ increments to be less than $R/2$. By translation and (AS1),
$$
           \sum_{s<T}\mathbb P(E,\ i_s>x_s+32k)\le 248\epsilon T .
                                                                    \tag{AS6}
$$
The lattice count avoids any moment assumption on the size of a selected jump.

## 3. Fresh weights in the windows

On layer $s+1$, in the backward cone to zero, mark stations from $x_s+1$ to $x_s+32k+1$ inclusive. Denote the marks by $I_z$ and put
$$
                 S=\sum_z I_z(W_z-\mathbb E W),\qquad
                       Q=F_0^c(T)-a_c .
$$
The marks are predictable, so $\mathbb E S^2\le33kT\operatorname{Var}W$. If $\mathbb P(Y)\ge\eta$ then $\mathbb P(E)\ge3\eta/4$. By (AS6) and the one-step displacement in $\{0,1\}$, the expected number on $E$ of marked low vertices ($W_z\le a_0$) on the chosen path, counted as zero off $E$, is at least
$$
         \rho T(3\eta/4-C_0e^{-c_0T})-248\epsilon T
                                       \ge \rho\eta T/2           \tag{AS7}
$$
for sufficiently small $\epsilon$ and large $T$.

Clip the identity at $\pm(2R+a_1-a_0)$ to give a function $\psi$. As in 257 use an independent copy of the single weight at $z$ and denote the altered height test by $Q^{(z)}$. We obtain
$$
 \begin{split}
     \mathbb E S\psi(Q)
      &=\tfrac12\sum_z \mathbb E I_z(W_z-W_z')
                          \big(\psi(Q)-\psi(Q^{(z)})\big)\\
      &\ge p_1(a_1-a_0)^2\rho\eta T/4 .
 \end{split}                                                       \tag{AS8}
$$
In each summand the mark is unchanged and the product is always nonnegative. At a vertex counted in (AS7), if $W_z'\ge a_1$, testing the same path increases the score by at least $a_1-a_0$. By (AS3), $Q\in[0,2R]$, so at least this much increase survives clipping. Only the old sample has to satisfy $E$.

Cauchy–Schwarz in (AS8) gives $T\le C_1 k(1+R)^2$. Taking the constant in (AS2) larger than $C_1$ and the fixed time threshold in (AS7) gives a contradiction. Only the subcritical constants, the low and high thresholds and the upper bound for the second moment have to be uniform over the clips. $\square$
