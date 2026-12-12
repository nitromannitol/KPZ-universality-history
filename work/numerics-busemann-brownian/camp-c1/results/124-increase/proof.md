# Using a bounded random increase in the peak estimate

Use [117](../117-limits/proof.md) and [122](../122-boundary/proof.md) but replace the fixed translation hypothesis (P7) of 122 by the following. There are a coupling $(U,U')$ and constants $C_0,C_1<\infty$, $B>0$, with
$$
             U\sim P,\qquad B\le U'-U\le C_0,\qquad
        \mathbb P(U'\in E)\le C_1P(E)\quad\text{for every Borel set }E.
 \tag{P14}
$$
Here $P$ denotes the weight law, not the seed interval of 123. This condition implies [121, (L1)](../121-lift/proof.md) with shift $B$ and constant $C_1$, since $U>y-B$ implies $U'>y$.

**Theorem 1.** The conclusions of [122, Theorem 1](../122-boundary/proof.md) hold under (P6) of 122 and (P14). In particular all of [123](../123-seedlift/proof.md) and both peak estimates apply under [119, (H4)](../119-cutoffs/proof.md) and (L1). There is no restriction on the slope.

## 1. Two comparisons on the same coefficient

Write $I,J$ for the two marked intervals in (L4) of 121. Use the tests in 122 §3 but replace the two-sided function by
$$
                 a(u)={\bf1}_{1\le u\le m}.
$$
All coefficients in the proof of the sign in [97, §1](../97-peaks/proof.md) are still nonnegative. For $s<t$, put $D_j=a(t-j)-a(s-j)$. For brevity let $c_{s,t}(I,J)$ be the coefficient of $\lambda\pi_s\pi_t/A$ in the sum of the area terms. Write $l=\min I$. When both intervals are nonempty the only potentially positive coefficients are as follows.
$$
\begin{array}{c|l}
 \text{positions}& c_{s,t}(I,J)\\ \hline
 s\in I,\ t\in J & \min(t-l,m)-\min(s-l,m)\\
 s<I,\ t\in J & \displaystyle\sum_{j\in I}D_j\\
 s\in I,\ t>J & \displaystyle\sum_{j\in J}D_j\\
 s\in J,\ t>J & \displaystyle-\sum_{j\in I}D_j
\end{array} \tag{P15}
$$
The old case $s<I,t\in I$ gives zero since $D_j=0$ for $j\in J$. The second and third rows have nonnegative summands by $s<j<t$, and in the last row $D_j\le0$ by $j<s<t$. This proves the stated signs. Crucially the first two rows are unchanged if $I$ is fixed and $J$ grows to the right, and the last two do not decrease if $J$ is fixed and $I$ grows to the left.

At finite depth write the signed quantities $\mathscr R_{T,w}$ as in 122. To bound the negative part at $w=B$ use (L7) of 121. Temporarily call the two resulting marks $a_0=U_{\rm mark}+B,v_0=V_{\rm mark}$ so that we have the kernel $K(a_0,v_0)$ times at most $C_1$. The notation distinguishes the marks from the variables in (P14). The values of the marks in the lifted profile already include the left lift.

For the **last two rows** of (P15) remove the lift on every strictly earlier competitor, keeping both marks. There is no change to any ordinary weight. Then $I$ can only grow to the left, and $J$ stays fixed. Indeed both keep all their old outputs and no station after $J$ can have had an earlier winning origin, by crossing with the last member of $J$. A new terminal of $J$ to its left would have to cross the unchanged nonempty $I$. This preserves the required coefficients with a lower bound by the old ones. The probabilities $\pi_s\pi_t$ in the original integrand are at most $e^{2\lambda B/A}$ times those in this unlifted integrand by the bound on changes of heights. This part costs at most $C_1 e^{2\lambda B/A}\mathscr R_{T,0}$.

For the **first two rows** take $z=\min I-1$ and the smallest winning origin $y$ at $z$ on the changed layer, as in 122 §1. For each fixed candidate $y$, realize its weight as $U$ in (P14), independently of all other data. On the event of this choice of $y$, remove the lift and replace this one weight by $U'$. Put
$$
            e=U'-U-B,\qquad a_1=a_0+e,\quad v_1=v_0+e
$$
and take these latter two marks for the unlifted experiment. Relative to the lifted scores the chosen origin and both marks gain $e$, every other earlier origin loses $B$ and every later origin stays fixed. Hence the old marked winners persist, the winning origin $y$ at $z$ is now unique, and after the change $I$ is fixed and $J$ can grow only to the right. These statements follow by the crossing and order argument of 122, using strict loss of at least $B$ by the other earlier competitors relative to $y$. The first two coefficients in (P15) are therefore preserved. The ratios for the two soft probabilities cost together at most $e^{2\lambda C_0/A}$ since the height changes lie in $[-B,e]$, a range of length at most $C_0$.

The probability cost is bounded uniformly. At fixed $U,U'$ the translation of both marks has Jacobian one and
$$
         K(a_0,v_0)\le C_1^{\lceil C_0/B\rceil} K(a_1,v_1)
$$
by monotonicity of the cdf and repeated (L1) on the survival factor. Relax the old restriction on the chosen $y$ to the requirement that in the new configuration it is the unique winning origin immediately to the left of the new $I$. Its truth now involves $U'$ and the new marks, with no need to reconstruct $U$ or $e$. Integrate out the coupling and apply the marginal bound of (P14). After this step each image integral is restricted to a different identifiable $y$, so the sum costs no cardinality factor. There are only finitely many candidates at fixed age, as in 122.

Adding the two bounds gives
$$
          \mathscr R_{T,B}+C_2 e^{2\lambda C_0/A}\mathscr R_{T,0}\ge0
 \tag{P16}
$$
for some fixed $C_2\ge1$. No simultaneous preservation of all four coefficients by a single change is used.

## 2. Peak bound and tail conditions

The depth limit (P11) in 122 uses only (P6). With the one-sided $a$, the two expressions on the right of (P13) in 122 are now
$$
 \begin{split}
 H_* &= A^{-1}\mathbb E\sum_{t\in S}\pi_t(Y)(Z_t-Z_{t-m}),\\
 L_* &= \frac{\lambda}W\mathbb E\sum_{s<t}\pi_s(Y)\pi_t(Y)\min(t-s-1,m).
 \end{split}
$$
Indeed the sum of $D_j$ over $s<j\le t$ is $\min(t-s-1,m)$ for this choice of $a$, so replacing $t-s-1$ by $t-s$ in $L_*$ incurs an error of at most $\lambda/W$ which tends to zero at fixed $\lambda$ and can be included in the remainder of (P13). The proof of (P13) otherwise uses unchanged moment and translate bounds. Take the limit with the two new expressions in (P16). Again the coefficient of $L_*$ in magnitude is bounded below by $d^2+(d+B)^2$ and the multiplier on $H_*$ remains bounded independently of $\lambda$ in the limit. The same maximal estimate, soft mass integration, reduction to finitely many representatives and coloring as in 122 §3 prove both peak conclusions.

To see the assertion concerning (H4), let $a$ be a finite lower bound for the weight. Its shift in (H4) has nonnegative support, and we may take $a$ to be minus that shift. Write $S(x)=P((x,\infty))$ as in (L1), using strict survival here. From (H4) there is a fixed $D>0$ with
$$
                S(x+D)\le (2C_1)^{-1} S(x)
                          \qquad(x\ge a)
$$
if $C_1$ here denotes the constant in (L1). Indeed apply (H4) to the shifted threshold $x-a+\epsilon$ and $D$ with the inclusive survival at $D$ sufficiently small, then send $\epsilon\downarrow0$. Thus
$$
             P\{x+B<W\le x+B+D\}\ge \frac{S(x)}{2C_1}.
$$
We give a coupling with a bounded density cost even when there are many atoms. Partition $[a,\infty)$ into half-open intervals of length $B$. For an input $U$ in an interval $[t,t+B)$, draw the output independently given the interval with the weight law conditioned on
$$
                        t+2B<W\le t+2B+D .
$$
The probability of the conditioning range is at least $S(t+2B)/2$ by the displayed decay at $t+2B$. By (L1) iterated three times this is at least $S(t-B)/(2 C_1^3)$ and hence at least the input interval mass divided by $2C_1^3$. The output ranges overlap with multiplicity at most $2+\lceil D/B\rceil$. This proves (P14) with a possibly larger constant and $C_0=2B+D$. Condition (P6) follows from (H4) by [119, §5](../119-cutoffs/proof.md) and [117](../117-limits/proof.md). This proves the theorem.
