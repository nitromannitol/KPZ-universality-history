# Passage estimates with a variable spatial power

Use the real weights of [117](../117-limits/proof.md) with absolute moment $r>5$ and top atom below $p_c$. We use [149](../149-strict/proof.md) and [157](../157-affine-concentration/proof.md) throughout. In the arriving convention (time $t$, station $i$) set
$$
 Z_i^e(t)=H_i^e(t)-e i-b(e)t,\quad
 v(e)=-b'(e),\quad m(e,h)=v(e-h)-v(e+h).
$$
Here $H^e$ is stationary in differences. A path score $R_e$ is the sum of the weights, omitting the first site, less the plane increment $e\Delta i+b(e)\Delta t$.

Fix a compact slope interval inside an open interval where we assume local doubling
$$
             m(d,2h)\le C m(d,h) \qquad(0<h<h_*).             \tag{ES1}
$$
All constants can depend on the compact, enlarged a fixed amount inside this open interval. In particular the ratio bounds
$$
       c z^\nu\le m(e,zh)/m(d,h)\le C z^\alpha
       \quad(|e-d|\le h,\ 0<z\le1,\ 0<h<h_*)                 \tag{ES2}
$$
hold after decreasing $h_*$ for some $\nu>\alpha>0$. This uses only the doubling argument [139 §6](../139-one-moment/proof.md) for the measure $-dv$, positive on every open interval. Take $\nu$ large enough that also $m(d,h)\ge c h^\nu$ by (AC1).

Fix $2<p\le 11/5$, $1/2\le\beta\le\beta_*\le 27/50$ with
$$
                       p(1-\beta_*)>1 .
$$
Constants below are uniform in $\beta$. Our spatial input at the chosen compact label $d$ has two additional parameters $0<s\le s_0$ and $B\ge1$, arbitrary. Require
$$
 \|Z_l^e(0)-Z_0^e(0)\|_p\le B l^\beta\quad
      (l\ge1,\ |e-d|\le 4s).                                  \tag{ES3}
$$
Let $s_0$ be sufficiently small, in particular $20s_0<h_*$. For real width $W\ge W_0=(B/s)^{1/(1-\beta)}$ set
$$
       A=B W^\beta,\qquad h=A/W,\qquad T=W/m(d,h).
\tag{ES4}
$$
Use the continuous strictly increasing inverse $W_T$ for $T\ge T_0=W_0/m(d,s)$ and write $A_T=B W_T^\beta$. For a slab of integer duration $T\ge T_0$, $x=(i-v(d)t-c_*)/W_T$ at station $i$, time $t$, with an arbitrary origin. In these coordinates all pairs at the two extreme cuts with $|x|\le1$ can communicate inside $|x|\le4$. Indeed $T/W_T\ge1/m(d,s)$ is sufficiently large for the interior velocity bound by uniform continuity, and one can round the linear interpolation down at each station. Also $W_0$ can be taken arbitrarily large by decreasing $s_0$.

**Theorem.** With these hypotheses there are $\xi,\kappa>0$, $a>1$, $C<\infty$ independent of the choice of $d,\beta,B,s$ and origins such that
$$
 \begin{split}
 c(T/t)^\xi&\le W_T/W_t\le C (T/t)^{1-\xi}\qquad(T\ge t\ge T_0),\\
 \mathbb P\left\{\sup_\pi(R_d(\pi)/A_T+\kappa\operatorname{diam}_x\pi)>z\right\}
           &\le C z^{-8/3}\qquad(z\ge1).                         \tag{ES5}
 \end{split}
$$
Take all subpieces in the slab with either endpoint in $|x|\le1$. Let $Y_T^F$ be the maximum over pairs in $|x|\le1$ at the extreme cuts of the negative part of their best score $R_d$ confined to $|x|\le F$, divided by $s^{-P}A_T$, where $P=\nu+1$. For each $F\ge4$,
$$
        \lim_{z\to\infty}\ \sup
                 \mathbb P\{Y_T^F>z\}\le C F^{-a}.                \tag{ES6}
$$
The supremum ranges over all the allowed data, including $B,s$, and $T\ge T_0$. In (ES5), the first bound follows at once from (ES2) and
$T/t=(W_T/W_t)m(d,h_t)/m(d,h_T)$ with $h_t/h_T=(W_T/W_t)^{1-\beta}$. We prove the other assertions below.

## 1. Stationary heights

By dyadic subdivision (ES3) holds for the maximum of the absolute spatial differences up to distance $l$ on either side, on any one cut and with constant $C B$ in place of $B$. Indeed the $j$th depth costs at most $C B l^\beta 2^{-j(\beta-1/p)}$ in $p$-norm.

For a label $c$, $0<g\le s$ and $[c-g,c+g]\subset[d-4s,d+4s]$, take an arbitrary duration $t\ge1$, $j=\lfloor t v(c)\rfloor$ and $D=1+t m(c,g)$. For $|e-c|\le g/2$ put $X_i^e=Z_{i+j}^e(t)-Z_i^e(0)$. We claim for all $u>0$
$$
 \mathbb P(|X_0^e|>u)\le C w(u),\qquad
 w(u)=(B g^{-\beta} u^{\beta-1})^p+(B D^\beta/u)^p.           \tag{ES7}
$$
Here and below the fields for different labels use the same slab. We detail the changes from [145 §3](../145-power-passage/proof.md) because the constants and integrability matter.

For tilt step $\rho>0$ and $e,e\pm\rho$ all within $g$ of $c$, the probability of a maximizing input at distance above $R\ge8D$ from $i$ at output $i+j$ is bounded by
$$
    C\big(B/(\rho R^{1-\beta})\big)^p+
              \sum_{b=e,e\pm\rho}\mathbb P(|X_0^b|>\rho R/8). \tag{ES8}
$$
The path comparison in (UM5) of 139 gives the same deterministic inequality with $\rho$ in place of the tilt step. On dyadic shells at distances $l$ to $2l$ the spatial errors at threshold $\rho l/4$ cost $C(B/(\rho l^{1-\beta}))^p$. Sum those bounds. Use two outputs $j,3R+j$ at integer $R$. The selected paths with a common tie choice into the two disjoint windows cannot meet. As in [93, (BL7)](../93-bounded/proof.md), compare the two heights to scores maximized over the windows with the spatial input correction removed. The increasing strict tests of those scores have disjoint witnesses. The product probability bound [92, Lemma 4.2](../92-full/tex/paths.tex) and stationarity give
$$
 \mathbb P(X_0^e>y+2z)\le \mathbb P(X_0^e>y-z)^2+
 C\left[(B R^\beta/z)^p+(B/(\rho R^{1-\beta}))^p+
                 \sum_{b=e,e\pm\rho}\mathbb P(|X_0^b|>\rho R/8)\right].
$$
The first error controls input variations and the difference of the heights at the two outputs. The probability of a single window test is bounded using domination by the stationary height with just the input variation error.

Set $N(e)=\sup_{u>0}\mathbb P(|X_0^e|>u)/w(u)$, uniformly finite across this band at fixed data by the edge moments in 117. For an interval inside a larger one, both in the $g$-band and with gaps $\rho$ at both ends, take $N_+$ the larger supremum. In the last inequality use $z=u/(48p)$ and $R=\lceil8M u/\rho+8D\rceil$, $M\ge1$. The errors are bounded by
$$
    [C_M(g/\rho)^{p\beta}+C M^{-p(1-\beta)}N_+] w(u).
$$
For example $B/(\rho R^{1-\beta})\le B \rho^{-\beta}u^{\beta-1}$. For a median $m_*$ and either tail $P(u)$ of $X_0^e>m_*+u$ or $X_0^e\le m_*-u$, the median calculation of 93 §3 bounds $P(u)$ by $(2/3)P((1-1/(16p))u)$ plus these errors. Since $(2/3)(1-1/(16p))^{-p}<1$, iteration bounds both by $K w(u)$ where
$$
           K=C_M(g/\rho)^{p\beta}+C M^{-p(1-\beta)}N_+\ge1
$$
with enlarged constants. Integration capped at one and $\mathbb E X_0^e=0$ give
$$
 |m_*|\le C[(K^{1/p}B g^{-\beta})^{1/(1-\beta)}
                                      +K^{1/p} B D^\beta].
$$
Here the strict gap $p(1-\beta_*)>1$ is used. Hence $K w(u)\ge c$ for $u\le2|m_*|$, and the tail at $u/2$ about the median suffices for larger $u$. Thus on the inner interval $N(e)\le C K$. Choose $M$ large enough to make the coefficient on $N_+$ at most $1/8$. Iterate on radii $g(1-2^{-l})$, $l\ge1$, using $2^{p\beta}/8<1$. The terminal error vanishes by the fixed-data finiteness. This proves (ES7).

## 2. Upper scores

Write $W,A,h$ as in (ES4). At any duration $1\le t\le T$ apply (ES7) at $c=d,g=h$. Thus $D\le1+W$, and $B h^{-\beta} A^{\beta-1}=1$. Fix $1<q<p(1-\beta_*)$. The three heights at $e=d,d\pm h/2$ on this nominal displacement cost at most $C A$ in $q$-norm. A recovering path at $d$ from a fixed output has displacement tight in $W$ units about $t v(d)$ by (ES8) with $\rho=h/2$ and (ES7). Its score divided by $A$ is tight by the spatial maximum estimate and (ES7).

For these two cuts, paths with either endpoint in a fixed unit window have
$$
          \left\|\left(\sup_\pi(R_d/A+\kappa'|\Delta x|)\right)^+
                      \right\|_q\le C                          \tag{ES9}
$$
for a small fixed $\kappa'>0$. Use stationary domination with the favorable sign $e=d\pm h/2$. The plane correction is at most $t h m(d,h)-(h/2)W|\Delta x|$. The height at the nominal displacement was just estimated. Spatial corrections after division by $A$ cost $C l^\beta$ in $p$-norm out to scaled distance $l\ge1$ from that displacement. The other endpoint within distance four costs a constant. Farther away retain part of the penalty and take the positive excess of these corrections above $c l$ on dyadic shells. Its $q$th moment on each shell is at most $C l^{q-p(1-\beta)}$, summable. The same argument applies with the other endpoint specified.

For a fixed endpoint, a connecting piece of any specified duration at most $T$ with normalized score at least $-C_0$ and $|\Delta x|\le C_0$ exists with probability at least $3/4$. For fixed output this follows by recovery. For fixed input reverse time and station, applying recovery and then changing charge convention. The maximum absolute endpoint weight in a fixed number of windows at those two cuts is tight after division by $A$ since $W A^{-r}\le1$. This proof bounds the probability of an existence test using only the prescribed charged layers. The zero duration uses the empty path. As in [139 §2](../139-one-moment/proof.md), (ES9) passes to all subpieces. For clarity, take the latest possible start of a piece strictly exceeding a given threshold, revealing layers backwards. Extend to the initial cut with the preceding independent layers at cost at most $C_0(1+\kappa')$ and enlarge the allowed bin at that endpoint by $C_0$. For this new strict test use the earliest possible end, extending to the final cut with independent later layers at the same cost. These searches lose only a fixed probability factor and give a fixed number of final windows for (ES9).

In particular there are at least $c T W$ independent one-step weight choices with the tested endpoint in the window. Hence $TW\mathbb P(\omega>C_1 A)\le C$ at some fixed $C_1\ge1$, by taking the threshold sufficiently large in (ES9) and using the probability of no exceedance. For $u\ge 2C_1$ test instead at height $(u/C_1) A$ with corresponding width $(u/C_1)^{1/\beta}W$ and duration prescribed by (ES4) rounded down. This duration is at least $T$, with comparable width by the first part of (ES5). By monotonicity of $m(d,\cdot)$, the new volume is at least $c (u/C_1)^{2/\beta} T W$. Consequently
$$
         T W\,\mathbb P(\omega>u A)\le C u^{-100/27}
                                  \quad(u\ge2C_1).           \tag{ES10}
$$
Only these large thresholds will be needed.

We spell out the use of [145 §2](../145-power-passage/proof.md). In integer bins of unit width test all subpieces from one bin $i$ to another $j$ at threshold $D_*$ in the expression $R_d/A+(\kappa'/2)|\Delta x|$. Probabilities are at most $C(D_*+|j-i|)^{-q}$ by (ES9). Take $D_*$ large enough for all row sums to be at most $1/2$. On a path cut successively when this expression first strictly exceeds $D_*$ from the last cut. The probability of at least $n$ such crossings on some path from a fixed bin is at most $2^{-n}$ by disjoint charged sets, the product bound and summation over the bin lists. With $\ell$ crossings the expression on the entire path is at most
$$
          D_*+(D_*+C+L)\ell+\sum_{y\text{ charged}}(\omega_y/A-L)^+
$$
by the bound on the overshoot at each last step and the triangle inequality. Take $L\ge2C_1$ sufficiently large.

For integer $l\ge2$ in the whole box $|x|\le4l$ of this slab, the sum of the nonnegative excess weights in this bound exceeds $\epsilon l$ with probability at most $C_\epsilon l^{1-100/27}$ for any fixed $\epsilon>0$ with $L$ large enough. Indeed (ES10) gives sum of means at most $\epsilon l/4$, sum of second moments $O(l)$ and probability $O_{\rho,L}(l^{1-100/27})$ that any exceeds $\rho l$. Cap at $\rho l$ and apply exponential Markov with parameter $K\log(l)/l=\lambda$. By Taylor expansion the log moment is at most $\lambda\epsilon l/4+C l\lambda^2 \exp(\lambda \rho l)$. Take $3K\epsilon/4>4$ and then $K\rho<1$. This proves the bound using only independent weights.

For a path witnessing the upper event in (ES5) at $\kappa=\kappa'/8$, split at the point farthest from its prescribed endpoint. The sum of absolute displacements is at least half the diameter. With dyadic $l\le z+\operatorname{diam}_x\pi<2l$ the two tested expressions sum to at least $c l$ and all sites are in the preceding box. Take $\epsilon<c/4$. At large $l$, except on the excess-weight event, one piece must have at least $c' l$ crossings. There are only $O(l)$ possible starting bins. Sum over $l\ge z/2$ using $100/27-1>8/3$. Smaller $z$ cost only a constant. This proves (ES5).

## 3. Lower scores

We first obtain a common error for the unrestricted best scores for all pairs. Take $h'=D_1h\le s$, $D_1\ge D_0$ large, and write
$$
      M=m(d,h')/m(d,h),\qquad L=T m(d,h')=M W,\quad
      u=h' L=D_1 M A.
$$
For $e_\pm=d\pm h'$ the two quantities $T|v(e_\pm)-v(d)|$ are between $cL$ and $L$, by (ES2) on the middle of each half interval. Also $M\ge c' D_1^\alpha$, so take $D_0$ sufficiently large for $W<c L/100$. We show
$$
 \mathbb P\left\{\min_{i,j}\max_{\pi:i\to j} R_d(\pi)<-C_2 u\right\}
                 \le C (D_1 M^{1-\beta})^{-p},              \tag{ES11}
$$
where $i,j$ range over the extreme cut unit windows.

Use [145 §4](../145-power-passage/proof.md) as follows. Take paths backwards from every $j$ in the arriving field at $e_+$ and forwards from every $i$ using the reversed field at $e_-$ (reverse time and negate station, omitting the original last site). The endpoint at the other cut is within $cL/4$ of its own nominal displacement with error at most the right side of (ES11) for each prescribed origin. Indeed in (ES8) at center $e_\pm$ use step $\rho=\delta h'$ with small fixed $\delta>0$, and in (ES7) use radius $2\rho$. By (ES2), $1+T m(e_\pm,2\rho)\le cL/100$ after decreasing $\delta$ and increasing the minimum width. The errors in (ES8) for radius $cL/5$ and in (ES7) at a constant times $h'L$ are at most
$$
                   C \left(\frac{B L^\beta}{h' L}\right)^p
                        = C(D_1 M^{1-\beta})^{-p}.
$$
Apply only at the extremes in each family and use order for a common tie rule. Outside the asserted error, every backward path then begins strictly to the right of the input window and every forward path ends strictly to the right of the output window. Their endpoints are within $3L$ of the common reference line in unscaled transverse coordinates.

On all relevant endpoint pairs in these enlarged windows, in each of the two fields and an arriving field at $d$, the centered stationary differences between the cuts are bounded by $C u$ with this same order of failure. Use (ES7) at its own velocity and radius $h'$ in each field, with $D\le C L$ by (ES2), once per field from the nearest center. Spatial corrections on both cuts to distance $6L$ have $p$-norm at most $C B L^\beta$. Changing the plane back to $d$ costs at most
$T h' m(d,h')+C h'L$. Changing the forward endpoint charges costs at most $2u$ outside probability $C L u^{-r}$, bounded by the error in (ES11) since $u\ge B L^\beta\ge\sqrt L$ and $p\le 11/5$. These estimates are unconditional, so no independence between the three fields is needed.

Recovery now bounds both chosen scores below by $-C u$. For each pair their paths meet by order. Exchange after a meeting. The complementary score is at most $C u$ by stationary domination at $d$, and the sum in the arriving convention is unchanged. This proves (ES11).

At each $F$ sufficiently large choose $D_1\ge D_0$ so $C_2 D_1 M=c_1 F$ with $c_1>0$ sufficiently small. This is always possible when $T/T_0$ exceeds a constant depending only on $F$. Indeed at $D_0$ the product is uniformly bounded by (ES2), and $s/h=(W/W_0)^{1-\beta}$ grows at a uniform positive power in $T/T_0$ by (ES5). Now (ES11) and the diameter penalty in (ES5) imply that every pair has a path of score at least $-c_1 F A$ confined to $|x|\le F$ except for probability at most $C F^{-p(1-\beta_*)}$. In fact a path leaving that strip has diameter at least $F-1$, so would violate (ES5) at $z=c_1 F$ if $c_1$ is sufficiently small. We used $D_1 M^{1-\beta}\ge(D_1 M)^{1-\beta}$ and $8/3>p(1-\beta_*)$.

## 4. Durations near the lower threshold

For completeness,
$$
       \sup_{T_0\le T\le C' T_0}\ \|Y_T^F\|_{5/2}\le C_{C'}
                                  \qquad(F\ge4).            \tag{ES12}
$$
Indeed all rounded straight paths lie in a common square of side $O(T)$ in the original lattice. The largest chain sum of absolute weights there costs at most $C T$ in $5/2$-norm. To see this, the count of distinct chain sites above threshold $z\ge1$ has $5/2$-norm at most
$$
         C[T\sqrt{p_z}+(T\sqrt{p_z})^{4/5}],\qquad
                    p_z=\mathbb P(|\omega|>z).
$$
By (T3) in [115](../115-tail/proof.md) the count tail at $l$ is at most $\min(1,(C T\sqrt{p_z}/l)^{2l})$. Sum above twice the numerator using geometric decay, retaining a factor $O(T^2 p_z)$ when that numerator is small. Integrate the norm bound over $z$ using $2r/5>1$ and add $O(T)$ for small weights. The plane also costs $O(T)$, and
$$
            T/A_T\le C' T_0/(s W_0)=C'/(s m(d,s))
                                \le C C' s^{-\nu-1}.
$$
This gives (ES12). Taking $C'$ as large as needed at fixed $F$ and letting $z$ tend to infinity in (ES6) proves that estimate with $a=p(1-\beta_*)>1$, covering smaller $F$ by a change of constant. This completes the proof. $\square$
