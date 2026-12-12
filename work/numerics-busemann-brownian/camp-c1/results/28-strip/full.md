# The full strip and a horizontal-vertical covariance

Use the notation of [Theorem 2](separation.md). Let $H_m^-=B(-me_1,0)$ denote the full left block and put
$$
 C(m,n)=\operatorname{Cov}(H_m^-,H_n),\qquad
 l_m=\lfloor m/\rho\rfloor,\qquad
 K(m,n)=\operatorname{Cov}(V_{l_m},H_n).
$$
Write $w(h)=w_h$ for $h\ge1$, $w(0)=1$.

**Theorem 3. Author claim.** For some constants $C_0,B<\infty$ and all integers $D,m\ge1$,
$$
 \sum_{\substack{i\ge0\\ D\le m+i<2D}}
       |\operatorname{Cov}(X_i,H_m^-+V_{l_m})|
 \le C_0 w(l_m)\log^B(2D)\,\Lambda(D)^2/D .
 \tag{WE11}
$$
If $E|H_n-an|\le M\sqrt n$ for all $n$, then $w(h)\le C_M(1+h)^{2/3}$ and
$$
 |C(m,n)+K(m,n)|\le C_M w(l_m)\log^{B+1}(2m+2n).
 \tag{WE12}
$$
Here and below the constants can depend on the direction. There is no assumption on the powers of $\Lambda$ in (WE11).

The proof of [Theorem 2](separation.md) used only a small number of the last vertical edges for a cutoff strictly below the characteristic. At the characteristic, the exact cocycle sum is an increment with endpoints at transverse distance $O(1)$ from each other. To estimate both its change and its spatial separation we can work directly in horizontal rows. The width $w(l_m)$ enters as the number of horizontal edges tested at the earlier of two upper rows.

## Proof

**Step 1. The predictor of a characteristic increment.** Assume $m<2D$, since otherwise the sum is empty. Write $l=l_m$, and for an integer $k$ set
$$
 Y_k=B((k-m,0),(k,l))-am-bl .
$$
Its second and fourth norms are bounded by $C(1+D)$ by the unit moments. Use $T=m(r,a)$ as in Step 2 of Theorem 2 with $r=\lfloor D/\log^{B_1}(2D)\rfloor$. For sufficiently large $D$, $T>2(l+1)$ since $l\le 2D/\rho$ and $w_h\le C(h^3\log(2h))^{1/4}$. Write $W=w_T$, $A=A_T$, so $W\asymp r$, $A\le C\Lambda(D)$, $w_{T-l}\asymp W$, $A_{T-l}\le C A$. For $K_0=[0,\lfloor D/16\rfloor]$ in integer coordinates we claim
$$
 \left\|\sum_{k\in K_0}|U_T Y_k|\right\|_2
 \le C w(l)\log^{B_2}(2D)(D/W) A .
 \tag{WE13}
$$

As in (WE9), replace all rows starting with $T$ by independent ones. Since the primed observations have conditional mean zero given the original upper field, we can bound the same sum of absolute changes. Suppose $l\ge1$. For each start $(k-m,0)$ in both environments the first entrance to row $l$ has column within
$$
 R=\lceil C_1 w(l)\log^{B_2}(2D)\rceil
$$
of $k$, except on total probability $C D^{-60}$, by [(PF16)](../20-profile/exits.md) and $0\le m-\rho l<\rho$. Take $B_2$ sufficiently large. For $l=0$ the start already lies within this distance upon taking $C_1>\rho+1$. For large $D$ we have $R\le D$ uniformly. On success use the two maximizing paths as candidates in each other's field up to row $l$. The lower scores agree on each candidate. The top score from its entrance to $(k,l)$ has change bounded by the sum of the absolute changes in the horizontal increments on row $l$ over $[k-R,k+R]$. For $l=0$ use additivity alone. Thus on success
$$
 \sum_{k\in K_0}|Y_k-Y'_k|
 \le (2R+1)\sum_{j\in K_0+[-R,R]}|I_{j,l}-I'_{j,l}|.
$$
The second norm of the last sum is at most $C (D/W)A$ by [(VC3)](../../checks/r24/variation.md) at height $T-l$ above row $l$ and interval covering. On failure apply Hölder with the fourth moments of the $Y$ variables, losing at most $C D^2 D^{-15}$ in second norm. This proves (WE13).

**Step 2. Separation.** With $I=\{k+i:k\in K_0,\ i\ge0,\ D\le m+i<2D\}$, the transverse coordinates for the starting and ending sites in the $Y$ family are $k-m$ and $k-\rho l$. Both are separated by at least $D/2$ from all tested horizontal sites $j,j+1$, $j\in I$, once $D$ is large. Indeed $j-(k-m)\ge D-|K_0|$, and $m-\rho l<\rho$. Below row $T$ retain disjoint regions within transverse distance $D/10$ of these respective families, replacing other sites independently for each family as in (WE10). For $Y_k$ use the representation as a difference of two scores to a common anchor on row $T$, one from each endpoint. The confinement estimate (PF16) from their own initial rows guarantees simultaneous agreement of all observations outside probability $C D^{-60}$ for sufficiently large $B_1$. The two replaced families are independent given the original upper rows and have unchanged conditional marginals. Fourth moments and Cauchy–Schwarz now give
$$
 |\operatorname{Cov}(X_j,Y_k)-E[U_T X_j\,U_T Y_k]|
 \le C D^{-20}.
$$
Sum over $I\times K_0$, apply the first estimate of (WE9) and (WE13), then divide by $|K_0|$ as in Theorem 2. Since $Y_0=H_m^-+V_l-am-bl$, this gives (WE11). Bounded values of $D$ follow by increasing the constant.

**Step 3. The square-root case.** By [(PF14)](../20-profile/proof.md), the assumed upper bound on the first moment gives $\Lambda(D)\le C\sqrt D$. Thus $A_h\le C\sqrt{w_h}$ by (PF4) at $n=w_h$, as detailed below. By [(AT4)](../15-all-lengths/proof.md) this gives $w_h\le C\sqrt{hA_h}\le C\sqrt h\,w_h^{1/4}$. Summing (WE11) over the dyadic ranges through $m+n$ proves (WE12).

For clarity, $A_h\asymp\Lambda(w_h)$ follows by comparing $h$ to the first dyadic height with width at least $w_h$. The width there is at most $Cw_h$, and [(TU1)](../19-tilts/basic.md) and [(TU21)](../19-tilts/proof.md) give comparability of the costs regardless of the order of the two heights. $\square$
