# Comparing two spatial variances by deleting a block

Use i.i.d. real weights of finite second moment, the arriving convention and deterministic affine input
$$
          H_i(0)=di,\qquad H_i(s+1)=\max(H_{i-1}(s),H_i(s))+W_i(s+1).
$$
Let $V_T(k)=\mathbb E(H_k(T)-H_0(T)-dk)^2$, $V_T(0)=0$. At fixed integer $N\ge2$ put
$$
  \mathcal B_N=\{(i,t): |i|\le 10N,\ 0\le t\le 2N\}.
$$
For integers $1\le n\le N$, real $b$, let $C_n$ be the largest of the following absolute values in this box, requiring all indicated endpoints to be in the box,
$$
 \begin{array}{ll}
 |H_{i+l}(t)-H_i(t)-dl| & (0\le l\le n),\\
 |H_i(n)-di-nb|.&
 \end{array}
$$
In the second row take all allowed stations. Also let $C'_n$ be the maximum of the second row over every block of $n$ consecutive layers in the box, starting that block with the same deterministic line at all stations. For this maximum only the **output** has to be in the spatial interval of the box. Thus it includes the second row of $C_n$.

**Theorem.** For $n,k\ge1$, $T\ge0$ integers with $T+n,k+n\le N$,
$$
              V_{T+n}(k+n)\le V_{T+n}(k)+C\mathbb E(C_n+C'_n)^2       \tag{BD1}
$$
with an absolute constant. This holds with $k=0$ as well. Consequently for $1\le l\le N$, $n\le t\le N$,
$$
               V_t(l)\le C(1+l/n)\,\mathbb E(C_n+C'_n)^2         \tag{BD2}
$$
The arbitrary centering $b$ can be chosen for the application. The estimates need no distributional bounds on paths or shapes.

The point of the comparison is that a maximum over ages of increments of size $n$ is used once per $n$ units of spatial length. There is no sum of moment costs over the ages.

## 1. Two mixed maxima

For $0\le m\le T$ use an independent ordinary continuation of $m$ steps to stations $0,k$ with price $\lambda$ added at $k$. Use $g_i,x$ of [150](../150-extra-layers/proof.md) and, as in [152](../152-affine-variance/proof.md),
$$
        C_m(l,r)=\max\{\max_{i\le x}(l_i+g_i),\,\max_{i>x}(r_i+g_i)\},
                         \qquad M_m(l)=C_m(l,l).
$$
At time $u=T-m$ on the affine chain independent of this continuation use
$$
       h_i=H_i(u),\quad y_i=H_i(u+n)-nb,\quad
                       p_i=H_{i+n}(u+n)-n(b+d).
$$
Consider the expectations of
$$
          N_m=C_m(y,h),\qquad P_m=C_m(h,p).
$$
All experiments at a given duration can use the same profiles and continuation. Each of $\mathbb E M_m(h)$ and $\mathbb E M_m(y)$ is independent of $m$. The profile $p$ has the same law as $y$, including the absolute heights, though its joint law with $h$ can differ.

For $m<T$ the difference $\mathbb E(N_m-N_{m+1})$ equals the mean sum of the two gains of (EL1) in 150, using the present $h,y$ at duration $m+1$, so the base age is $u-1$, and no further shift. In fact, to represent $N_m$, use one more new update for both the base and the advanced profiles from those ages. On the left it uses the weights of the advanced layer through $x$, on the right the weights at the earlier layer strictly to the right of $x$. These sets together give a product layer, independent of the base and the advanced profile restricted through $x$ before those updates. The latter profile uses the earlier layer only through $x$. Thus we can use a common extra independent layer $w$ and expand both sides. At predecessor $x$ both candidates are available, whereas for $N_{m+1}$ the continuation alone chooses between them, proving the assertion.

For clarity set $c_i=w_i+g_i$, $z_i=\max(c_i,c_{i+1})$, $a=c_x$, $a'=c_{x+1}$, $s=m+1$. With $h,y$ at this new age the gains are
$$
 \begin{split}
       G_m^+ &=\mathbf1_{a<a'}\left(y_x+a-
                      \max\{\max_{i<x}(y_i+z_i),\max_{i\ge x}(h_i+z_i)\}
                                                    \right)^+,\\
       G_m^- &=\mathbf1_{a>a'}\left(h_x+a'-
                      \max\{\max_{i\le x}(y_i+z_i),\max_{i>x}(h_i+z_i)\}
                                                    \right)^+ .
 \end{split}                                                     \tag{BD3}
$$
Unavailable pairs give zero, as in 150. All preference comparisons here and below omit null sets of prices, which is valid for arbitrary atoms. The same difference for $P_m$ is given by reflection and exchange of terminals, at price $-\lambda$ and slope $-d$. Explicitly reflect at time $u$ by $i\mapsto k-T+u-i$ and at time $u+n$ by $i\mapsto k-T+u+n-i$, and continue the corresponding reflections through the ordinary slab. The common deterministic height pin is $d(k-T)$. The reflected centering on the advanced left is $n(b+d)$, giving the original $p$. Thus after reflection the two short-increment bounds used below are identical up to enlarging the range of stations within $\mathcal B_N$.

## 2. The two separate couplings over ages

For the positive gains, use a single affine chain to time $T+n$ for all $s=1,\ldots,T$. At age $s$ the ordinary continuation from time $T+n-s$ gives $z_i$ including its first layer $w$, and $y=H(T+n-s)-nb$, $h=H(T-s)$. This has the required joint law for each summand in (BD3). At fixed price write $\mathcal L_s,\mathcal R_s$ for the two restricted scores in the **ordinary** chain using $y$ on both sides at that age. Both are nonincreasing in age since a suffix to a preferred terminal retains its preference. Their maximum $\mathcal M$ is fixed, and
$$
               \mathcal L_0=H_0(T+n)-nb,\qquad
               \mathcal R_0=H_k(T+n)-nb+\lambda .
$$
Restricted scores can take the value $-\infty$. At $a<a'$ the older boundary is $x-1$ and expanding one step yields
$$
       \mathcal L_{s-1}=\max(\mathcal L_s,y_x+a),\quad
       \mathcal L_s=\max_{i<x}(y_i+z_i),\quad
       \mathcal R_s=\mathcal R_{s-1}=\max_{i\ge x}(y_i+z_i).
$$
Thus a positive gain is at most the length of the drop interval $(\mathcal L_s,\mathcal L_{s-1}]$ inside $[\mathcal M-B,\mathcal M]$, where $B$ bounds $|y_i-h_i|$ in all the cones and ages. Indeed a strict drop forces the right score to equal $\mathcal M$, and the competing right maximum using $h$ is at least $\mathcal M-B$. All these intervals have disjoint interiors. A gain requires $\mathcal R_0-\mathcal L_0\in[0,B]$, a price range of length $B$. The same $B$ can be used at all prices. It follows that
$$
                     \int\sum_{m<T}G_m^+\,d\lambda\le B^2 .        \tag{BD4}
$$
We may take $B=C_n+C'_n$, since on any $n$-step cone the actual input differs from the line pinned at its output station by at most $C_n$ in that initial interval. The free-line score after subtracting the prescribed plane costs $C'_n$.

For the negative gains use instead the ordinary chain to time $T$ for both the base input $h=H(T-s)$ and its continuation. Evolve each such $h$ by the **same separate** independent block of $n$ layers to get $y$, subtracting $nb$. This is valid for each expectation and makes the restricted scores using $h$ on both sides monotone across ages. At $a>a'$ the right restricted score drops by removing the candidate $h_x+a'$ and the left score is unchanged. On a strict drop the left score equals the full maximum, and the left maximum with $y$ is within $B$ of it. As above the drop lengths cost at most $B$ in total and only a price interval of length $B$ can contribute, now with the left terminal winning. Here $B$ can be taken to be $C_n$ plus the counterpart of $C'_n$ for an independent sample using just one block. We obtain in expectation, including also the reflection,
$$
      \Sigma:=\int \mathbb E[N_0+P_0-N_T-P_T]\,d\lambda
                                           \le C\mathbb E(C_n+C'_n)^2 .
                                                                    \tag{BD5}
$$
For the reflected experiment all unreflected cones use stations between $-T$ and $k$. The translated advanced positions and any added $n$-step inputs stay within $10N$. The free-line test under reflection uses the unreflected $b$ and an output shifted by the duration of the block. Thus the bound in (BD5) uses just the stated box. In particular the two couplings for (BD4) and its counterpart need never agree on the unused blocks.

## 3. The endpoints of the comparison

Subtract the same expected reference $\mathbb E[M_m(h)+M_m(y)]$ at each endpoint of (BD5), and denote the resulting integrand before expectation by $K_m$. At $m=T$ the base profile is deterministic and $p,y$ agree in law independently of the continuation. We can therefore replace $p$ by $y$ in $P_T$ when taking this expectation. Now bound each mixed maximum above by the unrestricted maximum using the first profile for terminal zero and the second profile for terminal $k$. Denote the unpriced terminal outputs from profile $f$ by $\Phi_0(f),\Phi_k(f)$. Using the same $h,y$ throughout at this endpoint we obtain
$$
       \int\mathbb E K_T\,d\lambda
                   \le\mathbb E[(\Phi_0(y)-\Phi_0(h))
                                      (\Phi_k(y)-\Phi_k(h))]
                   \le \mathbb E (C'_n)^2 .                       \tag{BD6}
$$
For the first inequality integrate the four calls. At $z=\lambda+\Phi_k(h)-\Phi_0(h)$ and $D_i=\Phi_i(y)-\Phi_i(h)$ the integrand after the replacement and upper bound is
$$
             (z-D_0)^++(z+D_k)^+-z^+-(z+D_k-D_0)^+ .
$$
Its integral is $D_0D_k$. For the last bound use nonexpansion with $y-h$ from the first block of $n$ layers.

At $m=0$ put
$$
       A=h_0,\quad B=h_k-dk,\quad C_*=y_0,\quad D=p_k-dk .
$$
In the reference $M_0(y)$ the right term $y_k$ has the same expectation as $p_k$, and the centered difference to $y_0$ has second moment $V_{T+n}(k)$. Direct price integration gives
$$
  2\int\mathbb E K_0\,d\lambda
   =\mathbb E[(B-C_*)^2+(D-A)^2-(B-A)^2]-V_{T+n}(k)
   = V_{T+n}(k+n)-V_{T+n}(k)+2\mathbb E[(D-B)(C_*-A)] .         \tag{BD7}
$$
Here the last equality is the square identity with $(D-C_*)^2$ and the affine shift by $dn$. Each factor in the cross term is bounded in absolute value by $2C_n+C'_n$, by the $n$-step comparison in §2 and a further displacement of $n$ for $D-B$.

At both endpoints the price calculations are legitimate by finite second moments. In detail, write each unrestricted maximum as a constant plus a call in $\lambda+dk$, subtract the constant, the corresponding zero-strike call and the linear contribution of the random argument on the positive half-line. This gives an integrable remainder of integral half the square of the argument shift. The removed contributions cancel in expectation, since $p_k,y_k$ agree in law. At the older endpoint after substituting $y$ for $p$, the restricted expression coincides with the unrestricted expression outside a random price interval with endpoint magnitudes bounded by a finite sum of absolute inputs, offsets and ordinary path scores. The difference on that interval is bounded by such a sum as well. Indeed at extreme prices the winning origin for the favored full terminal strictly prefers that terminal and the competing group cannot win. Thus the extra cost is integrable.

Equations (BD5)–(BD7) give (BD1) with an absolute constant. For $k=0$ use the first row in the definition of $C_n$. For $n\le t\le N$ iterate at the same final time with spatial step $n$, using the first row for the last length at most $n$. This proves (BD2). $\square$
