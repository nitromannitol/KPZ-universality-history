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

Use (TU2) with the tilts for the first line and $a=0$ at the first cap, the tilts for the second line at the second cap. Take the fixed region constant sufficiently large to include both lines with an extra $5D' W$ on each side, and $|s|\le3D'T,\ |y|\le 10(B_1+B_2'+C_1+10)D'W$. Use the latter larger region in what follows, increasing its fixed constant if needed. In either use write $w,F',M$ for the quantities $w,F,M$ in 225 (here $F$ denotes a terminal). In particular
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
