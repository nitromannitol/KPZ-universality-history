# Raising weights at right-preferring sites across a selected cut

Use the ordinary loss measure $\mathcal P_R$ of [288](../288-loss-resampling/proof.md) with a deterministic affine start at time zero and the i.i.d. weights in that result, $\mathbb E|\omega|^r<\infty$, $r>5$. We also allow an independent input of finite real heights, pinned at a station, and the stationary version as at the end of [291](../291-loss-paths/proof.md). Denote by $\lambda$ the price on terminal $k$, by $u$ the absolute score level, by $\mathcal M$ the larger of the two priced terminal scores and by $t$ the selected time. In forward time use the notation $L_j$ for the maximum restricted to sites at time $j$ that prefer zero by their continuation to either terminal. Thus the loss means
$$
                  L_t<u<L_{t+1},\qquad R\le\mathcal M-u\le 2R.
$$
Here $L_j=\mathcal L_{T-j}$ in 288. Let $x_j$ be the preference boundary at time $j$ with the backward convention there. Put $x=x_{t+1}$, so $x_t=x-1$. With the price outside the ties, call a site **right** if its winning continuation is to $k$ or it has no continuation to zero. This includes unavailable sites. The preference at the site does not use its own arriving weight.

For integral $l\ge1$ let $\mathcal S_l$ contain all right sites in the box
$$
     |i-x|\le l,\qquad |j-t|\le l,\qquad 1\le j\le T .
$$
For any $K\ge1$,
$$
 \mathcal P_R\{\exists z\in\mathcal S_l:\omega(z)<-K\}
       \le C l^2\,\mathbb E[(R+|\omega|)^2;\ \omega<-K].     \tag{AR1}
$$
In particular this controls $l=\lceil R^\gamma\rceil$, $K=cR$ for every $\gamma<(r-2)/2$ and $c>0$ on summing dyadic $R\ge1$. It includes points left of the chosen history in the past of the cut, and points left of the chosen right continuation in its future whenever the preference allows it. No deterministic choice of the preference set is required.

## 1. Location after increases

Suppose a subset of $\mathcal S_l$ receives nonnegative increases of total at most $v$. Primes denote the new array. For every such change,
$$
 \begin{split}
 a&=\max(0,t-l),\qquad b=\min(T,t+l),\\
 L'_a&\le L_a<u<L_{t+1}\le L'_b,\qquad
          0<\mathcal M'-u\le2R+v .
 \end{split}                                                  \tag{AR2}
$$
In fact no winning path to the preferred terminal zero from time $a$ can visit an increased site at or after $a$ in the new array. If it did, consider the last such site visited. From that site the old right continuation was strictly better than every left continuation, and is at least as good as before, whereas the tested suffix to zero is unchanged. Hence a site preferring zero at $a$ in the new array already preferred zero with the old continuation value. Its height at $a$ also does not change, since it cannot itself be among the increases and no earlier weights have changed. Thus $L'_a\le L_a$. All preferences at $b$ and the entire boundary up to there when read back from $T$ are unchanged, and the heights at $b$ cannot have decreased. Now use the monotonicity of $L_j$ and the bound on the total increase. This proves (AR2).

Off level endpoints there is a unique new strict loss at some $a\le t'<b$. With $x'=x'_{t'+1}$, both $x$ and $x'$ differ from the common boundary at $b$ by at most $2l$. The two differences are in the same direction by the ordered steps of the boundary. Consequently
$$
        |t'-t|\le l,\qquad |x'-x|\le 2l.                        \tag{AR3}
$$
All changed sites lie in the box of radius $3l$ about $(x',t')$. This proof uses the extreme time $b$ after the changes and works for joint changes in the past and the future. It neither follows the path of a prescribed station in the new array nor changes the level or price.

## 2. Counting changed sites

Take first $\mathbb P(\omega<-K)<1/4$ and choose $B_0$ with $\mathbb P(|\omega|\le B_0)\ge3/4$. Sum over possible changed sites in **absolute** coordinates. For each site draw the old sample $\alpha<-K$ with its unnormalized marginal and a replacement with its marginal restricted to $[-B_0,B_0]\cap[-K,\infty)$, of mass at least $1/2$. Use a factor two to allow this restriction. On the event in (AR1) at the site, use (AR2)–(AR3) with $v=|\alpha|+B_0$. Relax to the new strict loss with gap at most $2R+|\alpha|+B_0$ and the site in its box of radius $3l$. Drop the restriction on the new value. At every absolute site this gives integration against the **same** measure, an ordinary new array and an independent $\alpha$ of the indicated subprobability law. There is no summation over old times in this comparison. At fixed new array, $\alpha$, price and level there is at most one new loss and at most $(6l+1)^2$ sites. The triangle of [288, (LR1)](../288-loss-resampling/proof.md) has area at most $(2R+|\alpha|+B_0)^2/2$. This proves (AR1). If $\mathbb P(\omega<-K)\ge1/4$ use just the triangle in the original array. Fubini excludes ties of price and level endpoints, since the resamplings at prescribed sites are independent of both integration variables. In particular no change of pin is made during the comparison.

For the dyadic assertion at $K=cR$ the right side is $O_c(l^2R^{2-r})$. All estimates are uniform for sufficiently high two-sided clips with the original tail on the right.

## 3. A whole set and an application to ordinary scores

Let $E$ be any nonempty deterministic set of $N$ distinct offsets in $[-l,l]^2$ and let $w$ be the vector of weights at its translate by $(x,t)$, using it only at valid sites. Use a decreasing Borel event $A$ on the vector and write $p_B(A)$ for its probability in independent weights conditioned individually to be at most $B$, with $\mathbb P(\omega\le B)>0$. Then
$$
 \mathcal P_R\{(x,t)+E\subset\mathcal S_l,\ w\in A,\ \min w\ge-K\}
        \le C l^2(2R+N(K+B))^2 p_B(A)
                              \qquad (K,B\ge1).                 \tag{AR4}
$$
Indeed sum over absolute locations of the translate. At each fixed translate use the conditional ordered coupling of [289 §2](../289-off-path-block/proof.md), keeping the locations and values above $B$ fixed. The conditional probability of $A$ is at most $p_B(A)$, and an additional conditioning on $A$ allows a sample coordinatewise below the ordinary one with the high-value data retained. Impose the other tests including the right preferences on this lower sample after forming the coupling. Going to the unconditioned sample on the event costs at most $N(K+B)$ in increases. The translate itself, fixed before coupling, has its center within $2l$ of the new loss by (AR3). Discard the former tests and apply the triangle bound on the common new array after integrating the high-value data. There are at most $(4l+1)^2$ possible centers, giving (AR4).

As an application take the weight class of [117](../117-limits/proof.md) with shape $g$, including also the large clips with their own shapes. In station-time coordinates let $G(z,z')$ be the ordinary best arriving score from $z$ to a reachable $z'$ over positive duration $m$ and station displacement $i$. Write $g_{zz'}=g(i,m-i)$. In the box defining $\mathcal S_l$ use the following two tests.

* For every reachable pair with **all charged sites on all its paths** in $\mathcal S_l$, require $G(z,z')\ge g_{zz'}-l^{1-\epsilon}$.
* For every reachable pair in the box, require that every path between them whose charged sites avoid the three selected paths of [291](../291-loss-paths/proof.md) have score at most $g_{zz'}+l^{1-\epsilon}$.

Here both endpoints are in the box and the earlier one may also be on the uncharged input line. For a sufficiently small $\epsilon>0$ there is $\delta>0$ with
$$
              \mathcal P_R\{\text{either test fails}\}
                      \le C l^{-\delta}
                         \qquad(1\le R\le l).                 \tag{AR5}
$$
This includes arbitrarily large $l$ compared to the level gap.

For the lower test put $K=B=l^{1-2\epsilon}$. By (AR1) a right site below $-K$ costs at most $C l^{4-r(1-2\epsilon)}$. For the upper test a site outside the three paths above $K$ in the box costs at most the same by (LP1) of 291. On removing these extremes for the respective tests we can use weights clipped to $\pm K$ in both comparisons, rounding $K$ up to an integer throughout. For the lower test the hypotheses on all paths guarantee that this clipping can only decrease the scores there. For the upper test it can only increase the scores on the paths being considered. The upper event with the clipped values is increasing in the off-path variables. Under the independent comparison in (LP1) its probability is at most the unrestricted probability of some upper error for the clipped array in a box of this size, by filling in the missing sites independently. For the lower event apply (AR4) to the deterministic set of all charged sites between each pair of offsets. Under its conditional comparison law any event of the clipped variables has probability at most twice its unconditioned probability, since $N\le C l^2$ and $N\mathbb P(\omega>K)=o(1)$. There are only polynomially many pairs of offsets and the factors in (AR4) are polynomial as well.

Here are details ensuring the unrestricted error probabilities used with these polynomial factors are stretched exponentially small. For either comparison the independent law after clipping is that at the smaller of the existing cutoff and $K$. Its shape differs from $g_{zz'}$ by at most $C l K^{1-r/2}$ by the uniform tail estimate in [115](../115-tail/proof.md), and its expected score differs from its own shape by $O(\sqrt{l\log(2l)})$ by [134](../134-ordinary/proof.md). Both errors are $o(l^{1-\epsilon})$. In the two-copy swap argument of [293 §1](../293-negative-interior/proof.md), take a square of side $C l$ and use the chain count with additive allowance $\lceil l^\epsilon\rceil$ on each dyadic height. The conditional squared norm is at most $C(l+l^\epsilon K^2)$ except for probability $C\log(2l)\exp(-c l^\epsilon)$. Hence the swap bound at a fixed fraction of $l^{1-\epsilon}$ is stretched exponentially small, since $l^{2-2\epsilon}/(l+l^\epsilon K^2)\ge c l^\epsilon$ for small $\epsilon$. Use the independent second sample as there. Thus only the extreme costs survive and $\delta$ can be any positive number below $r(1-2\epsilon)-4$ for $\epsilon$ small enough. This proves (AR5).

In the stationary version all counts through a finite number of ages use an independent pinned input early enough to cover the tested past including the box. The absolute level in each array is measured from this pin. Changing the pin for all scores translates the level with unit Jacobian, so finite tests have consistent integrals. For the upper test use the same fixed predecessor choices on all histories back through the tested box. One may always use the leftmost predecessors. Taking increasing finite ranges of ages proves the same bounds on the all-age measure. $\square$

These results do not bound low scores in rectangles extending across the old left region or high scores along the three selected paths themselves.
