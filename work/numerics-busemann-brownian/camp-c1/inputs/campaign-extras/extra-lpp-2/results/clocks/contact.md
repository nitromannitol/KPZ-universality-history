# A stationary order at a service event

This is a finite-state result. An application to a nongeometric waiting time uses an alternating array of queues and service phases. The argument also works with more general finite precedence constraints.

## Statement

Use a finite set $I$ of at least two coordinates. Impose translation-invariant constraints on integer heights,
$$
 h_i\le h_j+c_{ij}\qquad ((i,j)\in E).
 \tag{C1}
$$
The directed graph $E$ has no loops or repeated edges and is strongly connected. The $c_{ij}$ are integers. Assume a feasible state exists and every directed cycle has strictly positive total cost. Thus the state space modulo common integer translations is finite. A ring example is described below.

At rate $a_i>0$ a Poisson opportunity at $i$ applies $T_i$ to $h$. It replaces $h_i$ by
$$
 \min\big(h_i+1,\ \min_{j:(i,j)\in E}(h_j+c_{ij})\big)
$$
and leaves the other coordinates fixed. All clocks are independent. Equivalently the height increases by one if feasible, otherwise it stays put. Use any stationary law $\pi$ modulo common translations and a lift $H$ of a sample. All expectations below are independent of the choice of lift. The mean rates of actual increases are equal across sites, by stationarity of height differences. Write their common value as $r$. It is positive since a feasible state cannot have a cycle of tight constraints, so at least one increase is possible.

A *cut* at a feasible vector $s$ is the observable
$$
 F_s(h)=\min_i (h_i-s_i),\qquad
 C_s(h)=\{i:h_i-s_i=F_s(h)\}.
$$
Let $\mathbf1$ denote the vector of ones and put $X_s(h)=h-F_s(h)\mathbf1$. At a clock opportunity $F_s$ increases if and only if the index is the unique minimizer. Indeed in that case the corresponding coordinate can increase, by feasibility of $s$ and the strict gaps at other sites. Thus the instantaneous rate is
$$
 c_s(h)=\sum_i a_i \mathbf1_{\{C_s(h)=\{i\}\}},\qquad \mathbb E c_s(H)=r .
$$
The mean follows by applying stationarity to $F_s(h)-h_l$ for one fixed $l$. This use of $c_s$ as a rate is distinct from the edge costs $c_{ij}$.

**Theorem 1.** For every coordinatewise nondecreasing function $f$ on the finite range of $X_s$,
$$
 \frac1r\mathbb E \sum_i a_i\mathbf1_{\{C_s(H)=\{i\}\}}
           f(X_s(H+e_i))
 \ \le\ \mathbb E f(X_s(H))\
 \le\ \frac1r\mathbb E[c_s(H) f(X_s(H))].
 \tag{C2}
$$
Here $e_i$ is the vector of one unit at site $i$. Thus relative heights immediately after a typical increase of the cut are stochastically below the ordinary relative heights, which in turn are below those immediately before such an increase. The comparisons are for the whole vector.

Every coordinate $h_l$ is a cut up to a constant. With $d(l,i)$ the shortest directed cost from $l$ to $i$, use $s_i=-d(l,i)$, $s_l=0$. Feasibility follows from the triangle inequality $d(l,j)\le d(l,i)+c_{ij}$, and (C1) gives $F_s(h)=h_l$.

For application, on a ring of $N\ge2$ queues let $D_j$ count departures from queue $j$, $P_j$ completions of the first of two service phases there. Use $D_0=D_N+M$ with $M\ge1$ the fixed number of customers, and
$$
 D_j\le P_j\le D_j+1,\qquad P_j\le D_{j-1}
 \quad (1\le j\le N).
 \tag{C3}
$$
The cost-one edges go from $P_j$ to $D_j$, one edge has cost $M$ from $P_1$ to $D_N$, and the other edges have zero cost. The graph satisfies the assumptions. The total at $j$ is $D_{j-1}-D_j$ and $P_j-D_j$ indicates a customer in phase two. Rates $a_{P_j}=a_{D_j}=1$ give service time equal in law to a sum of two independent mean-one exponentials. Indeed the first stage can advance at a nonempty queue with no customer in phase two, and phase two completes when occupied. Independence and exponential holding times follow by the independent fresh clocks, or by starting a fresh exponential timer each time an operation becomes enabled. An operation stays enabled until performed.

## Proof

**1. The reverse maps and a mean potential.** The order is coordinatewise and all vector maxima are coordinatewise. The dual map $T_i^*$ lowers $s_i$ to
$$
 \max\big(s_i-1,\ \max_{j:(j,i)\in E}(s_j-c_{ji})\big),
$$
leaving other sites fixed. It decrements by one if feasible. Directly,
$$
 T_i h\ge s\ \Longleftrightarrow\ h\ge T_i^*s
 \qquad\text{for feasible }h,s .
$$
For this equivalence the conditions on $h_j$ for $(i,j)\in E$ are automatic from $h_j\ge s_j$ and feasibility of $s$. If some incoming constraint to $i$ is tight at $s$, feasibility of $h$ already forces $h_i\ge s_i$ when the other coordinates are high enough. The dual map commutes with vector maxima and constant translations. For any composition $T$ and the dual composition $T^*$ in the reverse order we have
$$
 F_s(Th)=F_{T^*s}(h).
 \tag{C4}
$$
This follows by testing $Th\ge s+k\mathbf1$ at all integers $k$.

Set $m(s)=-\mathbb E F_s(H)$, using a single fixed lifting rule for the definition. In differences the choice of lift cancels. Write $J(s)$ for the coordinates that can be decreased, and
$$
 p_i(s)=\mathbb P(C_s(H)=\{i\})=m(s)-m(s-e_i),\qquad
 v_i(s)=a_i p_i(s)/r .
 \tag{C5}
$$
The definition of $m$ by the same minimum also makes sense on infeasible vectors. The equality in (C5) follows by integrality. If $i\notin J(s)$, some incoming constraint is tight, say $s_j=s_i+c_{ji}$. Then $h_j-s_j\le h_i-s_i$ on the whole state space, so $p_i(s)=0$. The $v_i$ sum to one.

Use the continuous-time chain of dual maps at the same rates $a_i$, with generator $L^*$. Here the star indicates the order dual, without any assertion of probabilistic time reversal. We have $L^*m=-r$ by (C5). Put $s^i=T_i^*s$. If $i\in J(s)$, then for every distinct $k\in J(s)$ one may decrement both $k,i$ in either order. Thus
$$
 L^*p_i(s)=-r+\sum_{k\in J(s)}a_k p_k(s^i)
          =-\sum_{j\notin J(s)}a_j p_j(s^i).
 \tag{C6}
$$
For $k=i$ the term in the first sum uses $p_i(s^i)$ directly, possibly zero. For $j\notin J(s)$, $L^*p_j(s)=\sum_{i\in J(s)}a_i p_j(s^i)$. If this last summand is positive, $j$ was blocked from decrement by a tight constraint $s_i=s_j+c_{ij}$ and by no other. Only decrementing that $i$ can have removed the obstruction.

**2. A supermartingale.** Use common dual opportunities for two feasible states $x,y=x-\delta$ with $\delta_i\in\{0,1\}$. Monotonicity and preservation of constant translations keep the difference in this range. In the drift of $v(x)\cdot\delta$, the change of $\delta_i$ during an update at $i$ contributes zero when weighted by $v_i(x^i)$. In fact if $i$ is blocked this weight is zero. If $i$ can decrement and $v_i(x^i)>0$, then $i$ can decrement twice at $x$. In that case $i$ can decrement at $y$ too, so $\delta_i$ is unchanged. Inserting (C6), the negative of the drift multiplied by $r$ is exactly
$$
 D(x,y)=
 \sum_{i\in J(x),\, j\notin J(x)}
 a_i a_j\, p_j(x^i)\,(\delta_i-\delta_j)\ \ge 0.
 \tag{C7}
$$
Indeed each positive coefficient requires $x_i=x_j+c_{ij}$, so feasibility of $y$ implies $\delta_i\ge\delta_j$.

The two states eventually agree up to a common translation almost surely. To see this, freeze one site $l$ and update only other sites. The minimal feasible profile with specified value at $l$ has coordinates $x_l-d(l,i)$. Each state descends to this minimum by repeatedly sweeping all sites except $l$. A terminal state must have a tight incoming edge at every site other than $l$. Following those edges back reaches $l$ because no zero-cost cycle exists. The equality along this path forces the minimum at each site. Finiteness modulo translations gives a common finite bound on the number of sweeps needed. The specified word of clock indices occurs with fixed positive probability in successive disjoint blocks of the combined clock sequence. Once the states differ by a constant this persists.

For any such pair,
$$
 m(x)-m(y)=\mathbb P(C_x(H)\subseteq\{i:\delta_i=1\}).
$$
This difference is harmonic under common dual updates, since each marginal has drift $-r$. At coalescence it equals $v(x)\cdot\delta$. Consequently for the joint chain $(x_u,y_u)$ starting at $(x,y)$,
$$
 r\big(v(x)\cdot\delta-(m(x)-m(y))\big)
 =\int_0^\infty \mathbb E D(x_u,y_u)\,du.
 \tag{C8}
$$
This follows by integration of the bounded supermartingale's drift and dominated convergence at coalescence.

**3. Upper orthants.** For feasible $s,z$ define
$$
 \Lambda_s(z)=\mathbb E[(c_s(H)-r)\mathbf1_{\{X_s(H)\ge z\}}].
$$
Take $x=s\vee(z-\mathbf1)$ and $y=(s-\mathbf1)\vee(z-\mathbf1)$. Both are feasible. Then $\delta_i=\mathbf1_{\{s_i\ge z_i\}}$ and
$$
 m(x)-m(y)=\mathbb P(F_z(H)\ge F_s(H)),\qquad
 r v(x)\cdot\delta=\mathbb E[c_s(H)\mathbf1_{\{F_z(H)\ge F_s(H)\}}].
$$
The first equation uses $F_x=\min(F_s,F_z+1)$ and $F_y=\min(F_s+1,F_z+1)$. For the second, a unique minimizer at $s$ that satisfies $F_z\ge F_s$ remains unique at $x$, with marked index. Conversely a unique marked minimizer at $x$ forces $F_s=F_x$ and $F_z\ge F_s$ by integrality. The event used in these equations is exactly $X_s(H)\ge z$. Thus (C8) gives
$$
 \Lambda_s(z)=\int_0^\infty\mathbb E D\big(s_u\vee(z_u-\mathbf1),\
                        (s_u-\mathbf1)\vee(z_u-\mathbf1)\big)\,du ,
 \tag{C9}
$$
where $s_u=T^*s,\ z_u=T^*z$ use common dual updates through time $u$.

A post-event version follows by stationary level crossing. Put $d=F_z-F_s$, and let $\Delta_i F_s,\Delta_i F_z$ be the zero-one increases at opportunity $i$. Applying stationarity to $d^+$ gives
$$
 \mathbb E\sum_i a_i\,\Delta_i F_s\,\mathbf1_{\{d(T_iH)\ge0\}}
   =\mathbb E[c_z(H)\mathbf1_{\{d(H)\ge0\}}].
 \tag{C10}
$$
Indeed the increment of $d^+$ equals $\Delta_iF_z\,\mathbf1_{\{d\ge0\}}-\Delta_iF_s\,\mathbf1_{\{d(T_iH)\ge0\}}$, including simultaneous increases. Consequently the signed mass of the upper orthant $z$ for $r$ times the middle law in (C2) minus $r$ times the left law is
$$
 \mathbb E[(r-c_z(H))\mathbf1_{\{F_z\ge F_s\}}]
   =\Lambda_z(s+\mathbf1).
 \tag{C11}
$$

**4. Transport of the signed measures.** Upper orthant inequalities alone would not establish (C2). We show that both differences of measures are positive combinations of ordered changes of state.

First fix feasible $a,b$. In the integrand of (C9), temporarily write $a=s_u$, $b=z_u$, $x=a\vee(b-\mathbf1)$ and $y=(a-\mathbf1)\vee(b-\mathbf1)$. A nonzero summand of (C7) requires
$$
 x_i=a_i\ge b_i,\qquad x_j=b_j-1\ge a_j,\qquad x_i=x_j+c_{ij}.
$$
By (C1) for $a$ these imply $x_j=a_j$. Use an independent $H$ of law $\pi$ to evaluate $p_j(x^i)$. Uniqueness at $j$ for $x-e_i$ means exactly
$$
 H_j-x_j=k,\quad H_i-x_i=k,\quad H_l-x_l>k\ (l\ne i,j)
 \tag{C12}
$$
for an integer $k$. Indeed $H_i-x_i\ge k$ is required and $H_i\le H_j+c_{ij}$ forces equality. Conversely (C12) with the tight edge shows $p_j(x^i)$ counts this configuration, with $i$ eligible to decrement since an incoming tight edge to $i$ other than from $j$ would force a third minimizer, and a tight reverse edge would give a zero-cost cycle. Thus for $B_b(h)=\mathbf1_{\{h\ge b\}}$ and $X=X_a(H)$, (C7) becomes
$$
 D(x,y)=
 \mathbb E_H\sum_{(i,j)\in E} a_i^{\rm rate} a_j^{\rm rate}
 \mathbf1_{\{C_a(H)=\{i,j\},\ a_i=a_j+c_{ij}\}}
 \big(B_b(X+e_j)-B_b(X)\big).
 \tag{C13}
$$
Here and in (C14) write $a_l^{\rm rate}$ for the clock rate at $l$ because the letter $a$ is temporarily used for a profile. For the converse implication in (C13), a positive bracket says $b_j=X_j+1$, $b_l\le X_l$ elsewhere. With the pair of minimizers and tight edge, this gives the required values of $x_i,x_j$, marks, and (C12). In (C13) the move $H\to H+e_j$ is feasible. Only a minimizer could supply a tight upper constraint on $H_j$, and a reverse edge to $i$ cannot be tight. The normalization by $F_a$ stays fixed since $i$ remains a minimizer.

For the integrand of (C11), keep $a=s_u,b=z_u$, but now $x=b\vee a$, $y=(b-\mathbf1)\vee a$. Nonzero terms require $x_i=b_i>a_i$, $x_j=a_j\ge b_j$ and $x_i=x_j+c_{ij}$. Feasibility of $b$ forces $b_j=a_j$. By (C12), $C_a(H)=\{j\}$ and $H_i=H_j+c_{ij}$. Put $Y=X_a(H)+e_j-\mathbf1$. The corresponding formula is
$$
 D(x,y)=
 \mathbb E_H\sum_{(i,j)\in E} a_i^{\rm rate} a_j^{\rm rate}
 \mathbf1_{\{C_a(H)=\{j\},\ H_i=H_j+c_{ij}\}}
 \big(B_b(Y+e_i)-B_b(Y)\big).
 \tag{C14}
$$
In fact the bracket is positive exactly when $b_i=X_i$, $b_j\le X_j$, $b_l<X_l$ for $l\ne i,j$. Feasibility of $b$ then gives equality at $j$, so (C12) follows, and the reverse implication follows from (C12). In this case $H+e_j$ is feasible, and the further increase at $i$ is feasible whenever the bracket can be positive. To see the last point, a tight upper constraint on $H_i$ from $l\ne j$ would imply $b_l\ge X_l$ by feasibility of $b$, impossible. In writing (C14) one may and will restrict to edges for which $H+e_j+e_i$ is feasible. This restriction is independent of $b$ and preserves the identity on all feasible $b$. Both $Y$ and $Y+e_i$ are normalized at cut $a$, since the new minimum is at $j$ in the second state and the first increase raised the cut by one.

In (C13) and (C14) return to $a=T^*s,b=T^*z$. The duality (C4) gives $B_b(h)=B_z(Th)$ for every feasible $h$. Both members of each ordered pair are sent by $T$ to ordered feasible states normalized at cut $s$. Importantly the coefficients and these pairs do not depend on the test threshold $z$.

On the finite set of feasible profiles normalized at $s$, the upper orthant functions $B_z$ with $z$ in that set form a basis, since their evaluation matrix in any linear extension of the order is unit triangular. Thus the signed measures given by (C9) and (C11) act on an arbitrary test $f$ by the same integrated formulas, with $B_b$ replaced by $f\circ T$ in (C13) and (C14). The integrals of each basis test are finite by (C8), and only a finite linear combination is required. For increasing $f$ every difference in the resulting formulas is nonnegative. This proves (C2). $\square$

## Author check

I checked the direction of the dual inequality directly at a clock ring, including a blocked lowering and a blocked increase. An incoming tight edge for the dual is an outgoing upper constraint in the original heights of the blocking site. The loss in (C7) transfers weight from the blocking index $i$ to the newly unblocked $j$. The mark inequality therefore has the indicated sign. Feasibility is closed under coordinatewise maxima and integer translation, which is needed for (C9). The post-event comparison uses the $+1$ in (C11). The proof of (C10) uses the positive part, so simultaneous increases create no boundary term. In (C13) only a tie of exactly two minimizers contributes, and in (C14) only a unique minimizer with a tight neighbor contributes. The possible infeasibility of a second increase on that side is handled by restricting the sum, justified by feasibility of the test threshold. This restriction avoids applying (C4) to an infeasible pair. The basis step rather than a monotone-class claim is essential for arbitrary increasing tests. Neither time reversal of the invariant law nor any correlation inequality for a product measure was assumed.
