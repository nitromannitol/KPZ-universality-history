# Relative occupation and spatial upper moments

Use [143](../143-ordinary-contacts/proof.md) with the original real weight law of finite absolute moment $r>5$, top mass below $p_c$, and stationary label $d$. Work on a fixed compact of labels. Put $Z_k=H_k-H_0-kd$ for the antidiagonal at zero, and let $\mathcal D_{0k}$ act on the spatially displaced profile $Q$ as in [117](../117-limits/proof.md). Fix $0\le\eta\le1$ and use the normalized cost
$$
        w_k(z)=
          \begin{cases}
            1&\eta=0,\\
            1+|z/\sqrt k|^\eta&0<\eta\le1 .
          \end{cases}
$$
Define
$$
 \begin{split}
   q_{k,\eta}&=\mathcal D_{0k}(w_k(Q_k-Q_0-kd)),\\
   L_{k,\eta}(R)&=\int_{\mathbb R} w_k(-\lambda-kd)
                \sum_{t\le0}\mathbb P(D_t^0\le R)\,d\lambda,\\
   a_{k,\eta}&=\left(1+\|Z_k\|_2/\sqrt k\right)^\eta .
 \end{split}                                                \tag{RO1}
$$
Thus at zero exponent these are $q_k,L_k(R),1$. The following are implications, with the occupation hypothesis open.

**Theorem 1.** Suppose for some $\gamma<r-1$ and some $R_0\ge1$ we have, uniformly in $k\ge1$ and the indicated labels,
$$
                  L_{k,\eta}(R)
       \le C R^\gamma(a_{k,\eta}+q_{k,\eta})\quad(R\ge R_0).
                                                           \tag{RO2}
$$
Then $\sup_k q_{k,\eta}$ is bounded uniformly on the compact and
$$
                          \|Z_k\|_{2+\eta}\le C'\sqrt k .      \tag{RO3}
$$
In particular for $\eta>0$ the hypothesis locally would imply (UM1) of [139](../139-one-moment/proof.md). At $\eta=0$ this is a weaker hypothesis than (OC4) of 143. It allows cost growing in proportion to the unknown mass at that very separation. A constant added inside the right side is already covered by $a_{k,\eta}\ge1$.

## 1. Disappearance of the deep loop

Take $i=0,l=k$ and use the three motions in (FD3) of [132](../132-finite-depth/proof.md), with fixed shift $s\ge1$. Thus through a fresh layer $y_j=\max(h_{j-1},h_j)+W_j$ the moves are $P_j=y_{j+1}+s-h_j$ in increasing order, $N_j=y_j+s-h_j$ in decreasing order, then the spatial translation $D$ at $y+s$ in increasing order. For a bounded $C^1$ nondecreasing function $\phi$ with bounded derivative put
$$
          \Omega=\phi(Q_l-Q_i-kd)\,dQ_l .
$$
Let $B_T$ be the integral on $P$ minus the integrals on $N$ and $D$, on the images of the paths through $T$ further common layers from stationary input. This is a closed loop. For fixed $k,\phi,s$ we have
$$
                         \mathbb E B_T\longrightarrow0 .     \tag{RO4}
$$
Here no spread power for the shape is assumed.

We verify this by a qualitative version of [135 §2](../135-old-input/proof.md). Denote the outputs at $l$ using the initial profile and the complete $P,N$ endpoints by $Q_l^\circ,Q_l^P,Q_l^N$ respectively, and write $D^P,D^N$ for the latter two minus $Q_l^\circ$. Choose a winning input $z$ for $Q_l^\circ$ without the layer $W$ and put $L=\max(0,-W_z,-W_{z+1})$. On each of the three motions the value at input $z$ stays above $h_z-L$ or equals that lower bound, since $s\ge0$. The output never exceeds $\max(Q_l^\circ,Q_l^P,Q_l^N)$ by coordinatewise comparison of the individual input candidates. On each motion its total variation is at most twice the width of this interval from $Q_l^\circ-L$, since the maximum of the completed coordinates' candidates increases and that of the remaining ones decreases at the completed moves. Individual moves are monotone at the output. Subtract the constant test evaluated at the image of the affine input $dj$, which costs zero on a closed loop. With $E$ the largest absolute change of the test from this affine value over the three motions,
$$
             |B_T|\le 6 E\big((D^P)^++(D^N)^++L\big).          \tag{RO5}
$$

For the $P$ factor use $T$ successive independent layers, each updating and translating one index as in (OI8) of 135. Denote the input to step $u$ by $h^u$, $0\le u<T$, with $h^{u+1}_j=\max(h^u_j,h^u_{j+1})+W^{u+1}_{j+1}$. Use the same further independent block of $T$ layers at all $u$ to form $D_u^P,E_u,L_u$ by the preceding rule, adding $s$ only at the motion endpoint, never in the chain itself. For the $N$ factor use instead $h^{u+1}_j=\max(h^u_{j-1},h^u_j)+W^{u+1}_j$. Each individual step has the required law of differences and independent layers. Write $\Phi$ for the last block. Within each such chain the corresponding displacements satisfy
$$
 \sum_{u<T}D_u^*=\Phi_l(h^T)-\Phi_l(h^0)+Ts,\qquad
                  D_u^*\ge-L_u \qquad (*=P\text{ or }N).
$$
The second norm of the average of their positive parts is bounded independently of $T$. In fact $L_u$ has bounded second norm by the fresh choice. For the difference of the two outputs use nonexpansion on the cone and a bound $O(T)$ in second norm on the maximum of $|h^T_j-h^0_j|$ for $|j|\le 3T+k+2$. This follows by considering one origin along the $T$ successive steps and adding the sum of the absolute spatial increments on each of the two endpoint layers. All individual norms are bounded by 115 and 117.

In each chain $\max_{u<T}E_u\to0$ in probability. Here are the details without a rate assumption. In a box of size $O(T)$ the stationary centered cocycle relative to a fixed pin has maximum $o_{\mathbb P}(T)$. At finitely many rescaled grid points this follows from the mean ergodic theorem along the corresponding fixed integer displacements, choosing rational grid spacings, and bounded one-step rounding costs. For the mesh error within each box of side $\delta T$ use a fixed $p>2$ below $r-1$ and dyadic subdivision. The $p$-norm of the within-box maximum relative to its corner is $O_p(\delta T+1)$ by the linear triangle bound on each increment and the convergent sum of the factors $2^{-j(1-2/p)}$. Over $O(\delta^{-2})$ boxes, after division by $T$ this costs $O_p(\delta^{1-2/p})$ in the limit. The unrolled chains are sampled from just such a stationary field at indices $j+u$ or $j$, respectively. Thus after subtracting their own intercepts the inputs along **all** the motions differ from the affine input on the needed cones by $o_{\mathbb P}(T)$ in maximum norm, including the fixed shift and the neighboring endpoints.

Now compare to affine slopes $d,d\pm h',d\pm2h'$ with $h'>0$ fixed small. At the two output sites the ordinary affine growth estimates in [134](../134-ordinary/proof.md) give plane errors $o_{\mathbb P}(T)$ at all those slopes. For clarity, the cone maxima can be compared to their shapes by (SQ1), and the compact interior contacts allow rounding the shape optimizer. The stationary motions have the same error at $d$ after their constant shifts by nonexpansion. The two second differences of the intercept on these labels are strictly positive. Otherwise the convex intercept would be affine across a nontrivial interval of labels, yielding a common interior contact at distinct slopes, contrary to differentiability of $f$ in 117. The comparison of winning input positions in 135 §2 therefore separates the origins at the two outer slopes from all the middle origins, with the same probability tending to one, also for the two distinct fixed output sites. By exchange all the tested differences, including the affine one at $d$, are bracketed by the two outer affine differences. Their gap is always nonnegative by order and its expectation is $4k h'$ by translation. Let $T\to\infty$ then $h'\downarrow0$. This proves the assertion since $\phi$ is Lipschitz.

As $E_u$ is bounded, this convergence holds in second norm. Average each product $E(D^*)^+$ in its own chain and use Cauchy–Schwarz with the positive-part average. For $EL$ a single step suffices. This proves (RO4).

## 2. The signed bound and its price test

Write $\psi=\phi'$ and for now take $\psi$ nonnegative continuous, compactly supported and at most $w_k$. Let $\mathcal B_{m,s}^+(\psi)$ denote the expected integral over the **positive part of the density** (LM3) of [131](../131-large-marks/proof.md) with the event of successful marks for $i,l$ and test $\psi(Q_l-Q_i-kd)$ at age $m$. Use the stationary input immediately preceding the two arrays (LM2). Also use the reflected version, denoted $\widehat{\mathcal B}_{m,s}^+(\psi)$, with the indices reversed after reflection and the argument of $\psi$ changed back to its original sign convention. We claim
$$
 \mathcal D_{il}(\psi(Q_l-Q_i-kd))
   \le C_s a_{k,\eta}
        +\sum_{m\ge0}\big(\mathcal B_{m,s}^+(\psi)
                          +\widehat{\mathcal B}_{m,s}^+(\psi)\big).
                                                               \tag{RO6}
$$
Use the telescoping in (FD5) of 132, first for $T$ comparisons. With the general pair test the coefficient is exactly the success indicator times $\psi$ by the two partial derivatives of $\phi(Q_l-Q_i-kd)$. In the subtracted $N$ part the reflection and the minus sign together transform the test into an increasing one in the reflected difference. At this step no signed integrals are summed to infinite depth. Each finite comparison is valid under finite second moments by 131 and 117. The spatial sum has the minus sign in $B_0-B_T$, and is therefore bounded by the positive time contributions plus $\mathbb E B_T-\mathbb E B_0$. It uses the updated profile translated by the common $s$, with stationary differences independent of subsequent layers. By (RO4) it remains to bound $\mathbb E B_0$.

In the $P$ and $D$ motions at site $l$ the lower coordinate $i$ is already at $h_i+P_i$, while in the $N$ motion it is still at $h_i$. Cancelling the overlapping signed segment at $l$ gives exactly
$$
     B_0=\int_0^{N_l}
                 [\phi(Z_k+u-P_i)-\phi(Z_k+u)]\,du ,
$$
using $Z_k=h_l-h_i-kd$ here. This has absolute value at most
$$
       C|P_iN_l|\big(1+k^{-\eta/2}
                     (|Z_k|+|P_i|+|N_l|)^\eta\big)
$$
with the factor in parentheses bounded by two at $\eta=0$. The velocity fourth moments are bounded for the fixed $s$ by [115](../115-tail/proof.md). Thus the expectation costs at most $C_s a_{k,\eta}$ by Cauchy–Schwarz. This proves (RO6) by monotone convergence on the nonnegative terms.

For later use $q_{k,\eta}$ is finite for each $k$ before proving any uniform estimate. Indeed use (Q5) in [118](../118-convex/proof.md) with second derivatives increasing to $w_k(\cdot-kd)$, initially compactly supported. Normalize the function and its first derivative at $kd$ to zero. The growth is bounded by a fixed polynomial of order at most three at fixed $k$, so the ordinary side converges by the third moments in 115. Use monotone convergence on the displaced side.

## 3. Transferring the two positive densities

In the unreflected time comparison fix the input $h$ and the ordinary continuation. Let $A=\max(h_x,h_{x+1})$, and at a successful pair in (LM2) put $\lambda=Q_i-Q_l$. Then $x$ is precisely the continuation preference boundary for price $\lambda$, outside null sets. With $z$ the common priced winning height,
$$
             z=A+a+s+U_x+g(x)=A+v+g(x+1).
$$
As in 142 the Jacobian of $(a,v)\mapsto(\lambda,z)$ has absolute value one. Here $g$ includes the price. At a fixed $\lambda$ the continuation, $x$ and the unweighted data $C,A,u,D^0$ of (OC1) are determined before the fresh arrays $W,U$. They have the ordinary-array distribution at age $m$ for the comparisons of differences. The same-slope stationary field may be used for the sum of expectations as in 143.

Take $R=2^j s$, $j\ge0$, with $R\le\max(s,|a|,|v|)<2R$. The density's positive part is at most $C R^{-r}$ by 131 §2. For fixed price the length in $z$ on the indicated range is at most $4R$ by the right equation. Also
$$
                     z\le A+u+4R+|U_x| .
$$
Every exterior candidate in $C$ at $b<x$ gives a priced competitor of value at least
$$
       \max(h_b,h_{b+1})+g(b)+W_{b+1}+U_b+s
$$
since $\max(y_b,y_{b+1})\ge y_{b+1}$. At $b>x+1$ the candidate has its own corresponding fresh weight $W_b$. If $C$ is attained at either boundary site then $C=A+\max(g(x),g(x+1))$ and the two equations for $z$ give $z\ge C-2R-|U_x|$. Choose a maximizing candidate for $C$ before the fresh arrays, and let $J$ be the sum of absolute values of $U_x$ and the at most two fresh weights needed in its exterior comparison. Thus uniformly on success,
$$
                    D^0\le 6R+2J,\qquad
        \mathbb P(J>b\mid h,g)\le C b^{-r}\quad(b\ge1).        \tag{RO7}
$$
There is no union over the possible maximizing sites in the probability bound. These implications only use necessary comparisons on the original time experiment and do not require the unused weight in (LM3) to be conditioned.

Integrate first in $z$ at fixed price using these bounds and $\psi(-\lambda-kd)\le w_k(-\lambda-kd)$. The unique possible boundary at this price removes the sum over locations. Split $J$ at $R$ and then on dyadic shells $2^b R<J\le2^{b+1}R$. Summing over ages for this mark range gives at most
$$
 C R^{1-r}\left[
          L_{k,\eta}(10R)+
       \sum_{b\ge0}(2^b R)^{-r} L_{k,\eta}(10\cdot 2^b R)\right].
                                                             \tag{RO8}
$$
The argument includes $J=R$ in the first term. Reflection of the ordered stations and time-dependent lattice reflection as in 132 interchange the sides of (OC1) with their neighboring alternatives and preserve the weight law. At the same cut the two terminal roles reverse, so the price becomes $-\lambda$ up to a common additive shift of all scores. The reflected stationary input has label $-d$ by the axis interchange. Mapping the ordinary array back to the given orientation gives precisely the occupation in (RO1) at $d$, since $w_k$ is even. This proves the same bound for the reflected part. In particular a bound at a different label of the unknown mass is unnecessary.

By (RO2) and $\gamma<r-1$, (RO8) summed over the mark ranges is at most
$$
                 C s^{1-r+\gamma}(a_{k,\eta}+q_{k,\eta})
$$
for $s\ge R_0$, with $C$ independent of $s$. Now apply (RO6) with the compactly supported $\psi$ increasing to $w_k$. First keep $s$ fixed for each such test when sending $T\to\infty$. The bounds are independent of the cutoff in $\psi$. Choose $s$ large enough to absorb the multiple of the finite quantity $q_{k,\eta}$. This gives
$$
                            q_{k,\eta}\le C' a_{k,\eta}.       \tag{RO9}
$$

## 4. The upper moment

Since $q_k\le q_{k,\eta}$, sum (U2) to get for $B_n=\max_{1\le k\le n}\|Z_k\|_2/\sqrt k$,
$$
                        B_n^2\le C(1+B_n)^\eta .
$$
Thus the $B_n$ and hence the masses in (RO9) are uniformly bounded. This proves the result at $\eta=0$.

If $0<\eta\le1$, put $P(x)=|x|^{2+\eta}$. Use (Q5) of 118 with $P(\cdot-kd)$, first clipping its second derivative as in §2 and then passing to the limit. It gives
$$
 \mathbb E P(Z_k)=\mathbb E P(Z_{k-1}-d)
        +d\,\mathbb E P'(Z_k)+(2+\eta)(1+\eta)
                    \mathcal D_{0k}(|Q_k-Q_0-kd|^\eta).
$$
The last term is at most $C k^{\eta/2}$ by (RO9). Expanding the first term through $-dP'(Z_{k-1})$ costs the same order in expectation by the second norm bound and compactness of $d$. The difference $P'(Z_k)-P'(Z_{k-1})$ has first norm at most $C k^{\eta/2}$ by the mean value estimate, Cauchy–Schwarz with the one-step increment, and $2\eta\le2$. Thus $\mathbb E P(Z_k)-\mathbb E P(Z_{k-1})\le C k^{\eta/2}$. Summing proves (RO3).

The assumption (RO2) remains open. The long-age occupation cannot be discarded by a one-age estimate, even though the large mark contribution has a small coefficient in (RO8).
