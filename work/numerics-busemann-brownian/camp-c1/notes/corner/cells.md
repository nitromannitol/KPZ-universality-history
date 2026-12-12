# One threshold for two opposite signs

Use the uniform law at the selected direction, the notation of [the stopped formula](../diffusivity/stop.md) and [the marked score](marked.md). For $s>K\ge1$ take two histories sharing the weights on levels of coordinate sum strictly below $s$, with independent continuations including level $s$. Write
$$
 z(i,j)=B_a^1(ie_1,je_1)-B_a^2(ie_1,je_1),\qquad
 D_K(s)=\max_{1\le m,n\le K}[z(-m,0)z(0,n)]^- ,
$$
and put $p_T$ equal to the probability of noncoalescence by step $T$ from two adjacent antidiagonal sites at horizontal mean $a$. Write $\Lambda=\Lambda_a$ as in [20](../../results/20-profile/proof.md) and $R_T=\lceil 1/p_T\rceil$.

**Theorem 11. Author proof pending check.** There are $\eta>0$, $C,B<\infty$ such that for $T>K$,
$$
 \frac1T\sum_{s=T}^{2T-1}\mathbb E D_K(s)
 \ \le\
 C \,\frac{K^{2-\eta}\Lambda(K)^3}{T}\,
       p_T\Lambda(R_T)\log^B(2T).
 \tag{CS46}
$$
The same bound holds for $2\mathbb E\max_{m,n\le K}\int_{\mathbb R^2} C_s(\theta,\tau;m,n)^-\,d\theta\,d\tau$ in place of $\mathbb E D_K(s)$, with $C_s$ the conditional covariance of the threshold indicators in (ST1). In particular there is a **single deterministic cut** $s\in[T,2T)$ at which for every $m,n\le K$ the covariance in (B4) is at least the corresponding predictor covariance given $\mathcal H_s$ minus the right side of (CS46).

For illustration, the upper bound $\mathbb E|S(0,n)|\le C_0\sqrt n$ at this mean alone would give constants $C,\epsilon>0$ such that the right side of (CS46) is bounded by
$$
 C K^{7/2-\epsilon} T^{-5/4-\epsilon}.
 \tag{CS47}
$$
One could then take $T=\lceil K^{13/5}\rceil$ at large $K$ to make the cost $O(K^{1/4-\epsilon})$ at that cut. The estimate (CS46) itself does not use this upper bound or (DT1).

The sign determines an ordering of three terminals. Between the two differences a single common threshold is enough to retain that order under a competing terminal profile. We use a cell of terminal sites instead of a single site. The number of its translates and the probability that any site in the cell is used lead to the factor $p_T\Lambda(R_T)$.

## A common slab and a terminal cell

**Step 1. Heights and order, author proof.** Translate level $s$ to level zero by moving down $s$ rows. Work simultaneously at all $s$ in the window using one pair of copies sharing levels strictly below zero. Let $h^j(x)=B_a^j(x,0)$ and $Z(x)=h^1(x)-h^2(x)$. For the terminal site $w_i=(i,-i)$ put $Z_i=Z(w_i)$. For $s\in[T,2T)$ the three horizontal starts are
$$
 A=(-m,-s),\qquad O=(0,-s),\qquad C=(n,-s).
$$
At a peak, meaning $Z(O)>\max(Z(A),Z(C))$, write $j$ for the terminal index at level zero used by the first path from $O$ and $l,h$ for those used by the second paths from $A,C$ respectively. Then
$$
 l<j<h,\qquad Z_j\ge Z(O),\qquad
 Z_l\le Z(A),\quad Z_h\le Z(C).
 \tag{CS48}
$$
For the first assertion the second path from $A$ cannot meet the first from $O$ by the terminal level. Otherwise comparing their common-weight prefixes to the meeting point $x$ gives $Z(A)\ge Z(x)\ge Z(O)$. The same holds for the path from $C$. Disjointness and order of the starts on their common row give the strict ordering, including when a path first reaches the level of another start. The other inequalities just compare the two scores along an optimizing path for one copy.

At every real threshold
$$
 \max(Z(A),Z(C))<u<Z(O),
 \tag{CS49}
$$
the maximum $H^u(x)=\max(h^1(x),h^2(x)+u)$ selects the first copy at $O$ and the second at both exterior starts. This maximum is the propagation of its own terminal profile by the common recursion. In particular it uses the same three terminal indices as above. Put $r$ equal to the largest power of two at most $\min(j-l,h-j)$. Then $1\le r\le 2T$ since all three terminal indices are in $[-K,2T]$ and the outer span is less than $4T$. Each of the $r$ consecutive cells of length $r$ containing $j$, that is, each integer interval $[c,c+r)$ with $j-r+1\le c\le j$, excludes $l,h$.

For such a cell let $A_t^{c,r,u}$ be the set of indices $i$ where $H^u$ at $(i,-t-i)$ has its maximizing terminal in the cell. Write $N_t^{c,r,u}=|A_t^{c,r,u}|$. These are finite intervals and their sizes increase by at most one at each depth step since every lower winner inherits membership from a winning successor. The combined optimizer is unique for almost every environment and almost every $u$, by the two individual uniqueness assertions and Lebesgue measure in $u$. In the case just described $0\in A_s^{c,r,u}$ and $-m,n\notin A_s^{c,r,u}$. Indeed the site $(-m,-s+m)$ lies weakly to the left of the path from $A$ there, and the path from $(n,-s-n)$ is weakly to the right of $C$ on its level. Order with coalescence for this same combined profile gives the exclusions. Thus
$$
 0\in A_s^{c,r,u},\qquad 1\le N_s^{c,r,u}\le 2K-1.
 \tag{CS50}
$$

**Step 2. The range of the threshold, author proof.** Except on probability $C T^{-40}$ the following inequalities hold simultaneously for all the starts and cells above, for a fixed finite $B_1$ and large constant $C_1$,
$$
 \begin{aligned}
 |Z(O)-Z(A)|+|Z(O)-Z(C)|
     &\le C_1 \Lambda(K)\log^{B_1}(2T),\\
 |u-Z_c|&\le C_1 \Lambda(r)\log^{B_1}(2T)
          \quad\text{whenever (CS48), (CS49) hold}.
 \end{aligned}
 \tag{CS51}
$$
For the first bound use (PF2) at every length $\le K$, its scale comparability up to $K$, and a union bound over the polynomially many points. For the second bound, by (CS48)–(CS49) we have $u<Z_j$ and $u>Z_l,Z_h$. Use the nearer of $l,h$ to $j$, at distance less than $2r$. Its distance to $c$ is at most $3r$ and that of $j$ to $c$ is at most $r$. Thus the second bound follows from the simultaneous bound on the relevant differences on level zero. Each such difference is the difference of two centered antidiagonal sums. Use (PF2) and the proof of (CS22) at the vertical leg, as in Step 2 of [the marked proof](marked.md), with a union bound over all required pairs of indices in $[-4T,4T]$. These same estimates for the first line in every fixed norm, followed by Cauchy–Schwarz, make the contribution of the exceptional event to $\mathbb E D_K(s)$ at most $C T^{-12}$.

At a peak the adverse product is the product of the two positive drops from $Z(O)$. The smaller drop equals the length of the interval (CS49). Upper bound the other by the first line of (CS51). Each $u$ in that interval gives the $r$ valid cell choices above satisfying (CS50). Put $L_r=C_1\Lambda(r)\log^{B_1}(2T)$ and integrate over the deterministic range for $\alpha=u-Z_c$. The same argument on interchanging the two copies controls a trough. The resulting inequality, with the maximum over $(m,n)$ on the left, is
$$
 \begin{aligned}
 \mathbb E D_K(s)\ \le\ & C T^{-12} +2 L_K
   \sum_{\substack{r\le 2T\\ r\text{ dyadic}}}
   \frac1r\int_{-L_r}^{L_r}\sum_{c\in\mathbb Z}
   \mathbb P\{0\in A_s^{c,r,\alpha+Z_c},\
                   N_s^{c,r,\alpha+Z_c}\le 2K-1\}\,d\alpha .
 \end{aligned}
 \tag{CS52}
$$
There is no summation over block lengths. One can take a pair attaining the maximum and use all the witnesses for it. For each fixed cell and each environment the shift $u=\alpha+Z_c$ preserves Lebesgue measure.

## Counting visits at a cell

**Step 3. Translation, author proof.** Translating $w_c$ to zero changes each $h^j$ by subtracting $h^j(w_c)$. Therefore the shift $\alpha+Z_c$ becomes exactly $\alpha$ in the translated formula for $H$ up to a common additive constant. The joint law is invariant under this translation. Write $N_t=N_t^{0,r,\alpha}$ in this step. The sum over $c$ in (CS52) equals
$$
 \mathbb E[N_s\mathbf1_{\{1\le N_s\le 2K-1\}}]
 \le 2K\,\mathbb P(1\le N_s\le 2K-1).
 \tag{CS53}
$$
For each fixed $\alpha$ except possibly a null set one has
$$
 \mathbb P(N_T>0)\le\min(1,2r p_T).
 \tag{CS54}
$$
Indeed a winning ray in the combined profile uses the ray of one of the two labels at that start. The probability that any given terminal is used by one such label from level $-T$ is $p_T$ by the single-field count of 11. Take the union over both copies and all cell sites.

**Step 4. The cost of visits, author proof.** Uniformly for the deterministic cells and almost every fixed $\alpha$,
$$
 \sum_{s=T}^{2T-1}\mathbb P(1\le N_s\le k)
 \le C k^{1-\eta}\Lambda(k)^2\log^{B_2}(2T)
                    \mathbb P(N_T>0)+O(T^{-18})
 \qquad(1\le k\le 2K).
 \tag{CS55}
$$
Here is the verification of the modifications to (CS35). The set now lies in $[-s,r-1]$. The level data up to but excluding the freshly tested depth determine this set, and an optimizing path through a member remains in the corresponding earlier sets. On increasing the weight at a tested site in the set, every path through the site can only transfer an optimizer to the target cell. While the size is at most $k$, each reference $k$ sites left of an existing center remains outside, with unchanged height. This proves the monotonicity for (CS31). At a visit the derivative at an unclipped maximizing center counts its path exactly as there, since clipping and the left reference are the same. On a finite range of levels the possible tie points on a scored slice can be omitted, by individual uniqueness, the Lebesgue threshold, and Fubini. The absolute centered gap is bounded by the larger of the two absolute individual centered gaps since $\alpha$ cancels in the difference in its own copy. The first good event in Step 2 of the marked proof applies uniformly on the enlarged region $[-2T,2T]$ by the same union bound.

For the path event, mark a site if the finite mark of that proof holds in either field. The count in every thin interval is still bounded by twice the stated count outside the union of the two exceptional events. Each winning path on a full window follows one of the two stationary rays starting at its deepest vertex. Hence the lower bound for the weighted mark sum in every window follows by imposing that event in both fields. The marks are predictable, and the common fresh uniforms at the tested levels have the same conditional law. The proof for small $k$ is unchanged. Consequently (CS32) holds with a doubled cap if necessary. All remaining steps (CS33)–(CS35) then apply verbatim with these constants. This proves (CS55).

**Step 5. Summation, author proof.** Insert (CS53)–(CS55) into the average of (CS52), with $k=2K-1$. The leading bound is
$$
 C\frac{K^{2-\eta}\Lambda(K)^3}{T}\log^B(2T)
 \sum_{\substack{r\le2T\\r\text{ dyadic}}}
       \Lambda(r)\min(p_T,r^{-1}).
$$
For $r\le R_T$ bound each summand by $C\Lambda(R_T)p_T$ by (PF2). For $r>R_T$ bound their sum by the same quantity using the upper ratio exponent $\beta<1$ there. Absorb the extra logarithm into $B$. The additive errors are smaller since $p_T\ge1/(T+1)$ and $\Lambda\ge1/4$ and all cell sizes are at most $2T$. This gives (CS46). The conditional threshold and predictor claims follow by [the proof of (DT4)](diagonal.md), applying the two-copy sign representation for each cut and then taking a cut at most the average.

Under the stated upper first moment hypothesis (PF14) gives $\Lambda(n)\le C\sqrt n$ at every length. The proof of (CS30) then works with $1/2$ in the numerical estimate in (CS36), giving $p_T\le C T^{-1/2-\theta}$ for some $\theta>0$. Substitution and absorption of logarithms give (CS47).

**First gap.** For a fixed cut, (CS52)–(CS54) also give a bound without the saving $K^{1-\eta}\Lambda(K)^2/T$ from (CS55). The stronger conclusion uses an average over the cut. Neither conclusion controls the adverse predictor covariance before that cut. The exact all-length inequality (B4) remains open.

