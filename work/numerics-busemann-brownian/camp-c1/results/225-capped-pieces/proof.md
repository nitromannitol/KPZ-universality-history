# Simultaneous upper bounds after capping positive weights at each level

Assume **(UM1)** and the full weight hypotheses on the open set and compact enlargement of [223](../223-path-witnesses/proof.md). Use the same dyadic levels $T_j=2^j$, $A_j^2=W_j$, $v=v(d)$, with $\epsilon>0$ small as there. At a fixed vertex $O=(i_O,t_O)$ put $y=i-i_O-v(t-t_O)$. Fix $C_*\ge2$, $H_0\ge1$ and a finite list of real numbers $a$ (allowing zero). At level $j$ set
$$
   e=d+a/A_j,\quad v_e=v(e),\quad
   d_e(\pi)=\operatorname{diam}_{\pi}(i-v_e t).
$$
This is an unscaled diameter. Take $D=2^L$ sufficiently large and $j$ sufficiently large. We use the region
$$
           |t-t_O|\le C_* D T_j,\qquad |y|\le C_*D W_j
$$
and scores $R_e^{[j]}$ charging arrivals capped above at $H_0 D^{1-\epsilon}A_j$ and subtracting the original plane at $e$. Leave negative weights unchanged. Put
$$
   z=\epsilon/8,\quad h=2^{j+\lfloor zL\rfloor},\quad
   w=W_h(e),\quad F=\sqrt w,\quad M=D W_j/w .
$$
Here $W_h(e)$ on the right denotes the width at duration $h$. For all $a$ we have
$$
   |v_e-v|\le C W_j/T_j,\qquad
   cD^{z\xi}\le w/W_j\le CD^{z(1-\xi)},\qquad
   M\ge cD^{1-z+z\xi} .                                      \tag{TU1}
$$
Indeed (UM2) of [139](../139-one-moment/proof.md) gives the velocity bound and comparability of the times at height $A_j$ at the two labels, by including the label neighborhoods in a fixed enlargement in tilt units. Apply (G2). The same argument gives comparability of widths at $e,d$ at every sufficiently large duration $\le T_j$, since $|e-d|\le |a|/A_u(d)$ there for duration $u$.

**Theorem.** There are $\rho,c>0$ such that for every $\eta,K>0$, taking $D$ sufficiently large, except on probability $C2^{-K(n-m)}$, on all but $\eta(n-m)$ levels $m\le j<n$ we have
$$
        R_e^{[j]}(\pi)\le F\big(D^{-\rho}M-c\,d_e(\pi)/w\big)   \tag{TU2}
$$
for all the listed tilts and every path piece in the indicated region, with arbitrary endpoint cuts. The constants are uniform over deterministic vertices $O$, large $m$ and $n>m$. In particular the estimate permits polynomial unions over the possible meeting vertices on the band of [224](../224-two-arm-count/proof.md). No volume-tail smallness assumption at height $A_j$ is used.

## 1. The central time interval

Consider first $|t-t_O|\le T_j$. In this interval we prove a simultaneous bound of the form
$$
            R_e^{[j]}(\pi)\le C D^{1-\epsilon/2} A_j
                                      -c\,d_e(\pi)/A_j.       \tag{TU3}
$$
Choose a large fixed integer $l_0$ to ensure the scale estimates on the compact. Partition the time interval by the cuts of distances $2^l$ from $O$ on either side, $l_0\le l\le j$, with the cut at $O$ as well. Each block of length $2^l$ goes in group $l$, including the innermost blocks at $l_0$. There are at most four blocks per group, and disjoint charged layers across all the blocks. We include the fixed groups for $l_0\le l<n$ when counting exceptions. For $l\le j$ put $U=W_j/W_l$. On each block use the bins at $e$ in units $W_{2^l}(e)\asymp W_l$ as in [164, (GT4)](../164-grid-travel/proof.md). At most $C D U$ bins meet the tested region. Choose
$$
               1/(4+\alpha)<\beta<1/2
$$
for $\alpha>0$ from (PP1) of [145](../145-power-passage/proof.md). Take the absolute threshold $B_{jl}=A_l(DU)^\beta$. For every portion of a path there, after restricting the start to bin $b$, (GT4) gives
$$
   R_e^{[j]}+c\,d_e/A_l
         \le C B_{jl}(1+N_{bjl})+
             H_0 D^{1-\epsilon} A_j
                       \sum_{u\text{ charged}}\mathbf1_{\{\omega_u>B_{jl}\}} .
                                                               \tag{TU4}
$$
Here $N_{bjl}$ has a uniform exponential tail and uses just that block. To see the dependence on $B_{jl}$ use the first-crossing count in the proof of (GT4), with the fixed crossing threshold there. Only the overshoot changes with the cutoff. Its ordinary term is at most $C(1+B_{jl}/A_l)$ in short units, and the excess over the cutoff can be taken with capped weights by subtraction as in 223. The diameter coefficient remains fixed up to the scale comparability constants.

We bound the first term for all possible starting bins by requiring $N_{bjl}\le C_3(L+1+j-l)^2$ for all relevant blocks and bins. For fixed $(j,l)$ failure costs at most $C\exp(-c(L+1+j-l)^2)$ by (G2), for sufficiently large $C_3$. For each group $l$ count zero if there is no failure, otherwise one plus the largest $j-l$ of a failure. The variables are independent across $l$ and their exponential moments at every fixed parameter tend uniformly to one as $L$ increases. The sum bounds the lost levels. We use $(n-l_0)$ groups, so spell out the contribution below $m$. For $l<m$ the expectation of the exponential minus one is bounded by $C_a\exp(-c_a(L+m-l)^2)$ at a fixed parameter $a$, by summing the tails over $j\ge m$. Thus their product stays bounded independently of $m$. For $m\le l<n$ use the uniform convergence. Exponential Markov gives the required loss at any prescribed fraction and rate for $D$ sufficiently large. On the retained levels the sum of these first terms divided by $A_j$ is at most
$$
       C D^\beta\sum_{l\le j}U^{\beta-1/2}(L+1+j-l)^2
                     \le C D^\beta (L+1)^2 ,
$$
using the lower power in (G2).

For the high sites in (TU4), count all sites in the block with $|y|\le C_*D W_j$ and $\omega>B_{jl}$. The expected count for $(j,l)$ including all blocks of that group is at most
$$
         C D U\, (DU)^{-(4+\alpha)\beta}
                              \le C D^{-c_4}2^{-c_4(j-l)}       \tag{TU5}
$$
for some $c_4>0$ by (PP1) and (G2). For each site in a group $l<n$ let $Z_u$ be the number of $j\in[m,n)$, $j\ge l$, for which it is counted. These variables are independent across sites. For $a_0>0$ small enough, the bound $Z_u\le 1+j_{\max}-l$ when counted, with $j_{\max}$ its last such index, gives
$$
       \sum_u\mathbb E(e^{a_0 Z_u}-1)
               \le C D^{-c_4}\sum_{j=m}^{n-1}\sum_{l\le j}
                 e^{a_0(1+j-l)}2^{-c_4(j-l)}
               \le C' D^{-c_4}(n-m).
$$
Consequently, except at the desired exponential cost, at most any prescribed fraction of the levels have more than $D^{\epsilon/2}$ counted site occurrences, since the exponential rate for that loss grows with $D$. At each remaining level this term contributes at most $H_0 D^{1-\epsilon/2} A_j$ in all. Summing (TU4) over the blocks visited by a piece, and using subadditivity of the diameter and $A_l\le A_j$, proves (TU3) with the stated type of exception. The argument applies to both orientations of the blocks in the partition, always scoring in forward time.

## 2. Outer times

For a fixed $j$ work separately on the two portions of this region at distances from $T_j$ through $C_* D T_j$ in time. To include shorter end intervals, extend each portion away from $O$ to an integer number $n'$ of blocks of length $h$. Then $n'\le C D^{1-z}$. On each side use the coordinates at $e$, with the line of velocity $v_e$ through $O$, bin width $w$ and height $F$. Every piece in the region uses at most $C(1+M)$ possible bins per block, in the sense of the entire deterministic list of locations, by (TU1).

Choose $0<\rho<z\xi/4$, set $m_*=D^{-2\rho}M$. We have
$$
   m_*/n'\ge c D^{z\xi-2\rho},\qquad
       H_0 D^{1-\epsilon} A_j/F\le m_*^{1-\epsilon/4}
                                                               \tag{TU6}
$$
at large $D$, since $M\ge cD^{1-z}$, $F\ge c A_j$ and $z=\epsilon/8$. We show, with error at most $C e^{-cD^{\theta}}$ at fixed $j$, that every such outer piece obeys
$$
           R_e^{[j]}/F\le C m_* -c\,d_e/w.                    \tag{TU7}
$$

Split any piece by the blocks and put $B'$ equal to the sum of its piece diameters in units $w$. The visited cells, filling in horizontal ranges, form an edge-connected set of size at most $2n'+B'$, by common cuts as in 164. For a nonempty piece take the first dyadic integer $M'$ at least $\max(m_*,2n'+B')$. Use [216 §1](../216-side-comparisons/proof.md) with a small constant $\tau>0$ in place of its $\eta$, and $\delta=\epsilon/4$, using the modification in 223 to count
$$
            \big(\min(\omega_u/F,(M')^{1-\delta})-H_1\big)^+
$$
at each charged site of a cell, for sufficiently large fixed $H_1$. Thus outside the stated probability of error, at all such dyadic sizes and all possible root cells in the region, the sum of the capped excesses over $H_1$ is at most $\tau M'$. Indeed the number of roots is polynomial in $D$, the probabilities decay stretched exponentially in $M'$ and (TU6) covers the cap for all these sizes. Use (GT4) with this $H_1$, subtracting any reductions in weights as in §1. Require all its exponential-tail terms on these block and bin choices to be at most $m_*/n'$ each, at the same type of cost by (TU6). This gives
$$
      R_e^{[j]}/F\le m_* - c_0 B' +2\tau(m_*+2n'+B')
                         \le C m_* -c_0 B'/2
$$
for small $\tau$. As $B'\ge d_e/w$ this proves (TU7). We may define failure directly using all the pieces of the original outer time intervals and (TU7), so it only uses weights there.

At different $j$ in each residue class of modulus $J=\lceil L+\log_2 C_*+3\rceil$, these outer intervals use disjoint layers. For $p=C e^{-cD^\theta}$ an upper bound on the probability of a failure at one level, exponential Markov within each class with parameter $\frac12\log(1/p)$ gives for at least $\eta'(n-m)$ failures in all the bound
$$
       J\exp\{(n-m)\sqrt p
                   -\eta'(n-m)\log(1/p)/(2J)\}.
$$
Take $D$ large for any prescribed positive $\eta'$ and rate. All uses of a bounded list of tilts can also be combined at a level or by a finite union.

Finally the outer error term $C m_* F$ is $o(D^{-\rho}M F)$, and
$$
             M F=D A_j \sqrt{W_j/w}\ge cD^{1-z/2} A_j .
$$
Hence the positive term of (TU3) is also $o(D^{-\rho}M F)$. The diameter penalty there is at least a fixed positive multiple of $d_e/F$ as $F\ge c A_j$. Add the bounds on the at most three pieces of any path, decreasing the common coefficient and summing the allowed losses. This proves (TU2). $\square$
