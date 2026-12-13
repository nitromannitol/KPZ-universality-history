# A large reward on a short interval with a moment above five

Assume **(UM1)** as in [161](../161-conditional-motion/proof.md) and the same weight assumptions and compact. Use the arriving convention and full duration $T$, units $A=A_T,W=A^2$, position $x$ and write $e(\pi)=R_d(\pi)/A$, $d_x(\pi)=\operatorname{diam}_x\pi$. We prove the large-reward assertion of [92 §19](../92-full/tex/rewards.tex) under these hypotheses with a different estimate on all the pieces which visit a core.

Fix $F_0,R\ge2$, $0<\kappa,\gamma\le1$, an exterior error $\delta>0$ and one or two nominal centers within $|x|\le L_0$. Round each to a nearest station at the starting cut, with a translation invariant tie rule, and use the lines at velocity $v$ through the resulting sites. Let the tube radius be $0<\alpha_0<1/8$ in $x$, the initial center separation greater than $4\alpha_0$ for two tubes. Put
$$
    s=\lfloor T/M\rfloor,\quad F=A_s,\quad w=F^2,\quad
    \rho=F/A,\quad P=\lceil F_0/\rho\rceil,\qquad \tau=P s .
$$
Take $M$ sufficiently large and fixed, then $T$ large. On a slab of duration $\tau$ sample product weights on any deterministic set of counted sites containing the tubes. Call this the fresh region and the remaining weights the exterior. For a tube denote by $f_z$ the maximum of $e$ on paths traversing the entire slab inside the tube with both ends free.

**Theorem.** Off a set of exteriors of product probability at most $\delta$, we can impose the following on one fresh draw with probability bounded below by a positive constant uniform in the indicated centers and $T$. For two passing exteriors with the same fresh region and geometry a shared draw works for both, with a uniform positive lower bound. These lower bounds may depend on $M$.

* $F_0\le f_z\le C_*$ for each tube, with $|f_z-f_{z'}|\le\kappa$ in case of two. Here $C_*$ can depend on the fixed data including $\delta,\kappa$, independently of $M,T$.
* For a concentric core of radius $D_0 w/W\le\alpha_0/4$ at each center, every piece of positive duration satisfies
$$
 \begin{aligned}
     e(\pi)&\le\gamma(1+|x_{\rm start}|)-R d_x(\pi)
                                  &&\text{if it avoids the cores},\\
     e(\pi)&\le -R(1+d_x(\pi))
                         &&\text{if it visits a core and leaves its tube}.
 \end{aligned}                                               \tag{HR1}
$$
The second case includes a point outside the tube before the visit. A visit at the initial uncharged vertex counts.

## 1. Slice gains and the remaining weights

Use (G2) of [139](../139-one-moment/proof.md) to obtain
$$
 P\le C_{F_0}M^{(1-\xi)/2},\qquad
 \tau/T\le C_{F_0}M^{-(1+\xi)/2},\qquad
 \rho_\tau=A_\tau/A\le C(\tau/T)^{\xi/2}.                   \tag{HR2}
$$
On each slice of length $s$ in the slab, in each tube, require the two stations nearest its line at both cuts joined with score at least $F$ inside its core. By [163](../163-positive-scores/proof.md) this has probability at least $p_0>0$ for a sufficiently large fixed $D_0$ and large $T$. Choose $M$ large for the stated containment. The events use only their respective counted core sites and are independent. Call their intersection $E$. Its probability is at least $p_0^{2P}$ and does not depend on the exterior. On $E$ all the required lower bounds for $f_z$ hold by concatenation.

For now use the whole product array conditional on $E$. Replace the weights in all cores on the counted layers by independent product copies to obtain an auxiliary array. This array has unconditional product distribution even under the conditioning. Any piece with no counted core sites has the same score there. From (PP2) of [145](../145-power-passage/proof.md) applied to duration $\tau$ we have, with an error tending to zero as $K\to\infty$, simultaneously on every auxiliary piece,
$$
          e(\pi)\le K\rho_\tau^{1-2a}(1+|x_{\rm start}|)^a
                              -c\rho_\tau^{-1}d_x(\pi) ,      \tag{HR3}
$$
where $1/3<a<1/2$ as in [167](../167-sideways/proof.md). In fact in its own units sum the order-three bound over strips with thresholds $K(1+|x_{\rm start}|/\rho_\tau^2)^a$, using a translated origin at the new initial cut. After conversion use $\rho_\tau\le1$ and $1-2a>0$. Thus for arbitrarily small error choose $K$ large and then $M$ sufficiently large for (HR3) to imply the first line of (HR1) for all pieces avoiding the cores.

## 2. Pieces visiting a core

We prove that under the whole-array law conditional on $E$ there is a nonnegative variable $Z$ with $\mathbb E[Z^q\mid E]\le C$ for some $q>1$, independently of $M,T$, such that on all pieces visiting a core
$$
                      e(\pi)\le Z-c_1\rho_\tau^{-1}d_x(\pi). \tag{HR4}
$$
The constant in the moment estimate may depend on $F_0,D_0$ and the model. The variable may use the auxiliary array. The important point is that the cost $Z$ has no growing factor from the number of slices.

In each slice $j$ let $X_j\ge1$ bound
$$
           R_d(\pi)/F+c_2\operatorname{diam}_w(\pi)
$$
for all pieces in that slice starting within $(D_0+2)w$ of either center line in station units. Here the diameter is in units $w$. By (PP2) the least such bound has bounded third moment under product weights for sufficiently small $c_2>0$. In the original array conditional on $E$ it still has bounded third moment, since each slice condition has probability at least $p_0^2$, independently of all the others.

For the auxiliary array use each $j$ and each dyadic $k\ge1$ up to $2P$. For pieces with either endpoint time in the closed slice $j$, that endpoint within $(D_0+2)w$ of a center line and length at most $k s$, bound
$$
       R_d(\pi)/A_{3ks}
              +c_2\operatorname{diam}_{W_{3ks}}(\pi)
                                                               \tag{HR5}
$$
by a variable $X'_{j,k}\ge1$ of uniformly bounded third moment. Indeed the time window of one slice extended by $ks$ in each direction fits in $3ks$ steps, adding independent layers where necessary. Use (PP2) at both ends with a bounded number of translated windows since $W_{3ks}\ge w$. One may decrease $c_2$ throughout. In full units the corresponding estimate is
$$
       e(\pi)\le C\rho k^{1/2}X'_{j,k}
                          -c_1\rho_\tau^{-1}d_x(\pi) .
$$
Here $A_{3ks}/F\le C k^{(1-\xi)/2}$, $A_{3ks}\le C A_\tau$ by (G2).

Put $Z_j=\sup_k(C k^{1/2}X'_{j,k}-k)^+$. For $1<q<3/2$ these variables have uniformly bounded $q$th moment, since
$$
      \mathbb E[(C k^{1/2}X'_{j,k}-k)_+^q\mid E]
                                        \le C' k^{q-3/2}
$$
by the third moment and the threshold $X'_{j,k}>k^{1/2}/C$. Sum on dyadic $k$. No independence among these bounds is required.

For any given visiting piece, in each slice containing a counted core visit of the piece take the part from just before its first such arrival through its last such arrival in that slice. Such parts satisfy the $X_j$ bound, since their initial site is within one step of a core. Their contributions are at most $\rho X_j-c_1\rho_\tau^{-1}d_x$ after decreasing $c_1$. The intervening parts and the possible first and last remainders have no counted core site. Each nonempty remainder has an endpoint within one step of a core at a time in a closed slice $j$ of one of the visiting parts. Assign it to one such $j$. If there is no counted visit, the only visit is at the initial station and we assign the entire piece to a slice containing that station's time. There are at most two assignments per slice, even at cut times by using the slice of the associated visiting part. Use (HR5) with the least dyadic $k\ge1$ with $ks$ at least the remainder length. The sum of these $k$'s is bounded by $2P+(P+1)$ since total length is at most $Ps$. Their costs therefore sum to at most
$$
        \rho(3P+1+2\textstyle\sum_{j=1}^P Z_j)
                             -c_1\rho_\tau^{-1}\textstyle\sum d_x ,
$$
where the last sum uses the remainders. Adding the visiting parts, the sum of all diameters dominates the full diameter. For (HR4) take
$$
                Z=\rho\left(3P+1+\sum_{j=1}^P(X_j+2Z_j)\right).
$$
Its $q$th norm is bounded by the triangle inequality and $\rho P\le F_0+1$. This proves (HR4).

## 3. Pairing and passing exteriors

Use a constant $K_*>1+F_0+L_0+2$, to be taken large, and impose $Z\le K_*$, with error at most $C K_*^{-q}$ under the conditional law. Require also (HR3) at constants for which it implies the avoiding bound, with error at most $K_*^{-q}$, by the order of choices in §1. If a visiting piece ever leaves the tube of a visited core its diameter is at least $\alpha_0/2$. Taking $M$ sufficiently large, (HR2) gives $K_*-c_1\rho_\tau^{-1}d_x\le -R(1+d_x)$ for every such diameter. All paths confined to a tube have score at most $K_*$ by (HR4) or the avoiding bound, since starts in a tube have $|x|\le L_0+1$ for large $T$. Hence the common error of the extra tests needed for these assertions is at most $C' K_*^{-q}$ under $E$.

Under $E$ alone the two free maxima when present are independent and identically distributed. The tubes with their core tests are integer translates and their counted weights are fresh. In particular this common distribution is unchanged by fixing any exterior. Its mass on $[F_0,K_*]$ is at least $1-C'K_*^{-q}$ by the preceding whole-array bound. Partition that interval into at most $1+K_*/\kappa$ bins of length at most $\kappa$. The chance that both maxima are in the same bin is at least the square of the mass divided by the number of bins. For large enough $K_*$ this is at least $p_*=\kappa/(8K_*)$, which also lower bounds the one-tube probability of lying in the interval.

Fix $K_*$ so large that $C' K_*^{-q}\le\delta p_*/4$, possible since $q>1$. Take the constants in (HR3) and then $M$ for all preceding requirements at this choice. Require of the exterior that the conditional failure probability of the extra tests under $E$, using fresh and auxiliary draws, is at most $p_*/4$. Its exclusion probability is at most $\delta$ by Markov since the exterior law is unchanged by $E$. For either one or two passing exteriors use the same fresh draw conditional on $E$ and the appropriate auxiliary copies. The bin test has probability at least $p_*$ and both extra tests together cost at most $p_*/2$ by the union bound. Dropping the auxiliary copies, removing the conditioning and using $\mathbb P(E)\ge p_0^{2P}$ gives a uniform positive lower bound at fixed $M$ by (HR2). This completes the proof with $C_*=K_*$. $\square$
