# A deterministic center for all winning inputs at a station

Use the moment class and stationary profiles of [257](../257-spread-quantiles/proof.md), including high clips. At station $j$ and time $t\ge1$ take **all** winning input stations at time zero for $H_j^d(t)$, denoted by $\mathcal I_j^d$. A winning input attains the maximum with the ordinary slab scores including arrivals and the initial heights. At time zero write $Z_R^e=H_R^e(0)-H_0^e(0)-eR$. Fix $h>0$, integer $R\ge1$, and set
$$
 \begin{split}
      \mathcal L&=\{d+l h:-2\le l\le 2,\ l\in\mathbb Z\},\\
      \delta&=\frac{t m(d,2h)}{R}
                   +\max_{e\in\mathcal L}\mathbb P(|Z_R^e|>hR/100)
                   +\max_{e\in\mathcal L}
                       \frac{\mathbb E[|Z_R^e|\mathbf1_{|Z_R^e|>hR}]}{hR}.
 \end{split}
$$
Let $c_t(d)$ be a median of **minus** the smallest winning input at station zero. This center is deterministic and independent of $h,R$.

**Theorem.** With a numerical constant $C$,
$$
        \mathbb P\left(\max_{i\in\mathcal I_j^d}
                    |i-j+c_t(d)|>96R\right)\le C\delta .       \tag{MC1}
$$
Alternatively replace the two spatial terms in $\delta$ by $\epsilon$ if
$$
      \mathbb P\{|Z_R^e|>\epsilon hR\}\le\epsilon
             \qquad(e\in\mathcal L),\qquad 0<\epsilon\le1/100.    \tag{MC2}
$$
Thus under just the local weak second-moment bound $\mathbb P(|Z_R^e|>u)\le B^2 R/u^2$ we have the tail estimate
$$
 \mathbb P\left(\max_{i\in\mathcal I_j^d}
                   |i-j+c_t(d)|>96R\right)
                   \le C\left(\frac{t m(d,2h)}{R}+
                                      \frac{B^2}{h^2 R}\right). \tag{MC3}
$$
This is an estimate in the ordinary law about a fixed position. The last step replaces both the input and the continuation by independent copies. It leaves the comparison of $c_t(d)$ with $t v(d)$ open at this precision. No bound on the unknown location is used.

## 1. Estimates for the two types of input change

Write $\delta_0$ for the spatial part of $\delta$ or the $\epsilon$ in (MC2). An increment of the difference of profiles at two consecutive labels over length $R$ is within $hR/50$ of $hR$ outside probability $2\delta_0$ by stationarity. If $M$ denotes any such increment, for any event $E$ we have
$$
                  \mathbb E[M\mathbf1_E]\le C hR
                                  (\delta_0+\mathbb P(E)).       \tag{MC4}
$$
Indeed for the original $\delta_0$ split the two centered increments at $hR$ in absolute value. For (MC2) use $M\ge0,\mathbb E M=hR$, which give $\mathbb E|M-hR|=2\mathbb E(hR-M)^+\le8\epsilon hR$.

First, for two slabs sharing a joint input but using independent continuations, denote a second winning set by a tilde. We have
$$
    \mathbb P\left(\max_{i\in\mathcal I_j^d,\ i'\in\widetilde{\mathcal I}_j^d}
                           |i-i'|>32R\right)\le C\delta.        \tag{MC5}
$$
For (MC2) this is (SQ8) in 257. In general repeat that proof at threshold $hR/4$ in the conditional median test. More explicitly, the lower mass tests over $R$ and the spatial increment test over $2R$ fail with probability at most $C\delta_0$ by subdivision. This bounds the meeting probability in [255](../255-crossed-origins/proof.md) and the fixed-input median errors in [256 §§1–2](../256-fresh-profiles/proof.md) by $C\delta$ after averaging the input. The comparison of the two heights at each of $d,d-h$ therefore costs at most $hR$ outside this error. For $A=H^d-H^{d-h}$ the one-sided upper estimate (FP4) there costs $C\delta$ by the same endpoint mass tests. The bad-cell event in 256 §3 for an input block has probability at most $C\delta_0$ by subdivision into $31$ intervals, and (MC4) controls its transported mass. Thus the final comparison of (FP2) gives (MC5). These arguments use just those two spatial tests and the collision rate.

We next compare different slopes **within one experiment**. Let $B=H^{d+h}-H^d$, keeping the pins throughout the slab. Then except with probability $C\delta$,
$$
   B_i(0)\ge B_j(t)-3hR\quad(i\in\mathcal I_j^d),\qquad
   B_{i'}(0)\le B_{j+R}(t)+3hR\quad(i'\in\mathcal I_{j+R}^{d+h}).
                                                               \tag{MC6}
$$
The second bound is (FP4) at center $d+h$, using $d,d+h,d+2h$. Its proof uses just the spatial tests as above. For the first one can reflect (FP4) across the physical axes or use the following direct argument. Set $A=H^d-H^{d-h}$. At any winner $i$ to $j$, $A_i(0)\ge A_j(t)$ by testing that path at $d-h$. Outside probability $C\delta_0$ on $[j-R,j]$ the $A$ mass is at least $hR/2$ and the $B$ mass at most $2hR$. If the first bound in (MC6) fails, take
$$
          A_{j-R}(t)<u\le A_j(t),\qquad
                      B_i(0)<w\le B_{j-R}(t) .
$$
The $A$ level starts strictly left of $i$ and the $B$ level starts at or to the right of $i$. At the end the first level has station in $[j-R,j)$, strictly to the right of the second. The rectangle has area at least $h^2R^2/2$. By the first meeting count with fixed final station of 255 its expected contribution is at most $R t h^2 m(d,h)$. This proves (MC6).

## 2. Converting to positions

Outside probability $C\delta_0$, each of the seven consecutive $B$ increments of length $R$ on $[j-6R,j+R]$ at time $t$ is within $hR/50$ of $hR$. Thus the levels in
$$
                  B_{j-6R}(t)<w\le B_{j-5R}(t)
$$
have total length at least $hR/2$, and are between $B_j(t)-7hR$ and $B_j(t)-4hR$. We can find one such level with initial station $x$ satisfying
$$
                 B_{x+64R}(0)-B_{x+1}(0)\ge 30hR             \tag{MC7}
$$
except for a further probability $C\delta_0$. Indeed if $0\le x<R$ violates (MC7), then $B_{64R}(0)-B_R(0)<30hR$, an event of probability at most $C\delta_0$ by subdivision. Equation (MC4) applied to $M=B_R(0)-B_0(0)$ bounds the expected level length from such cells in this block by $C\delta_0 hR$. As in 256 §3 the same bound applies to the level length ending in the prescribed block of $R$ stations. For one final station translate each possible starting cell to zero and sum the indicator over the possible final displacements. This leaves the length from the bad cell at zero, since every level has a unique ending station and all tests are translation covariant. Sum over the final block and apply Markov.

For this good level, the first part of (MC6) implies $x<i$ for every winner at $d$. Also
$$
    B_{x+64R}(0)\ge w+30hR\ge B_j(t)+23hR>
                  B_{j+R}(t)+3hR.
$$
Thus $i'<x+64R$ for every winner at $d+h$ in (MC6). We have proved
$$
       \mathbb P\left\{\max\mathcal I_{j+R}^{d+h}
                              -\min\mathcal I_j^d>64R\right\}
                          \le C\delta .                       \tag{MC8}
$$

## 3. Two different inputs on the same slab

Now draw a second independent joint input, marked with a bar, and use the **same** continuation for the two inputs. At the two outputs compare
$$
      \bar H_{j+R}^d(t)-\bar H_j^d(t)
                  < H_{j+R}^{d+h}(t)-H_j^{d+h}(t).
$$
This strict inequality holds outside probability $2\delta_0$ by stationarity of each profile and the slope separation $h$. If a winner to $j$ in the barred field at $d$ started weakly to the right of a winner to $j+R$ in the unbarred field at $d+h$, the paths would meet. Interchange the tails and keep the initial profile of each prefix. The resulting two lower bounds add to
$$
                \bar H_{j+R}^d(t)+H_j^{d+h}(t)
                         \ge \bar H_j^d(t)+H_{j+R}^{d+h}(t),
$$
contrary to the strict inequality. Thus (MC8) bounds every barred origin at $j$ from above by every unbarred one there plus $64R$. Interchange the experiments for the reverse estimate. We conclude
$$
 \mathbb P\left\{\max_{i\in\mathcal I_j^d,\ i'\in\bar{\mathcal I}_j^d}
                                    |i-i'|>64R\right\}\le C\delta.
$$
Finally replace the continuation for the barred input by a fresh independent copy, independent of both inputs as well. By (MC5) the total distance of any two origins in the resulting independent experiments is at most $96R$ except with probability $C\delta$. If the first set contains an origin farther than $96R$ to one side of $j-c_t(d)$, the smallest independent origin is on or beyond the other side of that center with probability at least $1/2$ by stationarity and the definition of a median. Test each side separately. This gives (MC1).

Under the weak second-moment estimate the truncated expectation in $\delta$ is at most $2 B^2 R/(hR)$ before dividing by $hR$, by integration of the tail from $hR$ and its boundary term. This and the probability estimate at $hR/100$ give (MC3). $\square$
