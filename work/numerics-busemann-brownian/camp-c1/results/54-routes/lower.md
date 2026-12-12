# Lower bounds with arbitrary excursions

Work with the stationary label of [43](../43-kernel/extended.md), $0<a/b<1/2$, and a deterministic time scale $T$ tending to infinity. Write $w=W(T)$. Fix a line of speed $v$ and use the moving location
$$
 x(u,j)=\frac{j-j_0-v(u-u_0)}{w}.
$$
For an extended path $\pi$ on $[u,t]$ denote by $e(\pi)$ its charged cost (KE1) divided by $\sqrt w$, by $x_0(\pi)$ its starting location, and by $d(\pi)$ the diameter of its set of moving locations in the time interval, including all intermediate positions. At an opportunity use both one-sided positions, with cost of the edge assigned to the correct side of a cut. Voluntary steps can be ordered at a time cut and split within a walk. These conventions give additive costs. We work throughout with finite paths on bounded time intervals. The ordinary propagation and all the candidate path arguments are unchanged on using infima and approximate optima. On fixed finite endpoint windows a finite minimum over any nonempty list of admissible paths is attained, since the costs at fixed endpoints before charging are nonnegative integers.

**Lemma 1.** On a deterministic time interval of length $s\in[1,C_0T]$, put $D_s=w/W(s)$. There are constants $c,C,\beta,H>0$ depending only on the fixed parameters including $C_0$, such that for $A\ge2$, except with probability at most $C\exp(-cA^\beta)$, the following hold for all subpaths on this interval. Put $D=D_s$. Then
$$
 e(\pi)\ge c\sqrt D\,d(\pi)-
   C D^{-1/2}[A+\log(2+D)+\log(2+|x_0(\pi)|)]^H .\tag{RT1}
$$
In particular on this event for any $0<\omega\le1$,
$$
 e(\pi)\ge c\sqrt D\,d(\pi)-
   C D^{-1/2}[A+\log(2+D)+\log(1/\omega)]^H
      -\omega |x_0(\pi)| .\tag{RT2}
$$
The event may be taken to depend only on the word on this interval.

**Proof.** Write $w'=W(s)$ and use first the location $y=D x$. For each integer $h$ translate the test of (MO4) in [51](../51-moduli/kernels.md) by $h w'$ in this coordinate's station units, with nearest-station rounding at the initial time. Take parameter $R_h=C_1(A+\log(2+|h|))^L$, with $L$ sufficiently large. On that event any two endpoints with the first having $h\le y<h+1$ give the bound
$$
 \sqrt D\,e(\pi)\ge c|y_{\rm end}-y_{\rm start}|
                    - C[A+\log(2+|h|)]^{H_1}.
$$
The rounding and the bin width are included by taking $C_1$ large. If the duration condition of (MO4) fails, this bound holds deterministically after increasing $H_1,C$. Indeed downstream station displacement $m$ is nonnegative and the charge is at least $\lambda m-rs$, while $|y_{\rm end}-y_{\rm start}|\le(m+vs)/w'$. Use $s<C R_h^{H_0}$ in that case, where $H_0$ is the exponent of (MO4), and $w'$ bounded below by a positive constant. The union of all the failure probabilities costs at most $C\exp(-cA^\beta)$ by $L$ large.

Split at a point farthest from the start in $y$ coordinates (or use a limit). If $U$ is the diameter in these coordinates, the sum of absolute displacements is at least $U/2$. Both log losses are bounded using $2+|y_{\rm start}|+U$. Absorb $C\log^{H_1}(2+U)$ in a sufficiently small multiple of $U$ plus a constant. Since $U=D d(\pi)$ this proves (RT1) after changing constants. By [SG1](../33-growth/growth.md) we have $D\ge c_0>0$. Use $\log(2+z)\le\log(1/\omega)+\log(2+\omega z)$ for $z\ge0$ and bound a fixed power of the last log times $CD^{-1/2}$ by $\omega z+C'D^{-1/2}$ with constants allowed to depend on $c_0$. This proves (RT2). Measurability follows as in (MO4), exhausting finite station intervals. $\square$

**Summation convention.** Suppose subpaths in chronological order concatenate to a path with $|x_0|\le D_0$. Write $d_j$ for their diameters. On the $j$th subpath use lower bounds $e_j\ge b_j+c_j d_j-\omega_j |x_{0,j}|$ with $c_j\ge c_*>0$. Then
$$
 \sum_j e_j\ge\sum_j b_j+\sum_j(c_j-\Omega)d_j-\Omega D_0,
       \qquad \Omega=\sum_j\omega_j .\tag{RT3}
$$
This follows from $|x_{0,j}|\le D_0+\sum_{h<j}d_h$. One can also use the same estimate when it is just an arbitrary point of the path that lies within $D_0$ of the center. In that case bound all the positions by $D_0+\sum_h d_h$. In particular we can pay a prescribed small total error for paths of bounded diameter while retaining a positive penalty on large excursions. There is no compactness requirement on all intermediate endpoints.

