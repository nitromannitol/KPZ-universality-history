# A block shift in the spatial order

Use the binary front [S1](../../checks/c2-0411/shift.md) with rates $a,b$ for $p,h$ and shift $S$ by one. Write $F=h_0$, $0<M<L$ and $\alpha=M/L$. For a bounded test $g$ invariant under common height shifts, the analogue of (S6) for displacement $m\ge1$ gives
$$
 E[(F(H)-F(S^{-m}H)-m\alpha)g(H)]
 =-\int_0^\infty E\sum_k a_k
 (A_{k+m}-A_k) B_k\,du ,
 \tag{SF1}
$$
where $k$ runs over the two types of sites, addition preserves type and, with a common clock word $T$ of duration $u$,
$$
 A_j=F(TT_jH)-F(TH),\qquad
 B_j=g(TT_jS^mH)-g(TS^mH).
$$
Indeed differentiate $J(u)=E[(F(TS^mH)-F(TH))g(TS^mH)]$. The first product has derivative zero by stationarity. For the second, subtract the generator acting on the original $H$, which updates the pair $(H,S^mH)$ at $(k+m,k)$, from the simultaneous update at $(k,k)$. The terms with no change in the second factor sum to zero by periodic relabeling at fixed type. This gives $J'(u)$ equal to the integrand on the right without its minus sign. The limit is $m\alpha E g(H)$ by coalescence modulo shifts and the mean increment of a fixed cut $F\circ T$ under spatial translation. The error decays exponentially for each fixed system. The initial value follows by shifting $H$.

For $m=1$, the term $A_k B_k$ vanishes because the two corresponding sites at $H$ are adjacent, and the order of the four profiles gives $A_{k+1}B_k\ge0$ for increasing $g$ in the heights relative to $F$. For larger shifts even the **sum at a fixed state and word** need not be nonnegative.

Take $L=4,M=2$, $m=2$, $g=h_1-h_0$ and prescribe
$$
 (h_{-1},h_0,h_1,h_2,h_3)=(0,0,0,1,2),\qquad
 p_1=1,\quad p_i=h_i\ \text{elsewhere modulo }4.
$$
This is feasible. Let $T$ consist of an opportunity at $p_0$ followed by one at $h_0$. Only the departure at position 1 is enabled in $H$. Performing it increases the terminal height at position zero by one, since the minimum uses $h_1$ with the other entry $h_{-1}+1=1$. Thus $A_{h_1}=1$. At $S^2H$ the only enabled departure is at $-1$. Performing that one increases the height at position zero after the word from one to two by the other entry in the minimum. It leaves the height at position 1 unchanged, so $B_{h_{-1}}=-1$. The integrand before averaging is $-b$. This state has positive stationary mass by irreducibility, which follows by increasing toward a translated target as in (C1). The prescribed word has positive probability at each $u>0$.

Thus (SF1) cannot prove the block sign by a pointwise extension of the adjacent-site proof. This example says nothing against the sign of the expectation, the integrated sign or the infinite-volume block test. It can also be prescribed on a larger ring with other sites sufficiently far away, since both observed functions after this word use only the indicated heights.

