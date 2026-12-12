# Scales around a record

Use independent uniforms on $[0,1]$ and the notation $a,\mathfrak b(a),\rho,G,\psi_a,\ell_a,A_h(a),w_h(a),a_h(z),R_i^h(y)$ and $U_i^h$ of [19](../19-tilts/basic.md) at a horizontal mean $a$ in a fixed compact interval in $(1/2,\infty)$. Constants can use a slightly larger such interval. When no label is displayed we mean $a$. The shape function is $G(x)=g(x,1)$ and $\rho$ is any contact. In particular $\ell_a(s)$ is the length of $\{\psi_a\le s\}$, $A_h$ is the first absolute moment of the free maximum plus the minimum mean cost, and $w_h$ counts horizontal displacements with mean cost at most $2 A_h$ at height $h$. Put
$$
 R(h)=w_h/h,\qquad d(h)=A_h/w_h,\qquad s(h)=A_h/h.
$$
Here $d(h)$ is a positive ratio, different from the signed antidiagonal mean $d$ of 63. We recall [19, (TU1)](../19-tilts/basic.md), [(TU14)–(TU15)](../19-tilts/height.md), [(TU21)](../19-tilts/proof.md) and [20, (PF1)–(PF5)](../20-profile/proof.md). For some $\beta\in(1/2,1),\eta>0$, uniformly for $h\le H$,
$$
 \begin{gathered}
 A_h^2 w_h\ge c h,\quad w_h\le C h,\quad
 R(h)\asymp\ell_a(s(h)),\qquad A_h\asymp\Lambda_a(w_h),\\
 c\le w_H/w_h\le C H/h,\qquad
 c\le A_H/A_h\le C\min\big((w_H/w_h)^\beta,(H/h)^{1-\eta}\big),\\
 d(H)\le C d(h),\qquad d(h)\to0,\qquad
 |a'-a|\le c_0 d(h)\quad\Longrightarrow\quad
 w_h(a')\asymp w_h,\quad A_h(a')\asymp A_h .
 \end{gathered}\tag{E1}
$$
The constants are uniform on the stated range, as is the last limit. The width grows at least as a fixed power of $h$ by the first two lines. Any real scale argument $\ge1$ in what follows is rounded down.

Use the record condition of [26, (NY2)](../26-records/record-cost.md). For fixed $0<\alpha<1/3,\ B\ge1$ we call $H$ a record if, with $W=w_H,A=A_H$,
$$
 \Lambda_a(r)\le B(r/W)^\alpha A\qquad(1\le r\le W).
 \tag{E2}
$$
Constants in record estimates may depend on these two parameters. The combinatorial choice of a sequence of records is made with
$$
 h_j=2^j,\quad W_j=w_{h_j},\quad F_j=A_{h_j},\quad
 \bar W_j=\max_{0\le u\le j}W_u,\qquad j\ge0 .
$$
Thus $\bar W_j\asymp W_j$ by (E1). For $0<\lambda<1/3$ take the set $\mathcal R_\lambda$ of indices $j$ satisfying
$$
 F_j/\bar W_j^\lambda=\max_{0\le u\le j} F_u/\bar W_u^\lambda.
 \tag{E3}
$$
Write $g_\lambda(m)=m-\max(\mathcal R_\lambda\cap[0,m])$. These sets increase as $\lambda$ decreases, and contain 0.

**Theorem 1.** Each index $j$ in (E3) gives a record height $h_j$ in (E2) with exponent $\lambda$ and a fixed constant. Put $\eta_0=1/(1+2\beta)$. For $p\ge m\ge0$,
$$
 \frac{W_m}{W_p}\le C_\lambda 2^{-\eta_0(p-m)+2\lambda g_\lambda(m)},\qquad
 \frac{R(h_{m-g_\lambda(m)})}{R(h_m)}
   \le C_\lambda 2^{2\lambda g_\lambda(m)}.
 \tag{E4}
$$
If $|a-\mathfrak b(a)|$ is bounded away from zero, every interval $[m,4m]$ with $m$ large contains at least $c_\lambda m$ indices in $\mathcal R_\lambda$. At the smallest maximizing direction $t_*$ in (M2) of 01 the same holds on $[m,2m]$.

At every record (E2) there is $\kappa>0$ independent of the record such that for $1\le h\le H$,
$$
 c(h/H)^{1-\kappa}\le w_h/W\le C(h/H)^\kappa,\qquad
 c(h/H)^{1-\kappa}\le A_h/A\le C(h/H)^\kappa .
 \tag{E5}
$$
For each integer $h\le H$ and displacement $z\ge0$, with $P$ a fixed power,
$$
 a_h(z)\le C A \left(\frac Hh\left(1+\frac{|z-\rho h|}{W}\right)\right)^P .
 \tag{E6}
$$
There are constants $C,c>0$ so that for $|z-\rho H|\le cW$ the sharper bound $a_H(z)\le C A$ follows at once from the record condition. These are statements relative to the chosen record. No uniform relative powers are asserted between two arbitrary earlier heights.

### Proof

We use two inputs at records. For $H$ sufficiently large the derivative bound and mean cost estimate in [26, (NY3)](../26-records/record-cost.md) read
$$
 H\psi_a(x)\le D A
 \quad\Longrightarrow\quad
 |G'(x)-a|\le C_D A/W,\qquad a_H(Hx)\le C_D A \quad(Hx\text{ integral}).
 \tag{E7}
$$
Here $D$ is any fixed positive constant. Also for all $U\ge H$,
$$
 U/H\le C(w_U/W)(A_U/A)^2,\qquad
 w_U/W\ge c (U/H)^{\eta_0}.
 \tag{E8}
$$
Indeed for large records and integer multiples of $H$ the first inequality follows by bounding the sum of residual covariances below by [26, (NY17)](../26-records/smooth.md) and above by [20, (PF16)](../20-profile/exits.md). For arbitrary $U$ use $\lfloor U/H\rfloor H$ and (E1). For bounded $H$ use the first inequality of (E1) at $U$, and bounded costs and widths at $H$. Apply (E1) to obtain the second assertion. All these inputs are uniform with fixed record parameters.

Every height within a fixed factor of a record is a record after increasing $B$ by a fixed factor. This follows from (E1), the comparison of $\Lambda_a$ at widths within a fixed factor by (PF2), and the extension of (E2) to such a multiple of $W$. For $j\in\mathcal R_\lambda$ and $r\le W_j$, the first dyadic height whose width reaches $r$ is $h_l$ for some $l\le j$ and $\bar W_l\le C r$ by (E1) and bounded $W_0$. Then $\Lambda_a(r)=F_l$, and (E3) implies (E2).

For (E4) take $u=m-g_\lambda(m)$. By (E3) applied to the running maximum,
$$
 F_m/F_u\le (\bar W_m/\bar W_u)^\lambda\le C 2^{\lambda g_\lambda(m)}.
$$
Now (E8) with $H=h_u,U=h_p$ and (E1) give
$$
 2^{p-m} \le C_\lambda(W_p/W_m)^{1+2\beta}\,
           2^{2\lambda g_\lambda(m)},
$$
since $W_m/W_u\le C2^{m-u}$ and $F_p/F_m\le C(W_p/W_m)^\beta$. This proves the first bound with room to spare. Taking $U=h_m$ directly in the first part of (E8) at $h_u$ gives the second.

For the count in (E3), each increase of the running maximum of $\log_2(F_j/\bar W_j^\lambda)$ is bounded above by a constant by (E1). By [64, (L1)](../64-lift/proof.md), uniformly when the antidiagonal mean is bounded away from zero in absolute value,
$$
 c\sqrt{W_j}\le F_j\le C\sqrt{W_j}(1+j)^p,\qquad
 c\,2^{j/2}(1+j)^{-p}\le W_j\le C 2^j.
 \tag{E9}
$$
We used $F_j^2 W_j\ge c h_j$ for the second line and allow enlarging $p$. The running maximum up to $m$ is at most $(1/2-\lambda)\log_2\bar W_m+C\log(2+m)$. At $4m$ the single value is at least $(1/2-\lambda)\log_2\bar W_{4m}-C$. Their difference is at least $c_\lambda m$. At $t_*$ use $d>1/3$ and $W_m\le C2^{2m/3}(1+m)^p$ from (L7) of 64 to use $2m$ as the upper index instead. Each positive increase occurs at an index of (E3), giving the count.


To prove (E5) reduce to $H=h_j$, $h=h_m$ using dyadic rounding and the record replacement property. By (E1), (E2) and (PF4),
$$
 F_l\le C F_j (\bar W_l/\bar W_j)^\alpha\qquad(l\le j).
 \tag{E10}
$$
Let $\lambda=\alpha/2$. Again take $u=m-g_\lambda(m)$. Combining $F_m/F_u\le (\bar W_m/\bar W_u)^\lambda$ with (E10) at $u$ and (E1) from $m$ to $j$ gives
$$
 (\bar W_m/\bar W_u)^{\alpha-\lambda}
       \le C(\bar W_j/\bar W_m)^{\beta-\alpha}.
$$
By (E8) at $h_u$, $2^{j-m}\le 2^{j-u}\le C(\bar W_j/\bar W_u)^{1+2\beta}$. These bounds prove $W_m/W_j\le C2^{-\kappa_1(j-m)}$ for some $\kappa_1>0$. The two bounds on the costs in (E5) now follow from (E10) and (E1).

The increase of the running maximum in (E3) in base-two logarithms from $m$ to $j$ is at least
$$
 (\alpha-\lambda)\log_2(\bar W_j/\bar W_m)-C\ge c(j-m)-C .
 \tag{E11}
$$
Indeed (E10) bounds all entries through $m$, and we test the entry at $j$. Thus $[m,j]$ contains at least $c(j-m)-C$ indices of $\mathcal R_\lambda$. At each such index $l$ with $h_l$ sufficiently large, (E7) with $D=2$ implies
$$
 \ell_a(2s(h_l))\ge (1+c')\ell_a(s(h_l)).
 \tag{E12}
$$
In fact, going from level $s(h_l)$ to level $2s(h_l)$ costs at least $c W_l/h_l$ in length even on each side separately, by the derivative bound, and the original interval has length at most $C W_l/h_l$. The endpoints are interior by the uniform gap at the axes. By (E1), $s(h_{l'})/s(h_l)\le C2^{-\eta(l'-l)}$ for $l'\ge l$. After deleting a bounded number of end indices, and retaining a fixed positive fraction at sufficiently large fixed spacing, the intervals $[s(h_l),2s(h_l)]$ in (E12) are disjoint and between $s(h_j)$ and $s(h_m)$. For large $j-m$ we can thus multiply these gains. For bounded $j-m$ use (E1). This yields
$$
 R(h_j)/R(h_m)\le C 2^{-\kappa_2(j-m)}
$$
for some $\kappa_2>0$ by the length comparison in (E1), proving (E5).

We detail a choice of earlier record used in (E6). Given $L\ge2$ there exists $l\in\mathcal R_{\alpha/2}$ with
$$
 h_l\ge c H L^{-P_0},\qquad h_l\le H/L,\qquad R(h_l)\ge L R(H)
 \tag{E13}
$$
provided $H\ge C L^{P_0}$, with fixed powers and constants. First take $H=h_j$. By (E5), the last two bounds hold as soon as $j-l\ge C_1\log_2 L$. Apply (E11) with $m=j-\lceil C_2\log_2 L\rceil$ for $C_2$ sufficiently large, so at least one of the indices there has $j-l\ge C_1\log_2 L$. This proves (E13) after enlarging $P_0$ and the lower threshold for $H$. For nondyadic $H$ use the preceding dyadic record with enlarged constant and replace $L$ by a fixed multiple.

Every sufficiently large record $H$ has
$$
 |x-\rho|\le c W/H\quad\Longrightarrow\quad H\psi_a(x)\le A .
 \tag{E14}
$$
Indeed each first crossing of level $s(H)$ in either direction has distance at least $c W/H$ from $\rho$ by (E7). This also proves the sharper mean cost assertion using (E7).

In (E6) put $L=C_3 (H/h)(1+|z-\rho h|/W)$ with $C_3\ge2$ large and fixed. When $H\ge C L^{P_0}$ use (E13), increasing $C$ to make $h_l$ sufficiently large. Partition the $h$ rows into $\lfloor h/h_l\rfloor$ consecutive slabs of heights $v\in[h_l,2h_l]$. At each cumulative height $y$ use column $\lfloor yz/h\rfloor$. The displacement in a slab differs from $\rho v$ by at most $1+v|z-\rho h|/h$. By (E13) this is at most $1+v R(h_l)/C_3$. Since $v$ is within a fixed factor of a record in $\mathcal R_{\alpha/2}$, (E14), (E1) and (E7) apply with uniform constants. Thus the mean cost of each piece is at most $C A_v\le C' A$ for sufficiently large $C_3$ and $h_l$. Concatenating gives (E6) since there are at most $C L^{P_0}$ pieces. Otherwise $H\le C L^{P_0}$, $z\le C H L$, and simply using nonnegative weights bounds the mean cost by $C(h+z)$, proving (E6) in this case as $A\ge1/4$. This completes the proof.

