# Three paths and the old prices from a single free arm

Assume **(UM1)** as in [224](../224-two-arm-count/proof.md), on the same open set of labels and for the same weight class. Use its band (PF1) with fixed $g,b$ and retained range (PF2), exact shear and sufficiently small $\chi$ as in [222](../222-paired-lower/proof.md). Use the ordinary experiment only. Set $D=2^L$ as in 223, with $\epsilon$ fixed small there, and use the free-level condition in 224 §2. Increase the fixed $C_*$ in (PW1) to exceed $C_1+10$ for (PW3), which is independent of this enlargement. At a given level $j$ write $T=T_j$, $W=W_j$, $A=A_j$. Use $O$ for the meeting and write
$$
              s=t-t_O,\qquad y=i-i_O-vs,\qquad v=v(d).
$$
The old selected paths share their whole past up to $O$. They then have two arms to $F,G$, stations $0,k$ at time zero. The paths use the lower maximizing parent at ties, hence are leftmost geodesics on all fixed-endpoint portions. We take the initial pin before all the levels considered. For fixed $D$, all the durations used about $O$ below are available at large $k$ by (PF2) and the gap $bN$.

**Theorem.** Fix an arbitrarily small $\eta>0$. For sufficiently large fixed $D$, except on probability $O(k^{-c})$, at every free level of the retained ordinary meeting apart from at most $\eta N$ levels, all three paths on $|s|\le 10T$ satisfy
$$
                             |y|\le B_0 W .                    \tag{FG1}
$$
Here $B_0$ is fixed and independent of a further window radius. For any fixed $B\ge B_0+10$ we can require also
$$
               \omega_p\le K_B A\qquad
                (|s_p|\le 3T,\ |y_p|\le B W).                 \tag{FG2}
$$
The following ordinary price bounds hold there. Use cell coordinates $s_c=t-t_c$, $X=(i-vt-y_c)/W$, with $y_c=i_c-vt_c$. Let $p_-$ be the selected common site on $s_c=-4T$, $q_Y$ the selected site for terminal $Y$ on $s_c=4T$. Write $Z(p)$ for stationary height centered by the plane with a common pin, $p_*=Z(p_-)$, and $E(p,Y)$ for the best centered continuation charging arrivals. Put
$$
       P(p)=(Z(p)-p_*)/A,\qquad
              R_Y(p)=(E(p,Y)+p_*-Z(Y))/A .
$$
Then, for $|s_c|\le 2T$, $|X|\le B-2$,
$$
 \begin{split}
         -K_B-\omega_p^-/A\le P(p)\le K_B,\qquad
                  |R_Y(p)|\le K_B \quad(Y=F,G).              \tag{FG3}
 \end{split}
$$
For $s_c=\pm 2T$ the $\omega_p^-/A$ can be absorbed into the constant. All constants can be enlarged for finitely many fixed windows. In particular a positive fraction of the full band can be required to satisfy (FG1)–(FG3) by 224, choosing $\eta$ small. The result gives necessary old-array tests, without any assertion about a new successful source.

## 1. Choices of the two lengths

Take a small $\tau>0$ and set
$$
                    D'=2^{\lceil(1+\tau)L\rceil}.
$$
Use [225](../225-capped-pieces/proof.md) at length factor $D'$ first with $\epsilon$ as in 223, then with $\epsilon'=\tau/8$. We can and do take $\tau$ sufficiently small that
$$
         \tau<\min(\epsilon,\xi/8,\rho_1/4,1/16),
$$
where $\rho_1$ is the exponent in (TU2) for the first use. As proved there it may be taken to be any sufficiently small fixed multiple of $\epsilon\xi$ independently of the finite list of tilts and the region constant. The upper caps will be $(D')^{1-\epsilon}A$ and $(D')^{1-\epsilon'}A$. We will decrease $\tau$ further in §2 before choosing $L$.

Here are the two types of straight trial lines. In the signed coordinate $\sigma y$, $\sigma=\pm1$, they are
$$
 \begin{array}{lll}
  D W-q_1 s, & -2D'T\le s\le D T, &
               q_1=\sigma(v-v(d+\sigma a_1/A)),\\[2pt]
  D'W+q_2 s,& -D'T\le s\le2D'T, &
               q_2=\sigma(v(d-\sigma a_2/A)-v).
 \end{array}                                                  \tag{FG4}
$$
Here $a_1,a_2$ are large fixed constants. In units $W/T$, each speed has a finite upper bound and a lower bound tending to infinity with its chosen constant. This follows from (UM2) in 139, since each side has a fixed fraction of the spread at the full radius by comparing at its midpoint. Choose $a_1$ so $q_1 T/W\ge 4(C_1+4)$ with $C_1$ of (PW3), allowing a fixed increase of $C_1$ by two for conversion to the actual origin. Then take $B_1\ge 10(1+\sup q_1 T/W)$. Choose $a_2$ so $q_2 T/W\ge 10 B_1$ and $B_2'\ge10(1+\sup q_2 T/W)$. All these are fixed before $D$.

Use (TU2) with the tilts for the first line and $a=0$ at the first cap, the tilts for the second line and $a=0$ at the second cap. Take the fixed region constant sufficiently large to include both lines with an extra $5D' W$ on each side, and $|s|\le3D'T,\ |y|\le 10(B_1+B_2'+C_1+10)D'W$. Use the latter larger region in what follows, increasing its fixed constant if needed. In either use write $w,F',M$ for the quantities $w,F,M$ in 225 (here $F$ denotes a terminal). In particular
$$
  M=D' W/w,\qquad M F'=D' A\sqrt{W/w},\qquad
            c(D')^{1-z/2}A\le M F'\le C D'A                   \tag{FG5}
$$
with $z=\epsilon/8$ or $\epsilon'/8$. The failure allowance in (TU2) is as small a fixed fraction of $N$ as desired with any prescribed power after summing over the polynomially many possible vertices in (PF2).

## 2. Additional simultaneous tests

The following tests lose in total at most any prescribed small fraction of $N$ on the band, at probability cost $O(k^{-c})$, in addition to (TU2). The choice of $\tau$ may depend on that fraction.

**Outer weights.** Outside the core
$$
                       |s|\le D T/4,\quad |y|\le D W ,
$$
but inside the larger region of §1, impose $\omega\le D^{1-\epsilon}A$. At a deterministic $O,j$ failure has probability at most
$$
            C (D')^2 D^{-(1-\epsilon)(4+\alpha)}
                         \le C D^{-c_5}
$$
by (PP1), with $c_5>0$ fixed independently of small $\tau$. For the same $O$ the tested regions are disjoint in each residue class of levels modulo $J=\lceil C_5(1+\tau L)\rceil$. Indeed by (G2) and the time ratio, the smaller entire region then fits strictly in the larger core, with $C_5$ depending just on the fixed geometric constants and the scale powers. At any prescribed loss $\eta_1 N$ use exponential Markov within each class with parameter $c_5(\log D)/2$. With $O(N)$ levels the bound is
$$
       J\exp(C N D^{-c_5/2}
                       -c_5(\log D)\eta_1 N/(2J)).
$$
By first choosing $\tau$ sufficiently small and then $D$ large, the resulting power pays for all candidate vertices. In particular the constant $C_5$ is fixed before this smallness requirement. We do not charge the core to these annulus errors.

**Trial scores.** Require for each line of (FG4) a path on its full time interval staying within $D W/8$ for the first or $D' W/8$ for the second, and scoring at least $-C A_{h_*}(e)$ at its own tilt $e$, with $h_*$ the line duration. Require all its weights at most $D^{1-\epsilon}A$. Indeed the tilted width $w_*=W_{h_*}(e)$ is at most $C (D')^{1-\xi} W$ by (TU1) and its scale argument. Translated parallel tubes of radius $B_* w_*$ can be placed disjointly in the allowed range in number at least $cD^{\xi/2}$ for large $D$, by $\tau<\xi/8$. Use the two rounded endpoints of each translate and (CL1) in [146](../146-confined-lower/proof.md), taking the lower constant sufficiently large. The probability of one tube success is at least $1/2$, since the added exclusion of high weights costs at most the same one-region upper bound as for the outer weights. The event of no success for a line has probability at most $C e^{-cD^{\xi/2}}$. The tubes use only a space-time annulus between sizes $cD$ and $C D'$ in level units. In fact the intercept and the upper bound on $q_i T/W$ give separation in space for $|s|\le cD T$, and later or earlier sites already have time separation. The preceding residue argument with enlarged fixed $C_5$ thus pays for these tests. The trials need not be geodesics.

**Lower links.** In addition to (PL11) of 222 for each fixed window needed for (FG3), require connections between any two stations of
$$
          |s|\le D T,\qquad |y|\le C_6 D W
$$
separated by time in $[D T/2,2D T]$ with centered scores omitting the two endpoints and adding the last penalty of (PL11) at least
$$
                              - C D^{1+\tau/8} A .             \tag{FG6}
$$
Here $C_6$ can be any fixed constant, taken larger than $4(B_1+C_1+10)$. The constant $C$ in (FG6) is independent of $D$.

We verify the growth in $D$ from the proof of 222. Use the true vertex as center for the band tests and split a connection into the two short end pieces reaching the $n_0$ grid and dyadic blocks inside the time annuli there. Further subdivide to block length at most $\lambda T$ for sufficiently small fixed $\lambda$ **independent of $D$**. Indeed the transverse distance for linear interpolation over any length $u$ is at most $C_{6}'(u/T) W+4$ including rounding, by the minimum length of the connection. Thus the same choices of join stations and lower windows work. There are at most $C D$ pieces of any given length. For a length $2^l$ in annulus $p$ the threshold argument of 222 uses
$$
  Z_0\,2^{\alpha'|j-p|}(1+p-l+\log(2+|h_{\rm grid}|))^P
$$
with $0<\alpha'<\min(\xi/4,\tau/32)$ chosen here. The grid indices are at most $C D W/W_l+2$, and $l\le p\le j+L+2$. Therefore the loss on summing the costs in units of $A$ is bounded by
$$
  C Z_0 D^{1+\alpha'}\sum_{l\le j}2^{-(\xi/2-\alpha')(j-l)}
                            (L+1+j-l)^P\le C' D^{1+\tau/8}.
$$
The two end pieces cost $o(1)$ in these units for fixed $D$. In the proof of 222, $Z_0$ can be fixed independently of $D$. The probability bound summed over all grid indices and all subblocks is unchanged. The number of independent groups is at most $C N$ with an absolute $C$ for large $k$ after fixing $D$, and the enlarged regions fit the large deterministic pair test of 222. The range of test durations in that proof still suffices since $D T=o(t_*)$ for fixed $D$. This proves the required assertion about (FG6), including the band frequency. We use the tests of 222 for additional bounded windows and time intervals independently of this quantitative choice.

Finally require that the weights in the indicated windows at $s=D T$ and at $s_c=\pm 2T,4T$ are at least $-k^{1/3}$, enlarging the fixed windows if necessary for endpoints. For each possible $O$ each family of these cuts lies at distances comparable to $T_j$ up to a fixed multiplier, with disjoint layers within boundedly many residue classes. Failure per cut is at most $C_D k^{1-r/3}=o(1)$ for fixed windows by $W\le k$. Summation over subsets pays for all the proposed vertices. Here $k^{1/3}=o(A)$ uniformly by $A\ge k^{(1-g)/2}$ up to a constant.

## 3. Bounding the shared past

Fix a free level having all the tests above and the path test of 223 at the cell, with the latter exceptions paid for as in 224 §2. Let $\pi$ be the shared past followed by a free arm. On $0\le s\le D T$ this arm stays within $C_1 D W$ by (PW3) with the accounted reference shift. Throughout this portion all arrivals after $O$ have weight at most $D^{1-\epsilon}A$ by (PW1) and freedom, using $P=D$. Earlier sites in the core have the same bound by the other part of freedom, including $O$. Outside the core use the outer weights test.

We claim
$$
         |y(\pi(s))|\le B_1 (D+|s|/T)W
                             \qquad(-D'T\le s\le0).         \tag{FG7}
$$
If not, take the first absolute violation going into the past and take $\sigma$ so it is above the first line of (FG4) in signed coordinates. It lies strictly above the trial path there. At zero $\pi$ is strictly below the trial and at $D T$ strictly above it, by the speed bounds. Thus there is a meeting with the trial on each side of zero, the first one no earlier than the violation. Splice $\pi$ between those meetings into the trial. The score at the tilt is at least the trial score, because the segment of $\pi$ is maximizing between the meetings. The spliced path is inside the large region by the first violation rule (one step of overshoot suffices), the free-arm confinement and the trial bounds. It has no weight above the first cap. Its diameter at the tilted velocity is at least $D W/2$ by the trial's initial endpoint and the visit to $O$. Thus (TU2) and (FG5) give upper bound
$$
        F' M\big((D')^{-\rho_1}- cD/(2D')\big)
                              \le -c' F'M D/D'.
$$
The negative term dominates by $\tau<\rho_1/4$. Its magnitude divided by $A$ is at least $cD(D')^{-z/2}$ with $z=\epsilon/8$, exceeding $C A_{h_*}(e)/A\le C' (D')^{(1-\xi)/2}$ at large $D$. This contradiction proves (FG7).

## 4. A bound on the unseen weights and on the other arm

Let $p,q$ be the selected stations on $\pi$ at $s=-D T,D T$ respectively. By (FG7) and (PW3) they are in (FG6). The entire selected portion between them has weights under the first cap. Its centered score at $d$ is at most
$$
                       C (D')^{1-\rho_1} A\le C D A
$$
by (TU2) at zero additional tilt and (FG5). For **any** station $u$ of the core compare with connections $p\to u$ and $u\to q$ from (FG6). Their duration bounds hold and all endpoints fit. Drop the nonpositive final penalties to bound the interior sums from below, then add $\omega_u$ and $\omega_q$. Optimality of $\pi$ and the fixed-cut lower weight at $q$ give
$$
                       \omega_u\le C D^{1+\tau/8} A.
$$
For large $D$ this is below $(D')^{1-\epsilon'}A$ since $(1+\tau)(1-\tau/8)>1+\tau/8$. Together with the outer weights test this bounds **every** weight in the larger region by the second cap. It gives (FG2) immediately for fixed $B$ within that region.

Follow now the shared past by the other arm. We show $|y|\le B_2' D' W$ on $0\le s\le 10T$. Otherwise take the first absolute exit and its sign. At $-D'T$ this path lies strictly above the second trial of (FG4) in the signed coordinate by (FG7) and the choice of $q_2$. At zero it is strictly below, and at the exit strictly above since $D'$ is large. Splice as before between two meetings straddling zero. The portion is in the region by (FG7) and the first exit. Its weights and those of the trial are under the second cap. The resulting tilted diameter is at least $D' W/2$. The upper estimate is now at most $-c F'M$ by (TU2) for this tilt with its own exponent $\rho_2>0$. Again (FG5) contradicts the trial lower bound at large $D$. This proves (FG1) taking $B_0$ sufficiently large.

## 5. Old prices

The location bounds put the selected portions $p_-\to q_Y$ inside the large region. Their scores after centering by $d$ are bounded in absolute value by a fixed multiple of $A$. For the upper bound apply (TU2) with $a=0$ and the second cap (include this tilt in §1). For the lower bound use (PL11) and the fixed-cut lower bound at $q_Y$, with fixed enlargement to include (FG1). Thus $|Z(q_Y)-p_*|\le C A$ and $E(q_Y,Y)=Z(Y)-Z(q_Y)$. To see (FG2) on an arbitrarily large fixed window, apply (PL11) on links from $p_-$ to the tested station and then to $q_F$. The duration on each is at least $T/2$ since the cell-center time differs from the meeting by at most $T/12$ for large $k$. Drop the final penalties on both links and add the two actual endpoint weights as in §4. This gives the claimed bound with a constant depending on the enlarged window.

The link $p_-\to p$ gives $Z(p)\ge p_* -C_B A-\omega_p^-$. The link $p\to q_Y$ gives $E(p,Y)\ge Z(Y)-p_*-C_B A$, so optimality gives the required upper bound on $P(p)$ as well. For the other continuation bound let $r$ be the first child of $p$ on an optimal continuation from $p$ to $Y$. Obtain a lower link $p_-\to r$ **omitting** its weight by (PL11), dropping the penalty. Then add the weight at $r$ and the continuation from there. The resulting score to $Y$ is at least
$$
       p_* - C_B A + E(p,Y)+ d(i_r-i_p)+b(d).
$$
Indeed the continuation from $p$ uses that same weight and subtracts that additional one-step plane. The constant is bounded uniformly on the compact. This proves $R_Y(p)\le K_B$, also when $\omega_p$ is very negative, and proves (FG3). All these applications of the lower links may be included for the specified finite list of fixed windows with a partition of the loss budget. This proves the theorem. $\square$
