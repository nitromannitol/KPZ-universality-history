# Fresh height fluctuations and ancestry across independent slabs with the same input

We use [255](../255-crossed-origins/proof.md) for the laws and stationary fields of that result. Choose four labels
$$
       \mathcal E=\{d-2h,d-h,d,d+h\},\qquad h>0 .
$$
At time zero take their jointly stationary profiles pinned at station zero. Draw the weights of two $t$-step slabs independently of each other and of the input. Use all labels in each slab with common weights within it and write $H_j^e(t),\widetilde H_j^e(t)$ for the two resulting profiles. Do not repin after time zero. Each stack separately has the ordinary stationary law of differences. At a fixed station $j$ let $M_e$ be a conditional median of $H_j^e(t)$ given the input profiles. For instance take the lower quantile at $1/2$, measurable by using rational thresholds. Let $\mathcal I,\widetilde{\mathcal I}$ be the two finite sets of all winning input stations to $(j,t)$ at $d$.

For integer $R\ge1$, set
$$
       V_*=\max_{e\in\mathcal E} V_e(R),\qquad
       D_*=\frac{t m(d,2h)}R+\frac{V_*}{h^2R^2}.
$$

**Theorem.** With numerical constants, for $e=d,d-h$ and $u>0$,
$$
 \mathbb P\{|H_j^e(t)-M_e|>2u\}
       \le C\left(D_*+\frac{V_e(2R)}{u^2}\right).                  \tag{FP1}
$$
In particular
$$
 \mathbb P\big\{\max_{e=d,d-h}
              |H_j^e(t)-\widetilde H_j^e(t)|>hR\big\}\le C D_*,
 \qquad
 \mathbb P\{\max_{i\in\mathcal I,\ i'\in\widetilde{\mathcal I}}
                             |i-i'|>32R\}\le C D_* .                \tag{FP2}
$$
The second statement is about distance between two sets of origins under a common random input. The bound does not locate either set relative to the characteristic line. No estimate is imposed on the random conditional medians.

## 1. Disjoint occurrence with the input fixed

Write $X=H_j^e(t)$ and $Y=H_{j+2R}^e(t)-2R e$. Given the input, with probability denoted by $P_0$, take $P_0$-events $X>a$ and $Y>b$. These are increasing in the fresh slab and on their intersection have disjoint path witnesses unless some two optimal paths meet. Write $p_0$ for the conditional probability of such a meeting. The strict-test product bound [92, Lemma 4.2](../92-full/tex/paths.tex), conditional on the input which fixes all offsets, gives
$$
      P_0(X>a,Y>b)\le P_0(X>a)P_0(Y>b)+p_0 .
$$
Only finite cones are used for this step. The probability $\mathbb E p_0$ is at most $C D_*$ by (CO2) of 255 with center $e$ and radius $h$.

By subtraction we obtain both
$$
 \begin{split}
 P_0(X\le a)P_0(Y>b)&\le P_0(X\le a,Y>b)+p_0 ,\\
 P_0(X>a)P_0(Y\le b)&\le P_0(X>a,Y\le b)+p_0 .
 \end{split}
$$
Use $(a,b)=(M_e,M_e+u)$ in the first, and $(a,b)=(M_e-\epsilon,M_e-u)$ with $\epsilon\downarrow0$ in the second. Thus the respective probabilities of $Y>M_e+u$ and $Y\le M_e-u$ are at most $2P_0(|X-Y|\ge u)+2p_0$. The same conditioning gives the two tails of $X$ at distance $2u$ at a further cost at most $P_0(|X-Y|\ge u)$ each. After taking expectations, the latter difference has second moment exactly $V_e(2R)$. This proves (FP1) even with ties. In particular $V_e(2R)\le4V_e(R)$ by the triangle inequality. The two experiments have the same conditional medians. Use $u=hR/4$ and a union bound to get the first part of (FP2).

## 2. Controlling the slope levels at any winner

Use $A_i=H_i^d-H_i^{d-h}$ and $B_i=H_i^{d+h}-H_i^d$ as in 255, with tildes for the second experiment and $A_i(0),B_i(0)$ common. For every $i\in\mathcal I$,
$$
                  A_j(t)\le A_i(0),\qquad B_j(t)\ge B_i(0) .       \tag{FP3}
$$
Indeed test the same path at $d-h$ and $d+h$ respectively.

There is an upper estimate in probability, uniform over all these $i$,
$$
         \mathbb P\{\max_{i\in\mathcal I} A_i(0)>A_j(t)+3hR\}
                                      \le C D_* .                  \tag{FP4}
$$
With probability at least $1-C D_*$ the increment of $A$ over $[j,j+R]$ at time $t$ is at most $2hR$ and that of $B$ is at least $hR/2$, by Chebyshev's inequality. On this event if the inequality inside (FP4) holds, select such an $i$. Every pair of levels in the intervals
$$
          A_{j+R}(t)<u\le A_i(0),\qquad B_j(t)<w\le B_{j+R}(t)
$$
starts with $X_0(u)< i\le Y_0(w)$ by (FP3). It ends with $X_t(u)\ge j+R>Y_t(w)$ and $Y_t(w)\in[j,j+R)$. Their total area is at least $h^2R^2/2$. By the first-meeting count of 255 §1 with the final station of $Y$ specified instead of $X$, the expected area of all such crossed pairs is at most $R t\Lambda$. Indeed fixing the meeting step and translating by the preceding moving station gives distinct possible final stations of $Y$, exactly as it did for $X$. Use $\Lambda\le h^2 m(d,h)$ to obtain (FP4). All of these conclusions hold also for the tilded experiment.

## 3. A typical level just left of the output

A bound on the mass of $A$ at a deterministic input interval cannot be used directly at a selected origin. We find the needed interval by transporting Lebesgue measure.

Call an input station $x$ bad if
$$
                   A_{x+32R}(0)-A_{x+1}(0)<10hR .
$$
For $x\in[0,R)$ badness implies $A_{32R}(0)-A_R(0)<10hR$ by monotonicity. Call this last event $F$. Its probability is at most $C V_* /(h^2R^2)$, since the increment has mean $31hR$ and the second norm of its centered part is at most $62\sqrt{V_*}$ by subdivision into $31$ intervals of length $R$. The expected area in one level coordinate of bad starting cells in $[0,R)$ is at most
$$
     \mathbb E[\mathbf1_F(A_R(0)-A_0(0))]
               \le hR\,\mathbb P(F)+2\sqrt{V_*\mathbb P(F)}
               \le C hR D_* .
$$
This is also an upper bound on the expected length of levels ending in $[j-R,j)$ with a bad starting cell. Indeed for one final station sum over the starting station and translate it to zero. The badness test is translation covariant, and the translated final stations exhaust the possible final stations disjointly. The resulting expectation is the expected bad level length at input station zero. Sum over the $R$ final stations and use stationarity in space.

The total size of the interval $(A_{j-R}(t),A_j(t)]$ is between $hR/2$ and $2hR$ except with probability $C D_*$. Therefore outside another event of probability at most $C D_*$, by Markov, it contains a level $u$ with good initial cell at some $x=X_0(u)$. On this event every $i\in\mathcal I$ satisfies $x<i$ by (FP3), and
$$
            A_{x+32R}(0)\ge A_{x+1}(0)+10hR
                      \ge u+10hR\ge A_j(t)+8hR .
$$
By the first part of (FP2) and (FP4) in the second slab, all $i'\in\widetilde{\mathcal I}$ satisfy
$$
             A_{i'}(0)\le \widetilde A_j(t)+3hR\le A_j(t)+5hR
$$
outside probability $C D_*$. Hence $i'<x+32R$ simultaneously, so $i'-i<32R$. Interchange the two slabs for the opposite inequality. This proves (FP2). $\square$

The argument also bounds the diameter within either single experiment with the same constants, by using (FP4) in that experiment. All probabilities and estimates use actual finite-length variances. In particular they hold with the same constants for the corresponding experiments at all sufficiently high clips.
