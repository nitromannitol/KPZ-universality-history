# Inserting an independent strip along the price boundary

Consider the stationary arriving setting of [117](../117-limits/proof.md), at slope $d$, for the real i.i.d. laws of the goal. Fix integers $k,n\ge1$ and a real number $\beta$. This is an extra amount on the right of a mixed maximum. It does not change the boundary rule. Use a short ordinary array $W$ up to time zero, with terminals $0,k$, price $\lambda$ on the latter, continuation scores $g_t(i)$ excluding the site at $t\le0$, and preference boundaries $x_t$ as in [143](../143-ordinary-contacts/proof.md). The left group includes $x_t$. Use its convention in gaps, so $x_t-x_{t-1}\in\{0,1\}$. Prices at ties between terminals can be discarded.

Conditional on $W$ use fresh i.i.d. weights $U$, and form the array
$$
    \widetilde W_t(i)=
      \begin{cases}
        W_t(i)     & i\le x_t,\\
        U_t(i)     & x_t<i\le x_t+n,\\
        W_t(i-n)   & i>x_t+n .
      \end{cases}                                             \tag{FS1}
$$
Use $\widetilde H$ for its stationary heights at label $d$. Define
$$
 B_t=\max\left\{\max_{i\le x_t}
            (\widetilde H_i(t)+g_t(i)),\
       \max_{i>x_t}(\widetilde H_{i+n}(t)-nd+\beta+g_t(i))\right\}.
$$
Use the same pin on the whole height field. Then
$$
 \begin{split}
          B_t&\ge B_{t-1},\\
    \int_{\mathbb R}\sum_{t\le0}\mathbb E(B_t-B_{t-1})\,d\lambda
             &\le \tfrac12\{V(k+n)-V(k)+\beta^2\} .
 \end{split}                                                   \tag{FS2}
$$
In fact equality holds, as shown in §3. For $1\le n\le k$ the last bound is at most $C_d n(1+q_k)+\beta^2/2$ by (U2) in 117, since $q_{k+j}\le(1+j/k)q_k$.

## 1. The independent experiment at a fixed cut

The following formulation of (FS2) uses only the original continuation, an ordinary stationary input $h$ at a fixed cut $a<0$ independent of this continuation, and fresh independent weights in the strip. Pin $h$ at that cut. With $B_a(h)$ given by the same formula, start the arriving evolution at $h$ and use (FS1) from $a+1$ to $a+l$, $1\le l\le-a$. Write $\mathcal B(a,l)$ for the maximum over paths from any station $i$ at $a$ to a station $j$ at $a+l$ of
$$
 h_i+\sum_{a<t\le a+l}\widetilde W_t(i_t)
  +\begin{cases}
       g_{a+l}(j) & j\le x_{a+l},\\
       -nd+\beta+g_{a+l}(j-n) & j>x_{a+l}+n,\\
       -\infty &\text{otherwise}.
    \end{cases}                                               \tag{FS3}
$$
The path has $i_a=i$, $i_{a+l}=j$ and increments zero or one. Use
$$
      p_a(u,L)=\mathbb P_U\{\exists\,1\le l\le\min(L,-a):
                      \mathcal B(a,l)\ge B_a(h)+u\},
               \qquad u>0,\quad L\ge1\text{ integral},
$$
conditioning on $h,W$ after the cut, meaning the input $h$ at $a$ and the short array on the later layers. Then
$$
 \int_{\mathbb R}\sum_{a<0}\mathbb E
              \int_0^\infty p_a(u,L)\,du\,d\lambda
      \le \frac L2\{V(k+n)-V(k)+\beta^2\}.                   \tag{FS4}
$$
One may use any restriction of paths on the left, for instance paths starting in the strip, staying in it and using just one ordinary weight on exit at the last step. One may also take the maximum over several exit times before $L$ using the same interior weights.

This gives an all-age estimate for a portion of the occupation problem [143](../143-ordinary-contacts/proof.md). Write $D_a^0$ as there, computed with $h$ and the short continuation, and choose $R\ge1$. If $k\ge n$, then for $\eta>0$
$$
 \int_{\mathbb R}\sum_{a<0}
     \mathbb P\{D_a^0\le R,\ p_a(R,L)\ge\eta\}\,d\lambda
       \le \frac{L}{\eta R}
               \big(C_d n(1+q_k)+\beta^2/2\big).              \tag{FS5}
$$
Thus a sufficiently likely improvement of size $R$ with $n\lesssim R^2$, $|\beta|\lesssim R$ and $L\lesssim R^3$ gives the relative fourth-power bound for those contacts. In particular, in (OC3) restricted on each shell $R\le u<2R$ to $p_a(R,L)\ge\eta$, the cost is at most $C\eta^{-1} R^{5-r}(1+q_k)$ when $R$ is dyadic and these parameter bounds hold. The power permits summation and absorption at large fixed $R$ when $\eta$ is fixed. This does not ensure the required probability or control the complementary contacts.

## 2. Monotonicity and use of a block

For each fixed price off null sets, the array (FS1) has the i.i.d. law. Reveal the layers backwards. Each boundary is determined by the strictly later short layers, and conditional on all those layers and later fresh weights the new layer has product law independent of them. This argument on a finite interval, extending downwards, gives the same independence of the entire new past up to $a$ from the short and fresh layers strictly after $a$. By the directional construction in 117 the height differences at $a$ use only this past. In particular the experiment in §1 has exactly the law needed for differences through the indicated times. A pin depending on other layers can be removed by subtracting one common input value.

To expand $B_t$ one step put $c_i=W_t(i)+g_t(i)$, $z_i=\max(c_i,c_{i+1})=g_{t-1}(i)$ and $x=x_t$. Away from predecessor $x$ the expansion uses the same group and continuation as $B_{t-1}$. At $x$ it uses both
$$
       \widetilde H_x(t-1)+c_x,\qquad
           \widetilde H_{x+n}(t-1)-nd+\beta+c_{x+1}.
$$
The older maximum retains just the one preferred by the continuation $c_x,c_{x+1}$. This proves monotonicity including an absent candidate. Ties within one terminal do not matter. In particular, although the fresh variables do not occur in this last step, they occur in the formation of its earlier input in a block.

With $h$ taken from the new stationary evolution, (FS3) is $B_{a+l}$ in the appropriate pin. Its maximum over the indicated $l$ equals $B_{\min(0,a+L)}$. Integration of the tail gives the expected difference from $B_a$, and each one-step increase occurs at most $L$ times on summing. This proves (FS4) from (FS2). The event in (FS5) contributes at least $\eta R$ in the conditional integral. On the stated shell in (OC3), use (FS4) for this same test with $D_a^0\le 2R$ in place of $D_a^0\le R$, and the bound $C R^{-r}$ on the two-weight tail over a shell of length $R$.

## 3. Integral over all prices

Take an independent stationary chain $H(u)$ with the same label, and an independent continuation through $m$ layers. Write $\Phi_0(h),\Phi_k(h)$ for the two unpriced outputs, $M(h)=\max(\Phi_0(h),\Phi_k(h)+\lambda)$ and $B(h)$ for the mixed formula at age $m$. With $h=H(0)$ define
$$
                       f_m=\mathbb E[B(h)-M(h)] .
$$
These expectations are pin invariant. By the expansion in §2,
$$
                  f_m-f_{m+1}=\mathbb E(B_{-m}-B_{-m-1}).
$$
Indeed for the mixed term use the new layer as in (FS1) on the independent earlier stationary input. For the two ordinary maxima use the short layer instead, making their difference zero. Both single layers give stationary differences independently of the continuation after them, and for the two computations the earlier input can have the same pin.

We verify that at almost every fixed price, writing $X=H_k(0)-H_0(0)$,
$$
                      f_m\ \longrightarrow\ \beta\mathbb P(X+\lambda>0).
                                                               \tag{FS6}
$$
Use the averaging argument of [150 §3](../150-extra-layers/proof.md). Use the same continuation throughout a **square** of averages over $0\le u,j<m$. Put $H^{u,j}=(H_{i+j}(u))_i$ and take the input to be $H^{u+n,j}$. The translated profile then uses $H^{u+n,j+n}$. Each summand has the same expectation by stationarity. Extend the independent continuation backwards with a fixed terminal layer to define its stationary difference $X_*$ at the two terminals.

Except on an event of probability tending to zero, simultaneously for all these inputs, the winning group for $B$ and for the ordinary priced maxima from both profiles is the right one at positive sign of $X_*+\lambda$ and the left one at negative sign. The unpriced optimizers to the winning terminal from either profile lie in that group. Indeed by (OI4) of [135](../135-old-input/proof.md) as ensured by [153](../153-spread/proof.md), the profiles for every $u,j$ on the finite cones, after removing $b(d)u+dj$ and the common reference pin, differ from the line of slope $d$ uniformly by $o_{\mathbb P}(m)$. The added constants are fixed. The all-pairs ordinary shape estimate and strict concavity localize all these optimizers to displacement fraction $v(d)+o_{\mathbb P}(1)$ as in 150. By (U1) in 117 both terminals are accessible and the unpriced difference of continuations there tends to $X_*$ simultaneously at such starts, using reversal as in 150. This proves the assertion whenever $\mathbb P(X_*=-\lambda)=0$.

On this event $B-M$ for the summand $u,j$ is
$$
 \mathbf1_{\{X_*+\lambda>0\}}\left(
       \Phi_k(H^{u+n,j+n})-\Phi_k(H^{u+n,j})-nd+\beta\right).
$$
The square average of the difference of the $\Phi_k$ terms converges to $nd$ in second norm. More generally for either terminal $i$ and $l=0,n$ the square average of
$$
          D^{u,j}_{i,l}=\Phi_i(H^{u+n,j+l})-\Phi_i(H^{u,j})
$$
tends in that norm to $nb(d)+ld$. After subtracting the plane at $(u,j)$ each output differs from the same image of the affine line, plus the common pin, by $o(m)$ in second norm uniformly even under the maximum, by (OI4) and nonexpansion. The signed sum of these errors over the two translated squares cancels on their intersection and has only $O_n(m)$ entries left. Dividing by $m^2$ proves the claim.

To discard the exceptional event it suffices to bound the second norm of the square average of $|B-M|$. For the reference $M(H^{u,j})$ choose its maximizing station. That station uses none of the next $n$ input layers in the independent chain. In each of the two profiles being compared, the same station can use a path from the reference station with all vertical or all horizontal steps, accounting for the spatial translation. Hence both $B$ and $M$ are at least the reference maximum minus $|\beta|+n|d|$ and the sum of absolute weights on the two paths. This last sum has uniformly bounded second norm for fixed $n$. The same single-terminal argument bounds the negative parts of $D^{u,j}_{i,l}$ in that norm. Thus the averages of their positive parts have bounded second norms by the signed convergence. The excess of either maximum over the reference is bounded above by $|\beta|+n|d|$ plus the sum of these positive parts over the two terminals and two shifts, since dropping restrictions on the candidates only increases a maximum. This proves the needed bound. Cauchy–Schwarz and the representation on the common good event prove (FS6).

Finally $f_0=\mathbb E[(Y+\lambda+\beta)^+-(X+\lambda)^+]$ where $Y=H_{k+n}(0)-H_0(0)-nd$. Both $X,Y$ have mean $kd$ and finite variance. Subtract (FS6) and integrate. More explicitly use $z=\lambda+kd$ and the nonnegative call remainder
$$
      (z+w)^+-z^+-w\mathbf1_{z>0},
$$
of integral $w^2/2$, with $w=Y-kd+\beta$ and $w=X-kd$. The remaining term is $\beta(\mathbf1_{z>0}-\mathbb P(X+\lambda>0))$, integrable with zero integral by the mean of $X$. This gives exactly the right side of (FS2). The left side uses nonnegative step differences, so the telescoping and integration are justified by monotone convergence. $\square$
