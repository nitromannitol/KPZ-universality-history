# A binary process at a single row and an exact variance threshold

Use the Bernoulli model of [law.md](law.md), $p=1/4$, $b=1-p$, and write $\mu=\mu_1$. The stationary crossing probability $Q$, threshold $s$ and array $U,V$ are those of [Theorem 1](process.md). Here we follow **one fixed physical row**, not a fixed parallel time in (CR4). Define
$$
 Z(j)=Z_j(j),\qquad V_j^\circ=V_j(j)=Z(j)-Z(j-1),\qquad
 A_j=\mathbf1_{\{U_j(j)>0\}},\qquad \alpha=p/\mu.
$$
Then $0<\alpha<1$. Let $R_m=\sum_{j=1}^m(A_j-\alpha)$ for $m\ge0$, $w(m)=\mathbb E_Q R_m^2$, and let
$$
 v(n)=\operatorname{Var}_{\mathbb P} B^\xi(0,ne_1),\qquad
 \kappa=\alpha b.
$$

**Theorem 7.** The binary process $A$ is stationary and ergodic under $Q$, with mean $\alpha$. As $n\to\infty$,
$$
 w(\lfloor\mu n\rfloor)
  = p b n+\alpha^2 v(n)+o(n+v(n)).
 \tag{MK1}
$$
In particular $\liminf_m w(m)/m\ge \kappa$. For each $0\le \sigma<\infty$ the two statements below are equivalent, with convergence in $D[0,1]$:
$$
 \begin{split}
 n^{-1/2}(B^\xi(0,\lfloor nt\rfloor e_1)-\mu\lfloor nt\rfloor)
     &\Longrightarrow\sigma W(t) \quad (\mathbb P),\\
 m^{-1/2}R_{\lfloor mt\rfloor}
     &\Longrightarrow
  \sqrt{\kappa+\alpha^2\sigma^2/\mu}\ W(t) \quad (Q).
 \end{split}
 \tag{MK2}
$$
If the second process converges to any Brownian motion with finite variance parameter $d$, then $d\ge\kappa$ and the first convergence follows with $\sigma^2=\mu(d-\kappa)/\alpha^2$. No moment convergence assumption on partial sums is needed for (MK2).

**Two tilted laws.** Write $\mathbb P_0$ for the construction on the original field, taking the level reference to be zero and keeping $h(0,0)=0$. A superscript $0$ indicates the corresponding $A^0,R^0$. For bounded measurable $F$ on binary sequences,
$$
 \mathbb E_{\mathbb P_0} F(A^0)=\mu\mathbb E_Q[V_1^\circ F(A)],\qquad
 \mathbb E_{\mathbb P_0}[F(A^0)\mid W_{(0,0)}=1]
    =\alpha^{-1}\mathbb E_Q[A_0 F(A)] .
 \tag{MK3}
$$
The two laws on the right therefore admit a coupling in which, for the second sequence $A^*$ and the first $A^0$,
$$
 0\le\sum_{j=1}^m(A^*_j-A^0_j)\le1 \quad(m\ge1),\qquad
 \sup_{i<j}\left|\sum_{k=i+1}^j(A^*_k-A^0_k)\right|\le 2 .
 \tag{MK4}
$$
In particular the coupling estimate compares the activity tilt to the **spacing tilt**. It does not compare either tilt to the untilted $Q$ law.

## Proof

**1. Marking and change of origin.** Put $h_x=h(x,0)$, $I_x=h_x-h_{x-1}$ and $W_x^0=W_{(x,0)}$. Almost surely, a marked level $s+j$ is exactly the last level $h_x$ reached at a site $x$ with $W_x^0=1$. Indeed $A_j=1$ means that at the horizontal crossing of $s+j$ the lower predecessor also has height strictly below $s+j$. This is equivalent to $W_x^0=1$ and $h_x=s+j$ by the recursion. Conversely the latter two conditions imply both predecessors have height strictly below $s+j$. All marked levels are distinct. In particular $\mu\mathbb E_Q A_0=p$ directly from the level count at site zero.

The sequence $A$ is stationary by the joint shifts in [Theorem 1](process.md). If a Borel event of sequences is shift invariant, its indicator is the same for all integer level references of a given field, since changing the reference just shifts the sequence. Its version at reference zero is unchanged by a physical horizontal translate of the field, which changes the reference by an integer. Thus the event has probability zero or one under $\mathbb P_0$ by horizontal ergodicity, and the same holds under $Q$ by absolute continuity of the field marginal. This suffices for ergodicity since a shift invariant event modulo null events has an exactly invariant version by taking a limsup of translates.

In the infinite measure of field times counting measure on the level reference, the condition $h_0=s$ specifies $s=0$. It is equivalent to $Z(0)\le0<Z(1)$. As in the counting argument of [Theorem 1](process.md), sum over the possible values of $Z(0)$ and translate that crossing to the origin. This counts precisely $Z(1)-Z(0)$ possible horizontal locations, and does not change $A$ because the level reference shifts with the pin. This proves the first identity of (MK3). When also $W_0^0=1$, the chosen site with height $s$ must be the first horizontal crossing of $s$ and is marked. Conversely $Z(0)=0$, $A_0=1$ implies $s=h_0$, $W_0^0=1$. This proves the second identity after normalization.

For (MK4), force the single weight $W_0^0$ to be one, leaving all others unchanged. This realizes the indicated conditioning. When a change occurs, pin both fields at the site immediately to the left before comparing their heights. Along row zero and strictly to the left of zero the heights are unchanged, as is the lower row, by the southwest factor property. To justify this for a common pin, connect the pin to the lower row by a vertical step at column $-1$ and use only increments along that row. The new height at zero increases by exactly one. At $x>0$ the increase is either zero or one by the same max recursion. Thus relative to the new height at zero the old positive-site marks at $x>0$ move left in level numbering by zero or one. These marks stay strictly positive since each is created by a fresh success. They stay distinct. The new mark at zero is at level zero, and all marks at $x<0$ shift by exactly one toward smaller levels. Preexisting marks at $x<0$ can include level zero. For clarity, on any integer interval the contribution of the old marks, each shifted by zero or one and all distinct before the shift, changes by at most one in absolute value, by counting the two boundary crossings. There is one additional mark at level zero. This gives (MK4), including the one-sided bound starting at level one.

**2. Deterministic and random lengths.** Under $\mathbb P_0$, counting successes at physical sites $1,\ldots,l$ gives
$$
 R^0_{h_l}=\sum_{x=1}^l W_x^0-\alpha h_l
 =T_l-\alpha F_l-\alpha (J_l-J_0),
 \tag{MK5}
$$
where
$$
 T_l=\sum_{x=1}^l(W_x^0-p),\quad
 F_l=h(l,-1)-h(0,-1)-\mu l,\quad J_l=h_l-h(l,-1).
$$
All levels from $1$ through $h_l$ are reached by $l$, and later successes have strictly larger levels. The process $F$ has the centered horizontal height law and is independent of the entire $T$ process by the southwest factor property. By stationarity, $\mathbb E F_n^2=v(n)$, and by the moments in [law.md](law.md) the variables $J_l$ have bounded moments of every fixed finite order. Consequently
$$
 \left|\|R^0_{h_n}\|_2-\sqrt{p b n+\alpha^2 v(n)}\right|\le C.
 \tag{MK6}
$$

We give details for passage between deterministic and random lengths at the level of second moments. Write $m=\lfloor\mu n\rfloor$, $L=\lceil n^{1/4}\rceil$. For each fixed $\epsilon>0$ and $C_0<\infty$, outside a set of probability $O_{\epsilon,C_0,D}(n^{-D})$ for any prescribed $D$, one has
$$
 |R_i^0-R_j^0|\le \epsilon |i-j|+C_\epsilon L
 \qquad (0\le i,j\le C_0 n).
 \tag{MK7}
$$
To see this, work in $[0,C_1 n]$ in physical coordinates for large $C_1$. On every integer interval of length $l\ge L$ in this range the height increase and success count are within $\delta l$ of $\mu l,pl$, respectively. This is (CL4) of [law.md](law.md) and a binomial tail bound followed by a union bound. Also every $I_x$ in this range is at most $L$ with the same exceptional probability by the moment bounds. For $0\le i\le C_0n$ take $x_i$ its first crossing, using $x_0=0$. All these positions lie in the stated physical range by the lower bound on the increase for $\delta<\mu/2$. We have $0\le h_{x_i}-i\le L$. For $i>j$ the number of marks in $(j,i]$ differs from the success count on $(x_j,x_i]$ by at most two, since only the two crossing sites can affect the comparison. If $x_i-x_j\ge L$, apply the two estimates and use $x_i-x_j\le (i-j+L)/(\mu-\delta)$. If the distance is smaller, the count is at most $L+2$ and $i-j\le (\mu+\delta)L+L$ by extending to length $L$ in a slightly larger range. Choosing $\delta$ small gives (MK7).

Take $C_0>2(1+\mu)$. The event $h_n>C_0 n$ has the same type of probability bound. Since $|R_{h_n}^0|\le h_n$ and $\|h_n\|_4=O(n)$, the contribution of all exceptional events to the second norm is $o(1)$. Now (MK7) gives
$$
 \|R^0_m-R^0_{h_n}\|_2
 \le \epsilon(1+\sqrt{v(n)})+C_\epsilon L+o(1)
 =o(\sqrt{n+v(n)})
$$
in the sense that the bound is first divided by $\sqrt{n+v(n)}$, then $n\to\infty$ and finally $\epsilon\downarrow0$.

Next $R_m$ computed under $Q$ differs from $R_m^0$ on the same field by at most $2I_0$ because $s$ lies between $-I_0+1$ and zero. This has bounded second norm under $Q$. The latter field law is tilted by $I_0/\mu$. Under $\mathbb P_0$ translating the field horizontally by $x$ changes the length-$m$ mark count by at most $2|h_x|$. For $1\le x\le L$, stationarity and Cauchy–Schwarz therefore imply
$$
 \left|\left(\mathbb E\frac{I_x}{\mu}(R^0_m)^2\right)^{1/2}
       -\left(\mathbb E\frac{I_0}{\mu}(R^0_m)^2\right)^{1/2}\right|
 \le C L.
$$
Indeed use the translated count in the first expectation to obtain the second one, with norm of the error bounded using $\|h_x\|_4=O(x)$. The same inequality holds for the square root of the average of these expectations over $x=1,\ldots,L$. The averaged density is $h_L/(\mu L)$, which is within any fixed positive tolerance of one except with arbitrarily small inverse powers of $n$ by (CL4). Since $|R^0_m|\le m$ and the averaged density has bounded second moment, its exceptional contribution to the expectation vanishes. Thus the change of probability costs $o(\sqrt{n+v(n)})$ in the norms. This and (MK6) prove (MK1). Every large integer $m$ is within a fixed distance of $\lfloor\mu n\rfloor$ for some $n$, so bounded mark increments give the asserted liminf as well.

**3. Process limits.** Mark processes computed at deterministic lengths have the same weak limits under $Q$ and under $\mathbb P_0$ with reference zero, in the sense that expectations of each bounded Lipschitz path test differ by $o(1)$ after division of the paths by $\sqrt n$. Indeed the change of reference costs at most $2I_0/\sqrt n$. For the change of probability use the previous spatial averaging argument with a fixed number of translates first. Each fixed translate changes the scaled process by a uniformly vanishing error in probability under the corresponding density. The averages of the densities converge to one in first norm by ergodicity. This proves the assertion, also on any fixed compact time interval.

In (MK5) the supremum over $l\le Cn$ of $|J_l-J_0|/\sqrt n$ tends to zero in probability by a union bound. By the strong law $h_{\lfloor nt\rfloor}/n\to\mu t$ uniformly on compact intervals. Both horizontal and mark processes have stationary increments in their specified laws, so convergence on $[0,1]$ to Brownian motion extends by rescaling to any fixed interval $[0,C]$. The law of $(h_l-\mu l)$ is the law of consecutive centered horizontal sums taken backwards from the endpoint. For a fixed length $n$, path reversal with subtraction from the endpoint preserves the Brownian limit in either direction by stationarity and continuity of reversal on continuous limits. This identifies the horizontal convergence in (MK2) with the corresponding convergence for $F$.

Under horizontal convergence, (MK5) and independence, together with the i.i.d. invariance principle, give a Brownian limit for $R^0_{h_{\lfloor nt\rfloor}}/\sqrt n$ of variance parameter $p b+\alpha^2\sigma^2$. For a deterministic level $j\le Cn$, take its first crossing as in (MK7). Uniformly on this interval $x_j/n-j/(\mu n)\to0$ in probability by the strong law, and the largest overshoot divided by $\sqrt n$ tends to zero by the horizontal increment moments. The bounded mark increments and continuity of the limit thus give the second line of (MK2) by this inverse time change.

Conversely if $R_{\lfloor nt\rfloor}/\sqrt n$ has a Brownian limit of parameter $d$, the direct time change gives that $R^0_{h_{\lfloor nt\rfloor}}/\sqrt n$ has a Brownian limit of parameter $\mu d$. Equation (MK5) implies tightness of the scaled $F$ paths with continuous limits. Along any convergent subsequence their limit and the Brownian limit of the scaled $T$ are independent by the exact independence for each $n$. At any fixed list of times divide the characteristic function of the difference limit by that of the independent centered Gaussian of variance rate $p b$. This forces $\mu d\ge p b$ and the centered Brownian law for the subsequential $F$ limit with variance rate $(\mu d-p b)/\alpha^2$. The argument at all such lists identifies the law on continuous paths and proves the assertion. $\square$

## Whole-proof check

I checked that $A_j$ marks only the last level reached at a successful site, including a success after a jump of several levels. The shift for the first tilt in (MK3) uses $V_1^\circ$, the plateau **after** level zero. Absolute continuity of the field law does not identify the mark origin by itself, which is why the argument also accounts for the random reference and averages translates. The single-site change in (MK4) shifts at most one existing mark through each endpoint and can create just one new mark at zero. The independence in (MK5) is with the lower row and need not hold for the observed row. The second-norm comparison uses (CL4) only at fixed accuracy and a cutoff strictly below $\sqrt n$, so (MK1) is a relative asymptotic without a rate. Deconvolution uses a nonzero Gaussian characteristic function, including the case of equality of the variance parameters. This is a criterion with a strict threshold. Neither a Brownian limit for the marks nor strict excess over $\kappa$ has yet been proved.
