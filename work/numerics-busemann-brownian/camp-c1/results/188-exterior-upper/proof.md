# Upper report estimates given confinement of the three selected paths

Assume the moment and top-mass hypotheses of [117](../117-limits/proof.md) and **(UM1)** on an open set as in [187](../187-incoming-path/proof.md). Use the ordinary first meeting and displaced success experiments of [104 §1](../104-reports/proof.md) with terminals $F,G$ at stations $0,k$ at time zero and raw difference $Z$ in the order $G$ minus $F$. In particular all optimizers must use the prescribed marks for displaced success. Retain unused weights under that measure. All parent choices use the lower index on ties. Use the cells, center bounds, local coordinates $s,X$, fresh box $\mathcal B_c=\{-2T<s\le2T,\ |X|\le D\}$ and exterior $h$ of 104 for $T$ dyadic, with $W=W_T,A=A_T$ as in [96](../96-geometry/proof.md). Use a fixed radius $D$ within a band.

Consider a fixed set of levels as in [107, (N3)](../107-age/proof.md), of cardinality at least $c_*\log n$, with the indicated cells in a polynomial box, $n\le k\le n^2$. More generally one can use any such deterministic set of distinct dyadic levels with $T\to\infty$ uniformly, at most $C\log n$ levels, the bottom of each box after the initial cut and local time $4T$ before the original terminals. Use only retained centers, so no exceptional-mass claim outside the cells is needed.

Fix $B_0\ge2$. At each level impose the condition
$$
 \begin{gathered}
 \text{the selected common incoming path and the two outgoing paths}\\
 \text{lie in }|X|\le B_0\text{ throughout }[-2T,4T].
 \end{gathered}                                               \tag{EU1}
$$
The paths are taken together over this time range, using their respective parts before and after the center, including the transition at the center. In the displaced case the common portion goes through the preceding cut, and the outgoing paths start at the two marks.

**Theorem.** Fix any allowed positive fraction of lost levels and any $D_0>0$. For all sufficiently large fixed $D$ there are additional tests such that, in both measures, the chance or mass of losing more than that fraction **to the additional tests** is at most $C n^{-D_0}$. For every individual level use only realizations meeting (EU1) and passing the additional tests. The densities $a_*,b_*$ of 104 for these parts satisfy at fixed exterior
$$
 \begin{split}
 a_*(h;\mathbb R)+b_*(h;\mathbb R)
     &\le C\big(g(h)+W^{-\kappa}\big),\\
 a_*(h;[z-\epsilon A,z+\epsilon A])
       +b_*(h;[z-\epsilon A,z+\epsilon A])
     &\le C\big(\epsilon+W^{-\kappa}\big)
               \quad(0<\epsilon\le1,\ z\in\mathbb R).          \tag{EU2}
 \end{split}
$$
The function $g$ is as in (E3) there, using $|X|\le B_0+1$ at $2T$. The exponent $\kappa>0$ is independent of the fixed geometric data. The conclusion holds for both signs of $Z$ by changing the interval. The estimate gives (E2)–(E3), including at zero slope. Frequency of (EU1) itself is a separate question.

## 1. Two side paths

Work first with a deterministic cell, with the ordinary option or with one fixed altered layer and source in this cell as in (AR2) of 94. Fix $B_2\ge B_0+3$ large enough to include the two lists in §2 below. Choose a desired small error $\delta>0$. On a full independent product slab with local times $[-2T,2T]$, require two paths $\lambda_\sigma$, $\sigma=\pm1$, with the following properties for some $H>B_2+4$ and $D_*>H+2$.
* On the full time interval, $H+1\le\sigma X\le D_*-1$ on $\lambda_\sigma$.
* Between their respective endpoints these paths maximize against all paths staying in the corresponding side region $\sigma X\ge H$.

These events concern only weights in the side regions, with no dependence on the two integrating coordinates. For an ordinary array use the geodesic joining the stations nearest the line with $X=\sigma(H+J)$ at the two extreme cuts, for sufficiently large fixed $J$. By (CM6)–(CM7) of [161](../161-conditional-motion/proof.md) at duration $4T$, for large $J$ these paths stay within $J/2$ units of the indicated lines with failure at most $\delta$ for the pair. Here (G2) relates the scales, and the estimates are uniform in the line origin. Take $D_*=H+2J+3$.

An altered option does not change the steps or weights in the right side region. On the left, at the altered layer $s_*$ a child $l$ uses $l,l+1$ as possible parents. Replace the station $i$ by $i-\mathbf1_{\{s<s_*\}}$. This identifies the steps in that region with ordinary steps. Relabel the weights on the earlier cuts accordingly. They are still independent with the product law. Take the same ordinary comparison using the relabeled coordinates and translate the resulting path back, with an extra margin $1/W$ in position. The path is then a true maximizer against all paths in that side region for the given option. This shows the same probability bound for this test, also for the displaced source. Only the existence of paths maximizing subject to their own side restriction is tested. The two sides may be estimated separately.

For $D\ge D_*$ retain the weights in the fresh box and complete the rest of the slab independently with product weights. Impose as an additional test that the probability of the two paths existing under this completion is at least $1/2$. The test depends only on the retained ordinary weights with
$$
              -2T<s\le2T,\qquad H\le |X|\le D.              \tag{EU3}
$$
Its unconditional failure probability is at most $2\delta$ by Markov. The test uses no information from the actual exterior. The completed array will always use the same option as the original, without changing the source or integrating variables.

