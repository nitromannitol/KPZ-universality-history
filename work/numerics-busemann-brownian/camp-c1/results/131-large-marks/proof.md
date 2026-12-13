# Two ordered marks at one age

Take i.i.d. real weights with $\mathbb E |W|^r<\infty$, $r>5$. Write $S(t)=\mathbb P(W>t)$, $F=1-S$, $K(a,v)=F(\min(a,v))S(\max(a,v))$. All estimates here are uniform under truncation at $\pm M$, $M\ge1$. We use the two area experiments of [94](../94-rectangles/proof.md) and [126](../126-time/proof.md), with the latter shifted by $s\ge0$ as in [130](../130-three-shifts/proof.md). No shape estimates enter.

Use the arriving recursion $y_j=A_j+W_j$, $A_j=\max(h_{j-1},h_j)$ at the selected layer with ordinary independent arrays $W_j,U_j$. Let $h$ be any real input profile independent of these arrays. Fix $m\ge0$ continuation layers. At the final layer take two maxima on nonempty finite lists with arbitrary real offsets and all stations of the first list strictly left of all stations of the second. We allow the input, continuation layers and lists to be given, requiring just the product law of the two fresh arrays conditionally on these data. At the selected layer put two variable marks at stations $x,x+1$.

* In space the entries of the layer, grouped into $l<x,\ x,\ x+1,\ l>x+1$, are
$$
      A_{l+1}+W_l,\quad A_{x+1}+a,\quad A_{x+1}+v,\quad y_l .
\tag{LM1}
$$
* In time the corresponding entries, after removing the common layer shift, are
$$
     \max(y_l,y_{l+1})+U_l+s,\quad A_{x+1}+a+s+U_x,\quad
     A_{x+1}+v,\quad y_l .
\tag{LM2}
$$
In (LM2) write $p=h_x$, $q=h_{x+1}$, $A=A_{x+1}$, $u=a+s$. The two densities in the mark plane are $K(a,v)$ in space and
$$
 B_s(a,v)={\bf1}_{A+a>y_x}\Big[
      S(\max(a,v))-
      (S(a)-{\bf1}_{A+u\le p})S(A+v-\max(A+u,q))
                         -{\bf1}_{A+u\le p}S(v)\Big]
\tag{LM3}
$$
in time. In particular (LM3) already includes the minus sign in (T13). This is the algebra of (T25) before using the two-point assumption, with $u-s=a$. The unused weight $W_{x+1}$ does not enter (LM2) or (LM3). The finite-step formula of 126 holds with real weights of finite second moment and input differences of finite second moment. Indeed its correction and horizontal-extent calculation at each station is pointwise for finite real weights before averaging the copies. Both dimensions of the polygon are bounded by a fixed sum of absolute local differences and weights, plus $O(s)$, and products of these bounds are integrable. Only finitely many stations can influence any fixed finite list through the continuation. We will not assume a deep-input formula here.

A success means that every maximizing ancestry of the first maximum uses $x$ and every maximizing ancestry of the second uses $x+1$. Write $G$ for the first maximum minus the second. This includes the pair tests by using two singleton lists. Integrate the density restricted to success in $da\,dv$, sum over $x$ and take expectation. We will specify the mark restriction and density in each assertion.

**Theorem 1.** For $R\ge1$ and $R\le\max(|a|,|v|)<2R$ the mass at this age is at most
$$
                    C R^{2-r}.
\tag{LM4}
$$
Use $K$ or $B_s^+$ here. For the latter one may more generally impose $R\le\max(s,|a|,|v|)<2R$, including the portion where both marks have absolute value less than $R$. For $|B_s|$ the first assertion holds when $s\le R/4$. The same estimates with $C R^{1-r}|J|$ hold if success also requires $G$ in a given interval $J$ of length $|J|$. The constants are independent of the number and separation of the stations, the offsets, the continuation, input heights and age.

Consequently for $0\le\beta<r-5$ the sum of the masses in (LM4) over dyadic $R\ge L\ge1$ and all ages $0\le m\le R^{3+\beta}$ is at most
$$
                     C_\beta L^{5+\beta-r}.
\tag{LM5}
$$
With the gap restriction it is at most $C_\beta |J| L^{4+\beta-r}$. The estimates apply also to reflected time experiments by reflection of all lists and reversal of the gap. The corresponding absolute bounds may be multiplied by the supremum norm of any bounded test.

## 1. Counting the simultaneous wins

We first ignore the density. Suppose $|a|,|v|\le 2R$. Choose $b\ge1$ with $\mathbb P(W\ge-b)\ge1/2$, valid also under truncation. For each spatial experiment additionally require $W_x,W_{x+1}\ge-b$, and for a time experiment require just $W_{x+1}\ge-b$. At fixed $x$ these conditions cost a factor at most four in an upper bound on the expected success area, also with a gap restriction. The variables being tested are unused there. Couple all $x$ by using the same full arrays and retain these conditions. Only now fix those arrays as well.

Write $C_i(l)$ for the best continuation score from $l$ to list $i=1,2$, including the list offsets and excluding the selected layer. Use $-\infty$ in the absence of a path. At a success $C_1(x)$ and $C_2(x+1)$ are finite. Let $X,Y$ be the heights of the left and right marks respectively. Then
$$
                    G=X-Y+C_1(x)-C_2(x+1).
\tag{LM6}
$$
At fixed $x$ the range of $G$ has diameter at most $8R$, since only $a-v$ varies.

Consider two successes with $x<x'$, denoting the second experiment by primes. We claim
$$
                         G'\le G\le G'+4R+2b .
\tag{LM7}
$$
For the first inequality the middle stations $x+1\le x'$ can serve both lists. In fact paths from $x+1$ to the right list and from $x'$ to the left one must intersect. Crossing and exchanging tails, or just using the common station if $x'=x+1$, give
$$
                   C_1(x+1)-C_2(x+1)\ge C_1(x')-C_2(x').
$$
The offsets are preserved in the sum. Testing the right mark at the first maximum shows $G\ge C_1(x+1)-C_2(x+1)$. Testing the left mark at the second maximum of the primed experiment shows $G'\le C_1(x')-C_2(x')$. This argument needs no comparison at any inaccessible endpoint.

For the other direction, station $x$ in the primed experiment is an earlier exterior station. In space its height is $A_{x+1}+W_x\ge X-2R-b$. In time its height is at least $A_{x+1}+W_{x+1}+U_x+s\ge X-2R-b$. Thus the first maximum in the primed experiment is at least the first maximum in the original one minus $2R+b$. In the other direction station $x'+1$ in the original experiment carries $A_{x'+1}+W_{x'+1}\ge Y'-2R-b$. This gives the reverse comparison of the second maxima and proves (LM7).

At each $x$ the set of attainable gaps on these successes is contained in a bounded interval, and the intervals obtained by taking infimum and supremum have disjoint interiors by (LM7). Their union has diameter bounded by $(8+2b)R$. Empty sets may be omitted. This argument does not require the interval locations to be deterministic. The finite cones leave only finitely many candidate stations. At fixed $x,a$, (LM6) has slope $-1$ in $v$. Fubini therefore bounds the total Lebesgue area by
$$
                 4R\min\{(8+2b)R,\ |J|\}
\tag{LM8}
$$
if the gap is restricted to $J$, with the second term omitted otherwise. On taking expectations the same estimate with an extra factor four applies before imposing the conditions on the unused weights. In particular there is no factor for the volume of the union of the cones.

## 2. Bounds on the densities

On the first shell of the theorem $K(a,v)\le C R^{-r}$ by considering the larger absolute argument and using the corresponding tail. We detail the estimate for (LM3) where the shift matters. Ignore the common cutoff, and omit boundary lines of zero area.

When $u<0$, either $q=A$ or $p=A$. In the first case the density is $K(a,v)$. In the second it is
$$
           K(a,v)-F(a)\big(S(v)-S(v+\tau)\big),
               \qquad  \tau=\min(-u,p-q)\ge0 .
\tag{LM9}
$$
Indeed $A+u<p$ in the second case. Thus the positive part is bounded by $K(a,v)$, and $|a|\ge s$. To bound the subtraction on the first shell, if $|a|\ge R/2$ use $F(a)$, since $a<0$. Otherwise $|v|\ge R$ and $\tau\le|a|< R/2$. The bracket is bounded by $S(v)$ for $v>0$ and by $F(v+\tau)$ for $v<0$. This gives $C R^{-r}$.

When $u>0$ the density is
$$
              S(\max(a,v))-S(a)S(v-u).
\tag{LM10}
$$
It is at most $K(a,v)$ since $S(v-u)\ge S(v)$, and at most $F(v-u)$ since the first term is at most $S(a)$. These give the bound on its positive part on both shells. In fact if $s\ge R$ but $|a|,|v|<R/4$, then $v-u\le-R/2$. Otherwise on the enlarged shell one absolute argument is at least $R/4$.

For the negative part on the first shell with $s\le R/4$, the density cannot be negative if $v\le a$. If $v>a$, we have $v>a>-s$. Either $a\ge R/4$, in which case the negative part is bounded by $S(a)$, or $|a|<R/4$ and then $v\ge R$, $v-u>R/2$, so use $S(v-u)$. This finishes the absolute estimate.

Multiply (LM8) with its factor four by the density bounds to get (LM4) and the restricted estimate. Summing the resulting bounds over at most $2R^{3+\beta}$ ages, then summing the two convergent geometric series, proves (LM5).

**Remaining problem.** The count in (LM7) is simultaneous at one age. At another age both the continuation scores and the station realizing any given gap may change. No estimate on the number of older ages $m>R^{3+\beta}$ at which that gap can occur follows from the disjointness in (LM7). In particular (LM5) is not a uniform all-age bound.
