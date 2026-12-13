# Paths on many annuli from a fixed vertex

Use the real moment and top-atom hypotheses of [117](../117-limits/proof.md), **assuming (UM1)** of [139](../139-one-moment/proof.md) as in [161](../161-conditional-motion/proof.md). Constants are uniform on compact subsets of that open set. At a deterministic vertex $O=(i_O,t_O)$ and in either time direction $e=\pm1$, put
$$
    Y(t)=e(i(t_O+et)-i_O)-vt,\qquad v=v(d),\qquad
    T_m=2^m,\quad W_m=W_{T_m},\quad R_m=W_m/T_m .
$$
Here $i$ denotes the station along a path. Use the arriving convention. A leftmost geodesic is one whose segments are the lowest-station maximizing paths between their endpoints. This convention is independent of the direction of reading a fixed path.

**Theorem.** Fix $\epsilon>0$ and any deterministic finite set $I$ of $N\ge1$ distinct nonnegative integer levels. There are $B,C,c>0$ such that, except with probability $C e^{-cN}$, at all but $\epsilon N$ levels $r\in I$ we have
$$
                \max_{0\le t\le 8 T_r}|Y(t)|\le B W_r          \tag{An1}
$$
for every infinite leftmost geodesic from $O$ of asymptotic velocity $v$, simultaneously in both time directions. In particular the bound holds for the selected stationary path to $O$ read towards earlier times. The exponent $c$ may depend on $\epsilon$ and the compact. The theorem does not assert arbitrarily large $c$.

This is a fixed-origin replacement for a part of [104 §2](../104-reports/proof.md). With only polynomial tails it matters how many different intercepts have to be tested. We use the full parameter in (CM6) and a separate weight for the displacement in the iteration below.

## 1. Comparison on one annulus

Write $A_j=A_{T_j}$, so $A_j^2=W_j$. For $j\ge j_0$ and a sufficiently large fixed integer $j_0\ge1$, $h=1/A_j$ is small, $m(d,h)=R_j$ in the notation for the spread. We use $m$ as an integer index elsewhere. For $l\ge1$ define the tilted labels and velocities for each sign $\sigma=\pm1$ by
$$
      d_l=d-\sigma(1+2^{-a l})h,\qquad
                    v(d_l)=v+\sigma q_l .
$$
The dependence on $j,\sigma$ is understood. By (UM2) we have $c_1 R_j\le q_l\le C_1 R_j$ and
$$
    q_l-q_{l+1}\ge c_a 2^{-\lambda l}R_j,\qquad
              \lambda=\beta a,\qquad d_l^*=c_2 2^{-\lambda l}R_j,
$$
with $c_2$ sufficiently small to have $q_l-d_l^*>q_{l+1}+d_{l+1}^*$ and $d_l^*<c_1R_j/10$. Here $\alpha,\beta$ are the exponents in (UM2), and the velocity gaps follow from that bound applied to the intervals between successive labels. Let $p>4$ be as in 161. Take $J=3/2$, choose $a'>0$ small enough that
$$
              \frac p2(1-(2+\beta)a')>7/4 ,
$$
then $a>0$ small so $\lambda<\min(\alpha a',1/8)$.

At $m=j+l$ and $S=T_m$ use the annulus of times $[S/2,4S]$ from $O$ in one of the indicated directions. In the coordinate $\sigma Y(t)$ test the existence of leftmost geodesics within $d_l^* S/32$ of the lines $z+q_l t$ on the whole annulus, with $z$ on a mesh of spacing $d_l^* S/32$ covering
$$
                 |z|\le 2^{J l} W_m+5(C_1+c_1)S R_j
$$
and one extra mesh point at each end. The required paths are ordinary geodesics between their own endpoints. Their possible endpoints lie in finite sets and the event depends only on the layers of this annulus.

For one line, launch a selected stationary path at the nearest station at the physically later extreme cut, using label $d_l$. This uses the correct velocity in either time orientation. With $r_0=\rho 2^{-a'l} h$ and $\rho>0$ small fixed, (UM2) gives
$$
      C S m(d_l,r_0)\le d_l^* S/64,\qquad
      S r_0^2 m(d_l,r_0)\ge c 2^{(1-(2+\beta)a')l} .
$$
In the first bound $C$ may be fixed first, including the factor $7/2$ for duration. In the second we used $S h^2R_j=2^l$. Thus for sufficiently large $l$ the chance of failure is at most $C2^{-7l/4}$ by (CM5)–(CM7) of 161 as in [177, (MS6)](../177-shift-moderate/proof.md). The launched path is leftmost by splicing as in 104. The rounding is harmless since $d_l^* S=c_2 2^{(1-\lambda)l}W_j$. The number of lines, including signs and directions, is at most $C 2^{(J+\lambda)l}$ by (G2), since $W_m\le C S R_j$. The remaining tail power $7/4-J-\lambda$ is strictly positive.

Consequently one may take integers $U_m\ge1$ with
$$
                    \mathbb P(U_m>u)\le C e^{-c u},          \tag{An2}
$$
independent in each residue class modulo five, so that all tests at $m$ pass for $l\ge U_m$ with $j=m-l\ge j_0$. Take one more than the largest failed index with a fixed minimum large enough, and use just this minimum if the test range is empty. These events refer only to ordinary annular geodesics. The auxiliary stationary fields need no independence across labels or annuli.

## 2. Propagating a large displacement

For $S/2\le u<t\le2S$, $t\ge S$, $t-u\ge S/2$, assume $|Y(t)|\le 2^{Jl} W_m$ and the tests above pass. Then
$$
  \sigma\frac{Y(t)-Y(u)}{t-u}\ge q_l+d_l^*
    \quad\Longrightarrow\quad
  \sigma\frac{Y(4S)-Y(t)}{4S-t}>q_l-d_l^* .                \tag{An3}
$$
Otherwise a tested line lying between $d_l^*S/8$ and $d_l^* S/4$ below $\sigma Y(t)$ at $t$ lies at least $d_l^* S/4$ above the path at $u$ and $4S$. Its intercept is within the tested range. Its comparison path therefore meets the original on both sides of $t$, yet differs there. This contradicts the leftmost choice between the meetings, by unit steps and splicing in the original station order.

For any one of the geodesics of the theorem let
$$
 \begin{split}
    b_n&=\log_2(1+\max_{0\le t\le2T_n}|Y(t)|/W_n),\qquad \theta=1/J,\\
    z_m&=j_0+2+\left\lceil\sup_{n\ge m}
                             (U_n+\theta b_n-(n-m))\right\rceil .
 \end{split}
$$
Almost surely $U_n=o(n)$ by (An2), and $b_n\le n+C$ by unit speed. Hence $z_m$ is finite by $\theta<1$. Use $j=\max(0,m-z_m)$. When $j\ge j_0$ the tests and the range restriction are valid at every $n\ge m$ with $l=n-j$, because $n-j\ge U_n+\theta b_n$. If on $[T_m,2T_m]$ a secant over at least $T_m/2$ steps had slope larger than $(C_1+c_1)R_j$ in some sign, (An3) would propagate it successively, keeping $j$ fixed. The next secant goes from $t$ to $4S$, an admissible one in the next annulus. Its slope exceeds $q_{l+1}+d_{l+1}^*$. This would give secants of slope at least $(c_1/2)R_j>0$ over fixed fractions of arbitrarily large times, contradicting $Y(t)=o(t)$. Comparing any point to a sufficiently distant endpoint and comparing the endpoints yields
$$
                    \operatorname{osc}_{[T_m,2T_m]} Y
                                   \le C W_m 2^{z_m}.
$$
Indeed $T_m R_j=2^{m-j}W_j$ in the tested case. When $m-z_m<j_0$, use unit speed with the fixed $j_0$ absorbed. Summing the oscillations and including the first step gives
$$
           b_n\le C+\max_{0\le m\le n}
                             \big(z_m-(\xi/2)(n-m)\big)       \tag{An4}
$$
using (G2) and summing a geometric series with the other half of $\xi$.

In fact $b_n=o(n)$. To see this let $D=\limsup b_n/n\le1$. For any sufficiently small $\delta>0$ one has $U_n+\theta b_n\le C_\delta+(\theta D+\delta)n$ with coefficient strictly below one. Thus $z_m\le C'_\delta+(\theta D+\delta)m$. Inserting this into (An4) gives $D\le\theta D+\delta$, so $D=0$.

## 3. The frequency bound

Choose $\kappa,\eta>0$ with $\eta+\theta\kappa<\kappa<\min(1,\xi/2)$. For integer $r\ge0$ put
$$
     U^*(r)=\sup_{n\ge0}(U_n-\eta|n-r|)^+,\qquad
     B^*(r)=\sup_{n\ge0}(b_n-\kappa|n-r|)^+ .
$$
These are finite by the preceding estimates. Then
$$
             z_m\le C+U^*(r)+\theta B^*(r)
                              +(\eta+\theta\kappa)|m-r| .
$$
In fact the coefficient of $n-m$ after using $|n-r|\le |m-r|+(n-m)$ is negative. By (An4) and the analogous bound for $|m-r|$ with $m\le n$,
$$
                B^*(r)\le C+U^*(r)+\theta B^*(r).
$$
Thus $b_r\le C(1+U^*(r))$ on every path in the assertion. The same random bound applies to all such paths since it uses only the ordinary test variables.

To count $U^*(r)>L$ for $r$ in any deterministic set $I'$ of $N$ indices, put $s_n=\min_{r\in I'}|n-r|$. The number of these exceedances is at most the sum over $n\ge0$ of
$$
       Z_n=\mathbf1_{\{U_n>L+\eta s_n\}}(1+2U_n/\eta).
$$
By (An2) for small fixed $\lambda_0>0$ we have $\mathbb E e^{\lambda_0 Z_n}\le1+C e^{-c'(L+\eta s_n)}$. Also $\sum_{n\ge0}e^{-c'\eta s_n}\le C_\eta N$ by summing first over $r\in I'$. Apply exponential Markov to each of the five independent classes at threshold $\epsilon N/5$, using finite sums and then monotone convergence. Taking $L$ sufficiently large gives an exceptional probability $C e^{-cN}$. Use $I'=\{r+2:r\in I\}$, since $2T_{r+2}=8T_r$ and $W_{r+2}\le C W_r$. This proves (An1). $\square$
