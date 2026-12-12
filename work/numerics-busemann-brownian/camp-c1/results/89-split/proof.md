# Marked intervals and the covariance at a single lag

Take the i.i.d. uniform $[0,1]$ model of [81](../81-diagonal/proof.md), at layer slope $d$ and contact $(v,1-v)$. Write $a=b+d$, $b=b(d)$ for its two axis means, $D(d)$ for its limiting antidiagonal variance rate, and $H_j(t)=B((-j,j-t),0)$. Use the antidiagonal increments $J_j=H_{j+1}(0)-H_j(0)$, $V(k)=\operatorname{Var}(H_k(0)-H_0(0))$. Let
$$
       q_k=\mathcal D_{0k}(1),\qquad
       V(k)-V(k-1)=d^2+2q_k\quad(k\ge1)
$$
as in [78, (6.3)](../78-uniform/tex/shift.tex). The constants below are uniform on any fixed compact interval of slopes.

**Theorem 1.** There exists $c>0$ such that
$$
     q_k\ge c\quad(k\ge1),\qquad D(d)\ge d^2+2c. \tag{SP1}
$$
There is a finite positive measure $\lambda$ on pairs of positive integers $(r,s)$, the lengths of the two intervals descending from a marked pair. For $k\ge1$ it satisfies
$$
 \begin{split}
    q_k &=\int N_{r,s}(k)\,d\lambda,\qquad
                 N_{r,s}(k)=\min(k,r,s,(r+s-k)^+),\\
    \operatorname{Cov}(J_0,J_k)&=q_{k+1}-q_k=A_k^- - A_k^+,\\
    A_k^-&=\lambda\{\min(r,s)>k\},\qquad
    A_k^+=\lambda\{\max(r,s)\le k<r+s\}.
 \end{split} \tag{SP2}
$$
Here the superscripts indicate which count is subtracted in the **horizontal** analogue below. With suitable $c,C,\theta>0$,
$$
    c/k\le A_k^\pm\le C/k\quad(k\text{ sufficiently large}),\qquad
    |A_k^- - A_k^+|\le C k^{-1-\theta}\quad(k\ge1). \tag{SP3}
$$

For the horizontal sequence let $Q_k=\mathcal R_{0k}(1)$ in [77, (R17)](../77-row/proof.md), so that the horizontal variance first difference is $a^2-2Q_k$. There is a corresponding measure $\lambda_1$ with counts $A_{1,k}^\pm$ defined as in (SP2). At $v=t_*$,
$$
 \begin{split}
 Q_k&=\int N_{r,s}(k)\,d\lambda_1,\qquad
 \operatorname{Cov}(B(0,e_1),B(ke_1,(k+1)e_1))=A_{1,k}^+-A_{1,k}^-,\\
 0\le A_{1,k}^\pm&\le C/k,\qquad
                |A_{1,k}^- - A_{1,k}^+|\le C k^{-1-\theta}.
 \end{split} \tag{SP4}
$$
Thus (B4) at that direction asks precisely for
$$
             \sum_{k\ge1} N_{m,n}(k)(A_{1,k}^- - A_{1,k}^+)
                            \le C(m+n)^\gamma
             \qquad(m,n\ge1) \tag{SP5}
$$
with $\gamma<1/4$. The two lower bounds in (SP3) concern the antidiagonal measure. We do not assert their analogues for the horizontal counts.

## 1. The excess over $d^2$

For $d<0$ interchange the axes, preserving $V(k)$ by translation and changing the sign of $d$. Enlarge the compact set to cover both orientations. Keep the $d^2$ in (LC2) of [80](../80-contraction/proof.md) when applying (LC3) and (LC5). For $d\ge0$, $T\ge8k$ sufficiently large, $R\ge2$ integral and $B=b_0 R^{-4}/8$ these give
$$
         dB+B^2/2-q_k
                \le C k T^{-\eta}+ C q_k
                      + C B^2 T^2 e^{-cR}.
$$
Indeed the mass in (LC5) sums to at most $q_k$. Take $T=\lceil T_0(2+k)^P\rceil$ with $P>\max(1,3/\eta)$ and $R=\lceil C_0\log T\rceil$, first choosing $C_0$ sufficiently large and then $T_0$ sufficiently large. The first and last errors total at most $B^2/4$. Hence
$$
       q_k\ge c\left(|d|\log^{-4}(2+k)+\log^{-8}(2+k)\right).
$$
By [81, (Z3)](../81-diagonal/proof.md) the distance of $q_k$ to $\delta=(D(d)-d^2)/2$ is at most $C k^{-\eta'}$. Taking one sufficiently large fixed $k$ proves a uniform positive lower bound on $\delta$. The same rate for all larger lengths, and the logarithmic bound on remaining lengths, give (SP1). The uniform upper bound for $q_k$ follows from the same convergence and the unit moment estimate.

## 2. Passing from two outputs to two lengths

At age $h$ use the displaced update (6.1) of [78](../78-uniform/tex/shift.tex) at stations $x,x+1$. Its incoming maxima at both stations are $\max(H_x(-h-1),H_{x+1}(-h-1))$. At stations $j<x$ the maximum is that for station $j+1$, with the ordinary rule at $j>x+1$. Use independent uniforms $u,v'$ at the pair and the weight $K(u,v')=\min(u,v')-uv'$ in the measure. Every output at time zero has a winning station on layer $-h$. These station indices are nondecreasing in the output, almost surely, by ordering through the subsequent ordinary layers. The outputs using $x$ and $x+1$ therefore form consecutive intervals when both are present. They are finite by the step bound. For $x=0$ take their lengths $r,s$ in this order, discard configurations with an absent interval, weight by $K$ and sum the resulting measures over $h\ge0$ to define $\lambda$.

Two consecutive blocks of $r,s$ integers admit exactly $N_{r,s}(k)$ ordered pairs, one in each block and with the second $k$ larger than the first. Indeed with blocks $[1-r,0]$ and $[1,s]$ count the integers in $[1-r,0]\cap[1-k,s-k]$. Summing over $x$ for the outputs $0,k$ is equivalent by translation to taking $x=0$ and summing over all such pairs. This proves the first identity by nonnegative summation, also with any nonnegative test of $r,s$ inserted on both sides. In particular the measure is finite with total mass $q_1$. The forward difference of $N_{r,s}$ is $+1$ on $k<\min(r,s)$, $-1$ on $\max(r,s)\le k<r+s$ and zero otherwise. This and the stationary variance identity give (SP2).

For $\lambda_1$ use the column $0$ in place of the marked column in [77, (R12)](../77-row/proof.md), and the kernel $K_+(u,v')=\min(uv',(1-u)(1-v'))$. At the changed row the variable $x$ there controls precisely the marked column. The other variable $z$ controls the next column and all later columns until the row maximum switches to the unchanged input. The latter set is an interval and ends almost surely by the positive gap $a-1/2$, as in the summability proof of 77 §2. In every later row the maximizing input columns are ordered. The two derivative classes are preimages of the preceding intervals, so if both are present they remain consecutive. Finiteness follows also in every later row. For a fixed finite number of rows the profile divided by its column tends to $a$ at both ends by the unit mean and the tail estimates (R5) for the ordinary field. The initial changed row differs from it on the left by a one-column translation and on the right only up to the end of propagation. For clarity, all changes are sublinear at the two ends. The row map preserves such sublinear differences. Indeed the horizontal sums from column zero of the fresh weights are $i/2+o(|i|)$ as $|i|\to\infty$, using signed sums at negative indices. In (R2) the best starting point therefore has index $i+o(|i|)$ for output $i$ at either end, since the remaining linear coefficient for the starting point is $a-1/2>0$. The growth of the output is again $a i+o(|i|)$. Thus a finite interval has bounded preimage at every fixed depth. These conclusions apply almost everywhere in the variables of integration. Ties between derivative classes have zero planar measure by the different affine slopes.

Now use the lengths of those classes with the same counting rule and sum over row ages. The determinant in (R12) is exactly the indicator of the two classes in order. The change of the sign in (R17) gives the reversed covariance sign in (SP4). In either model the total mass with $\min(r,s)>k$ is bounded by the corresponding integral of $N_{r,s}(k)$ divided by $k$. These integrals are uniformly bounded by (Z3) for the antidiagonal and by the convergence proved after (R19) in 77 for the horizontal case at $t_*$. The pointwise difference bound in (SP4) is [75, (P1)](../75-correlations/proof.md).

The analogous covariance bound for $J$ holds on the full compact slope set. For detail, repeat [85 §4](../85-current/proof.md) with two $X=J-d$ on the same layer, $D=k$, $T$ the first dyadic with $w_T\ge k/\log^{P_0}(2+k)$. We have $T\le C k^2$ and $T$ grows at least as a power by (10.1) of 78. The two times coincide, so no use of (CY2) is needed. The paths stay in the two disjoint moving intervals of radius $k/5$ except with superpolynomially small probability by the prescribed-ray bound, for $P_0$ large. The restricted variables have polynomial moments of each fixed order and are conditionally independent given the layer history at the cut. Their predictors have fourth norms $O(k^{-1/2}\log^P(2+k))$ by (CY1) and the small errors. Each uses only input differences in its own interval. Apply [84, (PR4)](../84-prediction/proof.md) to these two intervals at the cut. As in 85 §4, Cauchy–Schwarz against the variation measure bounds the covariance by the product of these norms times $O(k^{-\epsilon/2})$ for some $\epsilon>0$. This proves the claimed power. Together with the minimum-length bound this proves the two upper estimates on the counts for both models. Summing horizontal covariances over the adjacent blocks gives (SP5).

## 3. Lower bounds on both antidiagonal counts

Here we prove that for some $\epsilon>0$, under the measure $\mathcal D_{0k}$ on successful displaced experiments,
$$
        \mathcal D_{0k}\{\min(r,s)\ge\epsilon k\}\ge c_0>0
                                \qquad(k\text{ large}). \tag{SP6}
$$
We will use the comparison of **reports** preceding the test function argument of 78. We give the relevant consequence precisely.

### A coupling outside the first box

Normalize $\mathcal D_{0k}$ to mass one by dividing by $q_k$. Set $n=k$ in [78 §§18,26](../78-uniform/tex/reports.tex), using the full compact-set construction of [81 §2](../81-diagonal/proof.md). Let the ordinary experiment use the two rays from stations $0,k$ and their meeting. With probability $1-O(k^{-\eta_1})$ for some $\eta_1>0$ the following hold in a coupling with this normalized displaced measure.

1. The ordinary meeting and the displaced source are in the same level-zero cell. Its time length is $T_0/8$ with $T_0\le k^{1/16}$. The corresponding box has time length $4T_0$.
2. The initial ordinary profiles in the report, pinned at the same site on a layer earlier than the box, coincide. The subsequent weights outside the common box coincide.

Indeed, admissibility failures in the ordinary experiment, omitted sources and the difference between the retained and original displaced measures have size $O(k^{-10})$. By [78 §26, the two-variance estimate](../78-uniform/tex/martingale.tex) the level-zero report of the retained measure has density with standard deviation $O(k^{-\eta_1})$ relative to the ordinary report, using the parameters of 81 for the smaller and principal bands. Its integral differs from $q_k$ by $O(k^{-10})$. Divide by $q_k$ using (SP1) and compare the full probability laws in total variation. One may give omissions a flag. Couple reports on their common mass and complete each experiment conditionally. All variables are on countable products of real or discrete spaces. The time bound uses $9\gamma/20<1/16$ in the choice of levels. The exact height bin in the report is not needed here.

Take a small **fixed** $\xi>0$ and $T$ the first dyadic with $W=w_T\ge \xi k$. Then $W\le C\xi k$, $T$ is between positive powers of $k$ and $C k^2$, and $T_0=o(T)$. By the stationary ray estimate [78 §12, the display for $\tau_k$](../78-uniform/tex/counts.tex),
$$
       \mathbb P(\tau_k\le 4T)\le C\exp(-c\xi^{-\theta_0}) .
$$
Use here and below the scale comparability at fixed factors. On the successful coupling with $\tau_k>4T$, the entire box is earlier than time $-T$. All weights from $-T+1$ through zero coincide. On the cones to $0,k$ and the two further terminals $\lfloor\epsilon k\rfloor,k-\lfloor\epsilon k\rfloor$, the heights of the two systems at $-T$ differ by at most
$$
                              4T_0+C\log k                 \tag{SP7}
$$
except for an additional error tending to zero. Indeed, first use the ordinary recursion with the weights of the displaced experiment. Changing weights within the box with this same rule costs at most $4T_0$ by nonexpansion. Applying the displacement also costs at most the largest ordinary neighboring gap in the relevant cones one layer before its application. For one fixed candidate source the underlying layer has stationary differences before weighting the event of success. The gaps have exponential tails by the axis moment comparison of 78. There are polynomially many candidate sources in the admissible cells and polynomially many sites to test for each. Bound $K$ and the success indicator by one and use a union bound with a sufficiently large logarithmic multiplier, then (SP1). This proves (SP7) with the common pin. This argument does not require the hidden weights to have ordinary conditional laws after coupling.

### Preservation of a middle station

Consider the last $T$ layers in the ordinary stationary experiment for one of these four terminals. Every path with score from the ordinary initial heights on layer $-T$ within $k^{1/8}$ of the true value has the following property except on an event of probability $o(1)$. If it is ordinary optimal on the segment from time $-T$ to its terminal for its two endpoints, it uses the true station at $-T/2$.

Here are details. Work with centered heights and pin the input at the station nearest the characteristic from the terminal. In units $A=A_T\asymp\sqrt W$, all such near paths start in $|x|\le L$ with $x$ centered on this line, $L=\log^{P_1}(2+k)$, outside probability $o(1)$. For this use (TS2) of [83](../83-smoothing/proof.md) at the terminal and the maximal estimate following (5.9) of 78 on the initial line. On shells of radius $uW$ the latter estimate gives a bound $\epsilon_0 u A$ except with probability $C\exp(-c_{\epsilon_0}\sqrt u)$, by taking the moment order of size $\sqrt u$. Sum over dyadic shells beyond $L$ with $\epsilon_0$ small compared with the negative diameter term in (TS2), using the latter at parameter $\sqrt L$. There is an ordinary score from the pin bounded below by $-\sqrt L A$ with probability tending to one by the fixed-pair bound of 78 §10. This proves the confinement of the starts. On the whole input window the centered heights relative to the pin are bounded by $L^2 A$ with probability tending to one by the same maximal estimate.

Restrict to this deterministic window and condition on the ordinary input. Use the near-competitor argument of (VT5) of [88](../88-variation/proof.md) with the terminal fixed and the two slabs $(-3T/4,-T/2]$ and $(-T/2,-T/4]$. Explicitly, for each slab condition on the exterior and on the maximizing path with its counted weights. On the ordinary success event from 83 §1 the true value is bounded below and the near paths have slab endpoints and exterior offsets bounded as there, with polynomial parameters in $L$. For the paths disjoint from the true path on the counted layers of that slab, take the family with these restrictions and apply the conditional density estimate of 83 §1 on the remaining free weights. The conditional estimate costs at most $C L^P k^{1/8}/A$, since the maximum of this family must be within $k^{1/8}$ of the true score. Averaging this bound and adding the ordinary failure probabilities gives $o(1)$. On the complementary event each such near path meets the true one in both slabs. For a path optimal for its endpoints, the two meetings imply equality at the middle station by uniqueness. We used only the ordinary marginal in this estimate.

On (SP7) the displaced winner is such a near path for the ordinary input since $2(4T_0+C\log k)\le k^{1/8}$ for large $k$. It is also ordinary optimal for its endpoints on these layers. Thus its station at time $-T/2$ agrees with the ordinary winner's station for each of the four terminals, outside the errors already listed.

### Counting

First take $\xi$ so small that the early meeting probability above is at most $1/8$. Now take $0<\epsilon<1/4$ so small that the ordinary rays in each of the terminal pairs
$$
           (0,\lfloor\epsilon k\rfloor),\qquad
                   (k-\lfloor\epsilon k\rfloor,k)
$$
have met by time $-T/2$ except with combined probability at most $1/8$. This is possible by the upper tail $C\epsilon k/w_{T/2}\le C'\epsilon/\xi$ in the same estimate of 78 §12. With probability at least $1/2$ for large $k$ both pairs coalesce also in the displaced experiment before reaching its source. The intervals in that experiment therefore have lengths at least $\lfloor\epsilon k\rfloor+1$. Multiplication by $q_k$ gives (SP6).

Apply the counting identity in Section 2 with this restriction and use $N_{r,s}(k)\le k$. Then
$$
             \lambda\{\min(r,s)\ge\epsilon k\}\ge c_0/k .
$$
Taking $k=\lceil(l+1)/\epsilon\rceil$ gives $A_l^-\ge c/l$ at all sufficiently large $l$. The difference estimate in Section 2 gives $A_l^+\ge c'/l$ also. This proves (SP3) and Theorem 1. $\square$
