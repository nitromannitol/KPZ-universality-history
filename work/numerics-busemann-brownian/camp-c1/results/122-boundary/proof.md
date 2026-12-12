# The last competitor and the ordinary peak bound at zero

Assume the i.i.d. hypotheses of [117](../117-limits/proof.md). Let $P$ denote the weight law. Use the notation $H,J,Z,V$ there and $Q^B,I,J$ for the lifted experiment of [121, (L4)](../121-lift/proof.md). We write $J_j$ for an ordinary spatial increment and $J$ without subscript for a marked class. Make the additional assumptions
$$
 \begin{split}
     \|S_i(k)\|_l &\le C(\sqrt{lk}+l),\qquad i=1,2,\quad k\ge1,\quad l\ge2 ,
                                                       \tag{P6}\\
              P(E-B)&\le C_1 P(E)
               \qquad\text{for all Borel sets } E\subset\mathbb R .
                                                       \tag{P7}
 \end{split}
$$
Here $S_i(k)=B^d(0,ke_i)-k\mu_i(d)$, the first bound is locally uniform in real $d$, and $B>0$, $C_1\ge1$ in (P7) are fixed. The second says the law of $W+B$ has bounded density relative to the law of $W$. It implies [121, (L1)](../121-lift/proof.md) by using rays. The first condition is imposed only on the original law. In particular [119, (H1)](../119-cutoffs/proof.md) implies it by passage to the limit. We will first prove a finite-depth assertion that only needs (P7).

**Theorem 1.** Under (P6)–(P7) the peak estimates (P1) and (P5) of [97](../97-peaks/proof.md) hold locally uniformly in **all** real labels. In detail, put $A=\sqrt W$ for the scale $W$ in these bounds. Take nonempty finite $S$ of integer stations in an interval of length $RW$, deterministic offsets $a_s$ and set
$$
 Y_s=Z_s/A+a_s,\qquad
 \mathcal M_\epsilon=\{s\in S:Y_s\ge\max_{t\in S}Y_t-\epsilon\}.
$$
For fixed $R,L,\epsilon>0$, uniformly on each compact set of labels,
$$
 \limsup_{W\to\infty}\sup_{d,S,(a_s)}
       \mathbb P\{\operatorname{diam}\mathcal M_\epsilon>8LW\}
                  \le C\epsilon\sqrt{\frac{\log(2+R/L)}L} .
 \tag{P8}
$$
If $S=S_1\cup S_2$ for two nonempty sets at mutual distance at least $LW$, the same bound holds for the event
$|\max_{s\in S_1}Y_s-\max_{s\in S_2}Y_s|\le\epsilon$.
Independent offsets and lists are allowed by conditioning.

## 1. A comparison using one restored site

Take finite depth $T$, any input as in [121, Theorem 2](../121-lift/proof.md), and derivative tests $f_j$ as in (L6) with finitely many nonzero tests. Write
$$
            \mathscr R_{T,w}(f)=\sum_j(M_j^w(f_j)-M_{j,T}^w(f_j))
                   \qquad(w=0,B),
$$
with $M_j^w$ at the ordinary final profile. Suppose that in the area formula the coefficient
$$
           \mathcal H(I,J,Q)=\sum_j\mathcal A_j(f_j;Q)
$$
is nonnegative, zero if either class is empty, and satisfies
$$
              \mathcal H(I,J,Q)\le C_f\mathcal H(I,J,Q')
 \quad\text{if the two classes are unchanged and }
                        0\le Q_i-Q'_i\le B\quad\text{for all }i .
 \tag{P9}
$$
Then under (P7) alone in addition to the basic hypotheses,
$$
              \mathscr R_{T,B}(f)\ge -C_1^2 C_f\,\mathscr R_{T,0}(f),
               \qquad \mathscr R_{T,0}(f)\ge0. \tag{P10}
$$

First bound the negative part of (L6) by (L7), with $C=C_1$, and take marks $a=U+B,v=V$ in the unlifted experiment. Work at fixed age and source in a configuration with nonempty $I,J$. For now keep all the data of the lifted experiment. Write
$$
                       z=\min I-1 .
$$
At output $z$ every winning origin on the marked layer is strictly less than $x$. This follows from the ordered choice of smallest origins and the absence of ties between different classes for almost every pair of real marks. More explicitly, a winner strictly above $x$ at $z$ would cross a path through $x$ at $z+1$, giving a second origin at $z+1$, a contradiction. Ties entirely among the earlier origins are allowed. Choose the smallest winning origin $y$ at $z$.

In passing to the unlifted experiment raise $W_y$ by $B$, keeping all other ordinary weights fixed. Heights of both marks are preserved. Thus at the altered layer the only changes relative to (L4) are decreases by $B$ at the strictly earlier origins other than $y$. No output changes by more than $B$, and all originally forced marked winners persist. At $z$ the origin $y$ is now the **unique** winning origin, since the other strictly earlier origins lose $B$ and there already was a strict gap to all other origins. Hence no output on the left of $I$ has acquired a marked origin. At every output to the right of $J$ no earlier origin could have won before the change, by ordering and the crossing argument at the last member of $J$. Its winners persist. This proves that both classes are exactly unchanged.

The index $y$ is recoverable after the change. Compute the first output of the new left class, go one station left and take its unique winning origin. For each fixed $y$, use (P7) in just that one weight, conditional on all other variables, after translating the marks. The possible indices form a finite set since $x\le\min I\le x+s$ and $y$ must lie in the backward cone of $z$ at age $s$. After the change the restrictions on distinct images are disjoint by recoverability. Summing over $y$ therefore costs a single factor $C_1$. The area estimate costs the other factor $C_1$, using $K(a,v)$ with unit Jacobian, and (P9) costs $C_f$. The unlifted sign follows from (L6) at $B=0$. This proves (P10).

The comparison concerns integrals over a *common* profile for the sum over $j$. Changing the weights separately for individual summands before establishing the sign would not justify (P10).

## 2. The starting term under (P6)

For any one fixed smooth test as before and each fixed $w=0,B$, in stationarity,
$$
                     M_{j,T}^w(f_j)\ \longrightarrow\
                                  (d+w)\mathbb E f_j(H). \tag{P11}
$$
We verify the input to the argument of [94, §2](../94-rectangles/proof.md). The compact slope row estimate (P6) gives the usual maximal estimates by dyadic subdivision. It gives the contacts bound $m(d,r)\ge c r^2$ of [119, (H5)](../119-cutoffs/proof.md) directly for the given law. Indeed in [93, §§2–5](../93-bounded/proof.md) the row inequality is used through the maximal bounds, the strict product comparison, stationarity, recovery and direction of accumulation of recovering paths. For the latter use (U4) of 117 and (T2) of 115, and for the test near a terminal use two fixed thresholds as in [120, §1](../120-cones/proof.md). All increments have the required moments by (P6). The interval of ratios supporting labels on any compact is a compact subset of $(0,\infty)$, so the changes from slopes to horizontal means and from fractions to ratios there are uniformly comparable as in 119 §1.1. Equivalently, when assuming (H1) of 119, the lower bound follows by passage to the limit of the second differences of $b_M$ in that proof.

In particular
$$
             b(e+2h)-2b(e+h)+b(e)\ge c h^3
$$
locally uniformly for small positive $h$, by integrating the difference of contacts and using the subinterval $[e+h/2,e+3h/2]$. On the five input profiles at $d,d\pm h,d\pm2h$ with $h=T^{-1/12}$ use (P6) to impose errors at most $C T^{2/3}$ simultaneously at the input and output on the relevant cones, with failure probability smaller than each inverse power of $T$. The largest input unit increment $U_T$ there has each fixed norm bounded by $C_l\log(2+T)$ by (P6). Along the entire translation with lift $w$, the intermediate errors increase by at most $U_T+B$. The two comparisons of [121, §2](../121-lift/proof.md) now give a separation at least $cTh^2-C T^{2/3}/h$ on the event with the stated bounds. Hence for adjacent outputs the intermediate gradients are bracketed by the outer gradients, with expected gap $4h$. Their errors in second norm are a negative power of $T$ by interpolation with fourth moments, using $U_T+B$ to bound changes on failure.

The variation at each output is at most $4(U_T+B)$ since its values at completed moves are maxima of an increasing and a decreasing sequence and each move is monotone. In the integral we may thus replace $f_j$ by its value at the initial output at cost $o(1)$ using its bounded derivatives on a finite set of gradients. For the resulting expectation against the endpoint change $D_j^w$, note $D_j^w=D_j^0+w$. Thus $M_{j,T}^w(f_j)-M_{j,T}^0(f_j)\to w\mathbb E f_j(H)$ and (U2) of 117 gives (P11) from (L6) at zero lift.

## 3. Applying the finite-depth inequality

Let $m=\lfloor L W\rfloor$, and for sufficiently large $W$ put
$$
 \begin{split}
 a(u)&={\bf1}_{1\le u\le m}-{\bf1}_{-m\le u\le -1},\\
 y_s(h)&=(h_s-ds)/A+a_s,\qquad
      \pi_s(y)=\frac{\exp(\lambda y_s)}{\sum_{t\in S}\exp(\lambda y_t)},\\
 F_j(y)&=\sum_{s\in S} a(s-j)\pi_s(y),\qquad f_j(h)=F_j(y(h)).
 \end{split}
$$
Here $\lambda>0$ is fixed until taking the large-$W$ estimate. Translation by a common height cancels. The sign computation (P2) in [97, §1](../97-peaks/proof.md) expresses $\mathcal H$ as a sum of $\lambda\pi_s\pi_t/A$ for $s<t$, with **nonnegative** coefficients depending only on $s,t,m,I,J$. Indeed for $s\in I,t\in J$ the coefficient is the increment from $s$ to $t$ of the nondecreasing function $\min(z-\min I,m)-\min(\max J-z,m)$. With one point outside, the signs are those of the four rows of the table there, by the fixed sign across zero and the nonincrease of $a$ on each strict half-line. For points in the same class, or both outside, the coefficient is zero. Decreasing heights by amounts between zero and $B$ decreases any one $\pi_s$ by at most a factor $\exp(\lambda B/A)$. Thus (P9) holds with $C_f=\exp(2\lambda B/A)$. By (P10) and (P11),
$$
 \begin{split}
   R_w &= A^{-1}\sum_j\left(M_j^w(f_j)-(d+w)\mathbb E f_j(H)\right),
       \qquad w=0,B,\\
                 R_B+C_1^2 e^{2\lambda B/A}R_0 &\ge0 .
 \end{split}
 \tag{P12}
$$
No passage to the limit in the separate lifted area measures is needed.

First bound $\#S$ by any fixed $n_0$. Write $D_j(s,t)=a(t-j)-a(s-j)$. On the output edge at $j$, use the signed displacement $J_j+w$. The arguments to the left have moved by $(J_s+w)/A$, the argument at $j$ by a fraction of that displacement. Taylor expansion as in (P3) of 97 gives, with $Y=(Y_s)_{s\in S}$,
$$
 \begin{split}
   R_w&=H_*-(d+w)^2 L_*+o(1),\\
 H_*&=A^{-1}\mathbb E\sum_{t\in S}\pi_t(Y)
              (Z_t-Z_{t-m}+Z_{t+1}-Z_{t+m+1}),\\
 L_*&=\frac\lambda W\mathbb E\sum_{s<t}\pi_s(Y)\pi_t(Y)
                 \big(\min(t-s,m)+\min(t-s-1,m)\big).
 \end{split} \tag{P13}
$$
For detail, the zero-order summands have factor $J_j-d$ after centering for either lift, giving $H_*$ by telescoping. Only $n_0$ possible $j$ have partial arguments, so these first-order corrections cost $O(1/W)$. The remainder costs $O(W/A^3)$ uniformly at fixed $n_0,R,L,\lambda$, by third moments and bounded second derivatives. In the full first-order terms replace $J_j+w$ by $d+w$ by grouping the active interval at the jumps of $a(s-j)$ and at $j=s$ for each $s$. The other factor is constant on each of the bounded number of pieces and has bounded second norm. The centered sum on a piece has second norm at most $C\sqrt W$ by (P6). Replace the other $J_s+w$ in expectation against $\partial_s F_j$ by $d+w$ by averaging over $\lfloor\sqrt W\rfloor$ spatial translates. Changing the centered profile arguments back to the original ones costs $O(W^{-1/4})$ in second norm by differencing each endpoint and using (P6), with the coefficients and offsets fixed. The averaged centered increments cost the same. Finally $\sum_{s<j\le t}D_j(s,t)=\min(t-s,m)+\min(t-s-1,m)$, giving the negative sign and coefficient in (P13).

In (P12), the combined coefficient of $L_*$ is bounded below by $(d+B)^2+d^2\ge B^2/2$. The multiplier of $H_*$ tends to $1+C_1^2$. The dyadic maximal estimate of [97, §2](../97-peaks/proof.md) uses just (P6) and gives
$$
              \limsup_{W\to\infty}\sup |H_*|
                      \le C\sqrt{L\log(2+R/L)} .
$$
In particular (P4) of 97 holds with constants independent of $\lambda,n_0$ and uniform also for $d=0$. For two groups at distance $LW$, increase all offsets on one by $u$. Its soft mass $P(u)$ has derivative $\lambda P(u)(1-P(u))$, which is the cross term before multiplication by the separation in (P4). If the maxima are within $\epsilon$, then $P(2\epsilon)-P(-2\epsilon)\ge1/2$ for sufficiently large fixed $\lambda$ depending on $n_0,\epsilon$, since the two logarithmic approximations err by at most $\log(n_0)/\lambda$. Integrate the uniform estimate to get the asserted two-group bound. To remove $n_0$, retain in each interval of length $\eta W$ a site of highest offset for each group present. The probability of an oscillation above $\delta$ in scaled units on any interval is at most $C(1+R/\eta)\eta^2/\delta^4$ in the upper limit by the fourth-moment maximal inequality. Take $\eta\downarrow0$ then $\delta\downarrow0$. For (P8) retain shifted intervals of length $3LW$ with gaps $LW$ and a uniformly random shift modulo $4LW$, then color each independently one of two colors with equal probabilities. When the diameter is greater than $8LW$ the two extreme sites are retained with different colors with probability at least $1/4$. On that event the two retained maxima are within $\epsilon$. This proves (P8) by averaging.
