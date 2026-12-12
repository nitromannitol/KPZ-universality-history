# Score intervals without a density assumption

## 1. Statement

Use the i.i.d. bounded nonconstant law with top mass below directed site criticality, compact set of difference labels away from zero and arriving layer convention of [96](../96-geometry/proof.md). Write $T,A,W,x,K$ as there. On the initial and final cuts take nonempty finite sets of stations $I,J$ with $|x|\le R$, $R\ge2$ fixed, and real offsets $p_i,q_j$ independent of the counted weights, held fixed by conditioning. Set
$$
 Y=A^{-1}\left(\max_{i\in I,\ j\in J}\{p_i+K_{0,T}(i,j)+q_j\}
                                      -\max_{i\in I}p_i-\max_{j\in J}q_j\right).
$$
For sufficiently large $T$ all pairs communicate.

**Theorem 1.** There exist $\alpha>0$, $P<\infty$ depending only on the law and the compact set of slopes such that for each $R,D\ge2$ there are $c_{R,D}>0$ and $C_R<\infty$ with the following properties. For each fixed $0<\epsilon\le1$ and all sufficiently large $T$ depending on $\epsilon,R,D$, uniformly over the above data,
$$
 \begin{split}
  \sup_{u\in\mathbb R}\mathbb P\{u\le Y\le u+\epsilon\}&\le C_R\epsilon^\alpha,\\
  \inf_{|u|\le D}\mathbb P\{u< Y< u+\epsilon\}&\ge c_{R,D}\epsilon^P.
 \end{split} \tag{S1}
$$
The lower bound still holds with the additional requirement that **all** geodesics between the listed stations stay in $|x|\le C_{R,D}(1+|\log\epsilon|)^P$, after increasing $P$ and decreasing $c_{R,D}$. It can also be imposed with
$$
      |K_{0,T}(i,j)/A-Y|\le \zeta \tag{S2}
$$
at every pair of stations in the two endpoint windows when the lists lie in those windows, each window is in $|x|\le R$ and has sufficiently small fixed diameter in $x$ depending on $\epsilon,\zeta,R,D$, for any fixed $\zeta>0$.

The length $\epsilon$ here is measured in units of $A$. In particular (S1) is compatible with lattice-valued scores. We prove the upper estimate by projecting on independent events of [98](../98-gains/proof.md) in many shorter intervals. For the lower estimate we move a cut separating two independent copies. We use no base-variable density.

## 2. Path estimates at the shorter scale

Take a large fixed integer $M$ and divide the time interval into $M$ successive pieces of sizes $h=\lfloor T/M\rfloor$ or $h+1$. Put $w=W_h$, $F=A_h$, and $\xi>0$ as in (G2) of 96, decreased if necessary so that $\xi<1/2$. We have uniformly for $T\ge2M$
$$
  c M^\xi\le W/w\le C M^{1-\xi},\qquad
            A/F=(W/w)^{1/2}.
 \tag{S3}
$$
The two shorter lengths have comparable costs and widths. Fix $\eta\in(0,\xi/4)$. Except with probability at most $C_R\exp(-c_R M^\theta)$, all geodesics between endpoints in the specified windows have full score at least $-M^\eta A$ and stay in $|x|\le M^\eta$ for all large $M$ and sufficiently large $T$. This follows from (G4) with a stretched exponential prefactor and (G3), using a smaller threshold by a fixed factor for the full lower bound in the confinement argument.

At each cut of this partition let $b$ be the integer part of the position in units $w$, using the same moving line as at scale $T$. For piece $l$ and bin $b$ of its starting station, there is a variable $U_{l,b}\ge0$ with uniform exponential tail such that every path $\pi$ through this piece starting in that bin and ending in bin $b'$ satisfies
$$
                 R(\pi)/F\le U_{l,b}-c_1|b'-b| . \tag{S4}
$$
Indeed use the first assertion of 96 at the shorter duration and take the least nonnegative multiplier, which depends only on that piece. Thus for each deterministic list $b_0,\ldots,b_M$ the $U_{l,b_{l-1}}$ are independent, $1\le l\le M$.

On the full lower score event above, each relevant geodesic satisfies
$$
 c_1 V_b\le M^\eta A/F+\sum_{l=1}^M U_{l,b_{l-1}},
                    \qquad V_b=\sum_{l=1}^M |b_l-b_{l-1}|.
$$
The first term is at most $M$ for large $M$ by (S3). For a large fixed $C_1$, the probability that some such list with $|b_0|\le(R+1)W/w$ has $\sum U_{l,b_{l-1}}>C_1 M$ is at most $C_R\exp(-c M)$. Indeed the sum would be at least $(C_1-1)M/2+c_1 V_b/2$. Apply exponential Markov with a sufficiently small fixed parameter $\lambda>0$ for each list and sum, at cost at most
$$
 C_R M e^{-\lambda(C_1-1)M/2}
  \left(C_\lambda\sum_{j\in\mathbb Z}e^{-\lambda c_1 |j|/2}\right)^M .
$$
Here $C_\lambda$ bounds the individual exponential moments. Choose $C_1$ large. It follows that both $V_b$ and $\sum U_{l,b_{l-1}}$ are bounded by a constant times $M$ on all relevant paths up to the stated error. Thus for some fixed $B\ge1$, on at least $M/2$ of the pieces of every such path,
$$
        |b_l-b_{l-1}|\le B,\qquad R(\pi_l)\le B F,\qquad
        |b_{l-1}|\le 2 M^\eta W/w. \tag{S5}
$$
Here $\pi_l$ is its restriction. The last inequality uses confinement.

