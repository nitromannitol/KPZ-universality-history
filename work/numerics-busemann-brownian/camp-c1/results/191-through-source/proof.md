# Confinement through a successful source on the scale of the terminal separation

Use the hypotheses of [190, Corollary 2](../190-both-tails/proof.md), including **(UM1) and (VS1)** on the chosen label interval. Use $t_*$ with $W_{t_*}=k$. We take both terminal ancestries all the way back, using the ordinary stationary ancestors before their center. A displaced ancestry uses the graph of [94, (AR2)](../94-rectangles/proof.md) with the two marked weights on the source layer. Its two terminal paths use the same lower maximizing parent on the preceding layer. Write $i_s$ for a path station at age $s$. The direction of the characteristic is $v$ in the forward time convention.

**Theorem.** For a sufficiently small fixed $0<\rho<1/4$ and all sufficiently small fixed $\eta>0$, write
$$
       S=\lceil 2 t_* k^{\rho\eta}\rceil,\qquad
       M=k^{1+\eta},\qquad W=W_S,\quad A=A_S,\quad L=M/W .
$$
Except on probability and mass at most $C_\eta k^{-c_\eta}$, in the ordinary meeting and the displaced success experiments,
$$
 \begin{split}
 t_* k^{-\rho\eta/4}\le \tau\le t_* k^{\rho\eta/4},\qquad
          \max_{0\le s\le S}|i_s+vs-j|\le M
                        \quad\text{for } j=0,k .             \tag{CS1}
 \end{split}
$$
Here the path ending at $j$ is used for its corresponding bound. In particular the conclusion extends to the common path strictly earlier than the meeting or source. We obtain it by comparing the two heights at the **terminal time** when tracing the path backwards to its first exit. We need no control of the distant past of the source outside a deterministic strip.

## 1. Upper bound inside the strip

By [184, (NP2)](../184-natural-position/proof.md) with $n=k$, $\chi=\rho\eta$ we have the age bounds and $|i_s+vs|\le k^{1+\rho\eta}$ up to and including age $\tau$ in both experiments with the indicated type of loss. Both marks are thus within $o(M)$ of the central line. By (G2),
$$
       c k\le W\le C k^{1+\rho\eta},\qquad L\ge c k^{3\eta/4}.
$$
For the ordinary stationary paths the remaining conclusion follows immediately by [161, (CM1)](../161-conditional-motion/proof.md) at duration $S$ and Markov.

In the displaced case use [190, (BT3)](../190-both-tails/proof.md) with $\chi=\eta$ and fixed factors. We can suppose all weights in $0\le s\le S$, $|i+vs|\le 3M$ and both marks have absolute value at most $k^{1/2-\eta}\le A$. Write $R$ for a score charging arrivals and subtracting $d$ times station displacement and $b(d)$ times duration, including across the alteration. For any small fixed $\epsilon>0$ we may require
$$
       R(\pi)\le \epsilon L A - c_0 A\,\operatorname{diam}(i_s+vs:s\in\pi)/W
                                                              \tag{CS2}
$$
on every path piece inside that strip, in either the ordinary or the altered graph. Here $c_0>0$ is independent of $\epsilon$.

Indeed apply [164, (GT4)](../164-grid-travel/proof.md) at duration $S$ to all $O(1+L)$ starting bins, with cutoff $D=1$. Take all $U_b\le\epsilon L/4$ at cost $C L e^{-c_\epsilon L}$ under the ordinary background. The mass on the retained age range costs at most $C S^2$ times this probability by the cone count and the integral of (AR1). Every upper excess in (GT4) vanishes on the strip. For an altered path split at the exceptional step, apply this argument on its two ordinary parts, allowing empty parts, and add at most $A+C$ for that step. Its unscaled transverse displacement is at most two. The sum of the three diameters bounds the total diameter, giving (CS2) for large $k$.

## 2. Paths to auxiliary terminals

Fix $j\in\{0,k\}$, $\sigma=\pm1$ and
$$
             a=j+\sigma\lfloor M/2\rfloor,\qquad
                    b_*=\lfloor t_* k^{-\rho\eta}\rfloor .
$$
For large $k$ we have $2b_*<\tau$. We require a comparison path from age $S$ to $a$ in the altered graph which stays in $|i_s+vs-a|\le M/10$ and has
$$
                             R\ge-\epsilon L A .             \tag{CS3}
$$
All four choices will cost only a polynomially small error. We prove the assertion without conditioning on the selected location of the source.

Take a large fixed integer $J$ and a large fixed spacing $C_*$. At age $b_*$ choose $J$ stations $p_l$ nearest $a-vb_*+l C_* W$, $1\le l\le J$. First we want confined lower trials from each $p_l$ to $a$. For this comparison $W_{b_*}$ may be smaller than $W$. 

Put $H=2+2J C_* W/W_{b_*}$. Then $H\le C_{J,C_*} k^{2\rho\eta}$ by (G2). Choose $\rho$ small enough that $2P_1\rho<1/4$ for [146, (CL8)](../146-confined-lower/proof.md), with $P_1\ge1$. Thus $b_*\ge C H^{P_1}$ for large $k$, and $H^{P_1} A_{b_*}\le C_{J,C_*} k^{\eta/4} A$. The event that there are paths of score at least $-\epsilon L A/2$ for these pairs, confined within $(H+C_1)W_{b_*}=O_{J,C_*}(W)$ of the line of $a$, has failure probability $O_\eta(k^{-c_\eta})$ by (CL8) and Markov. It uses just the $b_*$ layers after this cut, so [178, (FDen2)](../178-future-density/proof.md) bounds the failure mass on $\tau\ge2b_*$ by another negative power.

Next, in the interval from age $S$ to $b_*$, fix any possible alteration age $b_*<\tau<S$. For $\sigma=+1$ use ordinary trials on the right side. For $\sigma=-1$ use the station coordinate
$$
                             i'=i-\mathbf1_{\{s>\tau\}}
$$
at age $s$ and translate the weights on each of the indicated earlier layers accordingly. In these coordinates a step to a child $l<x$ at the alteration from a parent $l$ or $l+1$ is exactly an ordinary step. The ordinary background array in the new coordinates is still product for each fixed age. Use the same construction with $i'=i$ when $\sigma=+1$. In either case start the $l$th trial at the station in the trial coordinates nearest $p_l-v(S-b_*)$ at age $S$ and end it at $p_l$.

By (CL1) of 146 at duration $S-b_*$, require a trial with centered score at least $-\epsilon L A/4$ within $B_* W_{S-b_*}$ of the characteristic line through $p_l$. Its failure probability is at most $C_\epsilon L^{-r}$ by the moment bound, since $A_{S-b_*}\le A$. The testing strips are disjoint for sufficiently large fixed $C_*$ independent of $J$. Thus the probability none passes is at most $(C_\epsilon L^{-r})^J$. For each tested age the strips in original coordinates stay in $|i_s+vs-a|\le M/10$ for large $k$, and they are on the prescribed side at the alteration for every retained position of the marks. In particular no mark is counted. Translating back changes the centered score by at most $|d|$. A successful trial thus concatenates at its $p_l$ to a path satisfying (CS3). We choose $J$ so large in terms of $\eta$ that even summing the failure bound over $O(S^2)$ age-position choices and integrating (AR1) gives $O(k^{-1})$, using $S\le C k^3$. This proves (CS3). The same fixed $\rho$ works for arbitrarily large fixed $J$.

## 3. First exit and exchange

Suppose the actual terminal path to $j$ first leaves the strip $|i_s+vs-j|\le M$ at age $s\le S$ when read backwards. Then $s>\tau$ on the retained event, the displacement is at most $M+2$, and the path down from age $s$ to the terminal lies within $|i+vs|\le3M$ (with time varying in this notation). Take $\sigma$ equal to the sign of the exit and the corresponding path of (CS3). Its suffix from age $s$ to $a$ starts at a station $o$ with
$$
              M/3\le \sigma(o+vs-j)\le 2M/3 .
$$
By subtracting its prefix with the upper bound (CS2), the suffix scores at least $-2\epsilon L A$.

The two pieces from age $s$ must meet. Their station order is reversed between their endpoints, and steps have the ordinary no-crossing property away from the alteration. At the altered step the terminal path arrives at one of the marks and the trial at transverse distance at least $M/4$ from the marks. Both steps have station change of magnitude at most one, so they cannot exchange order without meeting there either. Exchange tails at a meeting. The new path from $o$ to $j$ lies inside the larger strip and has diameter at least $M/3$. Its centered score is at most $(\epsilon-c_0/3)L A$ by (CS2). The other path starts at the original station of the terminal ancestry and goes to $a$. Using the height at that station as a candidate input for $Q_a$ and the equality on the selected ancestry for $Q_j$ yields
$$
                 Q_a-Q_j-d(a-j)\ge(c_0/3-3\epsilon)L A .
$$
Indeed exchanging tails preserves the sum of the two centered scores. This comparison uses the same altered graph for both terminals and is valid for any ties.

Choose $\epsilon<c_0/18$. By [183, (TT1)](../183-terminal-tail/proof.md), since $k\le M$ and $L A/\sqrt M=\sqrt L$, this event has mass at most $C\log(2+M) L^{-(p-2)/2}$ with $p>4$. Sum the four bounds and the discarded masses to obtain (CS1). $\square$
