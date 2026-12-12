# An affine variance comparison and the full corner correction

Take the i.i.d. uniform $[0,1]$ field, the stationary height $Z$, the unit spatial difference $X$ and the characteristic current $Y$ of [85](../85-current/proof.md). Assume its width condition (CY2), satisfied at the selected $v=t_*$. Let $\sigma^2=D(d)>0$ be the variance rate on the antidiagonal in [81](../81-diagonal/proof.md). Write
$$
 V(j,t)=\operatorname{Var}(Z(j,t)-Z(0,0)),\qquad
 F(j-vt,t)=V(j,t) \qquad(j,t\in\mathbb Z),
$$
extending $F$ by linear interpolation in its first argument for each fixed integer $t$. Put $F_0(x)=F(x,0)$. Define $B_1$ on $\mathbb R$ by linear interpolation from
$$
                    B_1(j)=F(j,1)-F_0(j),\qquad j\in\mathbb Z .
$$
The subscript distinguishes this slope in time from the cocycle $B$.

**Theorem 1.** For every fixed $C_0<\infty$ there are $C<\infty,\theta>0$ such that when $|x|\ge1$ and $t$ is an integer with $|t|\le C_0 |x|$,
$$
  |F(x,t)-F_0(x)-t B_1(x)|\le C |x|^{-\theta}. \tag{CV1}
$$
The following estimates hold, with derivatives taken off the integers,
$$
 \begin{split}
 |B_1(x)|+|x|\,|B_1'(x)|&\le C |x|^{-1/2-\theta},\\
 |B_1(x)+B_1(-x)|&\le C |x|^{-1-\theta},\\
 |F_0'(x)-\sigma^2\operatorname{sgn}(x)|&\le C |x|^{-\theta}.
 \end{split} \tag{CV2}
$$

For positive integers $m,n$ use the uncentered increments
$$
 U_n=B(0,ne_1),\qquad U^-_m=B(-me_1,0),\qquad
 V_l^{\rm ax}=B(0,le_2).
$$
Write
$$
 C(m,n)=\operatorname{Cov}(U^-_m,U_n),\qquad
 K(m,n)=\operatorname{Cov}(V_{l_m}^{\rm ax},U_n),\qquad
 l_m=\lfloor(1-v)m/v\rfloor .
$$
In the next statement the constant in an error estimate will be denoted by $C_1$.

**Theorem 2.** There are $C_1<\infty$ and $\theta>0$ such that for all $m,n\ge1$, setting $x=(1-v)m$, $y=(1-v)n$,
$$
  \left|2(C(m,n)+K(m,n))-(m+l_m)\{B_1(x+y)-B_1(x)\}\right|
                   \le C_1 m^{-\theta} . \tag{CV3}
$$
Consequently
$$
 |C(m,n)+K(m,n)|
       \le C_1\left(m^{-\theta}+\min(m,n)m^{-1/2-\theta}\right).
 \tag{CV4}
$$
In particular for $n\le m^{3/4}$ the correction is within a power below $1/4$. For the other lengths the explicit leading correction in (CV3) still has to be included.

The input for (CV1) is the characteristic-current estimate (CY4). It bounds second differences in the characteristic time after averaging each displacement over its two possible roundings. The discrepancy between two independent roundings and a single rounding is measured by a second spatial difference. This gives a power saving even after adding the errors over order $|x|$ times. The comparison (CV4) improves the error $O((1+m)^{2/3}\log^P(2m+2n))$ for the full strip in [28, (WE12)](../28-strip/full.md) at $t_*$. It applies directly to the original corner quantities.

## 1. Second differences

For two increments from $a$ to $b$ and from $c$ to $e$ in the layer coordinates, stationarity and polarization give
$$
 2\operatorname{Cov}(Z(b)-Z(a),Z(e)-Z(c))
    =V(e-a)+V(c-b)-V(e-b)-V(c-a).
 \tag{CV5}
$$
In this proof constants may depend on $C_0$ and the constants of (CY2). Take an integer $j$ with $r=|j|$ large, and allow all time differences up to $(C_0+4)r$. On the spatial mesh at time $t$, within distance four of $j$ in transverse coordinates, the second differences of $F(\cdot,t)$ are bounded by $C r^{-1-\theta}$. Indeed
$$
 V(i+1,t)-2V(i,t)+V(i-1,t)=2\operatorname{Cov}(X(0,0),X(i,t)).
$$
Use (CY4) with, for example, $\kappa=1/4$. It follows that on the window of radius two about $j$, $F(\cdot,t)$ differs from an affine function by at most $C r^{-1-\theta}$. One may take the line interpolating a nearest mesh edge, since each successive slope changes by the second difference. In particular averaging values in that window changes the value at the mean argument by at most $C r^{-1-\theta}$.

For positive integers $h,k\le(C_0+2)r$ put $A_t=F(j,t)-F_0(j)$. We claim
$$
          |A_k+A_{-h}-A_{k-h}|
             \le C r^{-\theta}\left(\frac{hk}{r^2}+\frac1r\right).
 \tag{CV6}
$$
Take $a=(0,0),c=(j,0)$ in (CV5) and
$$
              b=(d_h(u),h),\qquad e=(j+d_k(u'),k)
$$
with independent $u,u'$ uniform on $[0,1)$. Integrate (CV5). On the left we obtain twice the covariance of the two averaged characteristic increments $H_h(0,0),H_k(j,0)$. By (CY4) its absolute value is at most $C r^{-\theta} hk/r^2$. The first two terms on the right average to $F(j,k),F(j,-h)$ exactly. The term at $e-b$ has transverse argument within two of $j$ and with mean $j$, so its average is $F(j,k-h)+O(r^{-1-\theta})$. This proves (CV6).

Using $h=k=1$ gives $|A_1+A_{-1}|\le C r^{-1-\theta}$. Now take $h=1$ and sum over $1\le k\le t$ to obtain
$$
 |A_t-t A_1|\le C r^{-\theta} (t^2/r^2+t/r)
               \qquad(1\le t\le (C_0+2)r).
 \tag{CV7}
$$
For negative $t$ apply (CV6) at $h=k=|t|$ as well. This proves (CV1) on integer transverse sites. Interpolate between neighboring integers using the order $r^{-1-\theta}$ error for $F(\cdot,t)$ proved above. Both $F_0$ and $B_1$ are linear on that interval by definition, so this also proves (CV1) for real $x$, adjusting the fixed time multiplier for the two adjacent integers.

## 2. The slope

By stationarity $V(i,t)=V(-i,-t)$, and the same symmetry holds for its interpolation. Thus $A_1+A_{-1}=B_1(j)+B_1(-j)$ and the second bound of (CV2) follows also between integers. The derivative bound follows from
$$
              B_1(j)-B_1(j-1)=2\operatorname{Cov}(X(0,0),Y(j,0))
 \tag{CV8}
$$
by (CV5) with $b=(1,0)$ and the other increment averaged. At large $|j|$ the absolute value is at most $C r^{-3/2-\theta}$ by (CY4). Hence $B_1$ tends to constants at the two ends with errors $O(r^{-1/2-\theta})$.

These constants are zero. For $t=r$ compare $Z(i,t)$, with $|i-j-vr|\le1$, to $Z(j,0)$. The difference has second norm at most $C\sqrt{w_r}\le C r^{1/3}$ by the characteristic estimate used in [85, Section 3](../85-current/proof.md). The second norm of $Z(j,0)$ is at most $C\sqrt r$. Thus $|F(j,r)-F_0(j)|\le C r^{5/6}$. Apply (CV7) with time multiplier at least one and divide by $r$. This proves the first bound of (CV2). Its last bound is [81, (Z3)](../81-diagonal/proof.md), by the symmetry at time zero and the interpolation defining $F_0$. We decrease $\theta$ throughout if necessary and adjust constants on bounded ranges.

## 3. The correction to the corner

![The two blocks in the lattice and in the variance coordinates](corner.svg)

*Figure 1. The dashed segment on the left has nearly characteristic direction. On the right the two dashed differences in (CV9) have equal time spans, with the horizontal offset from rounding exaggerated.*

The displacement for $U_m$ is $(m,m)$ in the variance coordinates $(j,t)$, up to simultaneous negation, and that for $V_l^{\rm ax}$ is $(0,l)$. For $U_n-V_l^{\rm ax}$ it is $(n,n-l)$. Hence with $l=l_m$ and $z=vl$,
$$
 2(C(m,n)+K(m,n))
    =F(x+y,m+n)-F(z+y,n-l)-F(x,m)+F(z,-l).
 \tag{CV9}
$$
Here we used the adjacent variance identity for $C$ and the variance of a difference for $K$. Since $0\le x-z<v$, all four terms lie in the range of (CV1) with a fixed multiplier depending on $v$, once $m$ is sufficiently large. For bounded $m$ use bounded ranges at small arguments and (CV1) at large ones.

In the $F_0$ terms the two differences at separation $x-z$ have opposite signs. Their linear parts cancel and (CV2) bounds the remainder by $C_1 m^{-\theta}$. In the slope terms, replacing $B_1(z+y)$ by $B_1(x+y)$ costs at most $C_1(m+n)(m+n)^{-3/2-\theta}$ and replacing $B_1(z)$ by $B_1(x)$ costs at most $C_1 m^{-1/2-\theta}$, using (CV2) and the unit bound on $x-z$. Again bounded arguments allow an increase of the constants. Collecting coefficients gives (CV3). The first line of (CV2) bounds $|B_1(x+y)-B_1(x)|$ both by $C_1 m^{-1/2-\theta}$ and by $C_1 n m^{-3/2-\theta}$, which proves (CV4). $\square$

## 4. What remains for the sign

By (CV3) the one-sided bound (B4) at $t_*$ is equivalent, with a possible change of constant, to
$$
 K(m,n)+\tfrac12(m+l_m)\{B_1(x)-B_1(x+y)\}
           \le C_2(m+n)^\gamma\qquad(m\ge n\ge1)
 \tag{CV10}
$$
for some $C_2<\infty$ and $0\le\gamma<1/4$. It suffices to take $m\ge n$ by symmetry of $C(m,n)$. This uses no assumption about the sign of the mixed term in (CV8). For $n\le m^{3/4}$ the correction in (CV10) can be dropped with an error of the allowed order. A bound on the remaining corner covariance is still needed even in that range.
