# Two windows with only a finite range of variance bounds

Use the stationary fields and the real i.i.d. law of [117](../117-limits/proof.md), with moment of order $r>5$ and subcritical upper atom. Use strict concavity of [149](../149-strict/proof.md). Write $H_i^e(u)$ for the profile at time $u$ and slope $e$, $Z_i^e(u)=H_i^e(u)-ei-b(e)u$, $v(e)=-b'(e)$ and $m(d,h)=v(d-h)-v(d+h)$. Work on a compact slope interval with the customary enlargement. No (UM1) or doubling is assumed here.

Take $0<h\le1$ within this enlargement and integer $t\ge1$. Put
$$
 \begin{split}
 B&=1+\sup_{\substack{|e-d|\le h\\1\le k\le 4t+4}}\sqrt{V_e(k)/k},
      \qquad L=\log(2+t),\qquad D=1+t m(d,h),\\
 U&=B^2 L^3/h+B L\sqrt D,\qquad j=\lfloor t v(d)\rfloor,\qquad
 X_i^e=Z_{i+j}^e(t)-Z_i^e(0).
 \end{split}
$$
The number $B$ is always finite by the one-edge moments. It measures only spatial variance on these scales.

**Theorem.** Uniformly in these data,
$$
                 \sup_{|e-d|\le h/2}\mathbb E|X_0^e|\le C U .  \tag{VW1}
$$
If $Y$ ranges over all maximizing inputs at time zero to station $j$ at $t$ with slope $d$, then
$$
      \mathbb P(\max_Y |Y|>R)\le C\left(\frac{B^2}{h^2R}
                                      +\frac{U}{hR}\right)
                                     \quad(R\ge8D).
                                                               \tag{VW2}
$$
Consequently
$$
                      t\le C U^2 (D+U/h) .                     \tag{VW3}
$$
In particular, if only the variance part of (VD1) of [215](../215-variance-doubling/proof.md) holds locally uniformly on an open set, then locally uniformly for small $h$,
$$
                       m(d,h)\ge \frac{c h^2}{\log^6(2/h)}.     \tag{VW4}
$$
This gives local Hölder continuity of $f'$ of every order below $1/2$ on the corresponding fractions. The logarithms here do not give the doubling part of (VD1).

## 1. The tilt at a fixed station

Use the coupling of [117](../117-limits/proof.md) for the three labels $e,e\pm\rho$ in $[d-h,d+h]$. At the maximizing input $Y$ for label $e$ and output $j$ compare with the same path for $e+\rho$. Thus
$$
        H_Y^{e+\rho}(0)-H_Y^e(0)
                  \le H_j^{e+\rho}(t)-H_j^e(t).
$$
The input difference of profiles is nondecreasing in station. On $Y\ge R$ with integer $8D\le R\le t$, substitute $R$ for $Y$ on the left. Subtract the difference at station zero on the input cut. The resulting left side has mean $\rho R$ and centered second norm at most $2B\sqrt R$. The right side equals
$$
          X_0^{e+\rho}-X_0^e+\rho j+t(b(e+\rho)-b(e)),
$$
whose deterministic part has magnitude at most $\rho D$. On $Y\le -R$ use $e-\rho$ in the same comparison, the difference now nonincreasing. Hence
$$
  \mathbb P(\max_Y |Y|\ge R)\le
        C B^2/(\rho^2 R)+
               C\sum_{a=e,e\pm\rho}\mathbb P(|X_0^a|>\rho R/8).    \tag{VW5}
$$
Here and below the maximizing inputs in a test use its own label. For $R>t$ the left side is zero. This step needs no spatial maximum estimate. It works equally at $i+j$ relative to $i$ by stationarity.

## 2. The mean at the characteristic

On either cut and for $1\le R\le t$, dyadic subdivision gives
$$
       \left\|\max_{|u|\le R}|Z_{i+u}^e-Z_i^e|\right\|_2
                                      \le C B L\sqrt R .          \tag{VW6}
$$
At each dyadic depth the sum of second moments over the partition is at most $C B^2 R$, rounding the interval length up to a power of two first. Sum the second norms of the level maxima through the final single-step partition. Also $\|X_{3R}^e-X_0^e\|_2\le C B\sqrt R$ by the two fixed endpoints.

Take the two windows of input radius $R$ about $0,3R$ for outputs $j,j+3R$, with the lower-parent rule in the stationary recursion. When both origins are in the windows, the paths are disjoint since a meeting implies identical origins. Use [92, Lemma 4.2](../92-full/tex/paths.tex) for disjoint occurrence of strict ordinary score tests with either one of these windows and its specified output. Here scores omit the start and subtract the plane for $e$. For any $y\in\mathbb R$, $z>0$, let $P_e(y)=\mathbb P(X_0^e>y)$. We have
$$
 \begin{split}
    P_e(y+2z)
     \le P_e(y-z)^2+C B^2 L^2 R/z^2
      +C{\bf1}_{R<t}\left(B^2/(\rho^2 R)+
              \sum_{a=e,e\pm\rho}\mathbb P(|X_0^a|>\rho R/8)\right)
 \end{split}                                                    \tag{VW7}
$$
for $8D\le R\le t$ and also for $R=t$ without the lower restriction. Indeed if $X_0^e>y+2z$ then away from the error on the difference at the two outputs both exceed $y+z$. Remove the random input corrections at cost at most $z$ on (VW6)'s high probability event. The disjoint ordinary events each have probability at most $P_e(y-z)$ plus the same spatial error, by testing their paths in the stationary evolution. No independence of stationary inputs is needed. At $R=t$ all feasible origins are in the respective windows.

Let $m_e$ be any median of $X_0^e$. For $u>0$ take
$$
            z=u/48,\qquad R=\min(t,\lceil8D+8K u/\rho\rceil)
$$
with $K\ge1$ fixed below. Both tails $P_e(m_e+u)$ and $1-P_e(m_e-u)$, denoted separately by $p(u)$, satisfy
$$
 p(u)\le\tfrac23 p(15u/16)+
 C B^2 L^2\,\min(t,9D+8K u/\rho)/u^2
 + C{\bf1}_{R<t}\left(B^2/(\rho^2 R)
                 +\sum_{a=e,e\pm\rho}\mathbb P(|X_0^a|>K u)\right).
                                                               \tag{VW8}
$$
For the upper tail use $y+2z=m_e+u$ in (VW7), with the squared tail based at $15u/16$. For the lower tail take $y-z=m_e-u$ instead. Then $p(u)\le1/2$ since $u>0$, and $1-(1-p(u))^2\ge 3p(u)/2$. These arguments also cover atoms.

Put $u_0=B L\sqrt D+B^2 L^3/\rho$. Integrate (VW8) over $[u_0,\infty)$ and use the trivial bound below. The first term costs at most $(32/45)\int_0^\infty p(u)\,du$. Up to $t$ the spatial terms after integration cost at most
$$
        C_K B^2 L^2(D/u_0+(1+\log t)/\rho)\le C_K u_0 .
$$
This uses $R\ge8K u/\rho$ when $R<t$. Beyond $t$ the window is capped since $\rho\le2$, so the only spatial error costs at most $C B^2 L^2 t/\max(t,u_0)\le C u_0$ with an enlarged constant. The other tail terms cost at most $C K^{-1}\sum_{a=e,e\pm\rho}\mathbb E|X_0^a|$. All integrals are finite beforehand by the one-edge estimates. By centering, $\mathbb E|X_0^e|\le2\mathbb E|X_0^e-m_e|$. Choose $K$ large so after absorption the coefficient on the supremum over the three labels is at most $1/8$.

Use nested intervals $|e-d|\le h(1-2^{-l})$ for $l\ge1$ with $\rho=h2^{-l-1}$ at each step. The costs $C_K u_0$ grow by at most a factor two per step, and the terminal contribution decays to zero by the uniform finite first norms at fixed time. This proves (VW1). Using (VW5) at $e=d,\rho=h/2$ gives (VW2) by Markov, rounding $R$ up for the strict event.

## 3. A lower estimate on the time fluctuation

Use the marking test of [139 §1](../139-one-moment/proof.md). Take $R=\lceil C_0(D+U/h)\rceil$ for fixed $C_0$ large. By (VW1)–(VW2), with probability at least $3/4$ the selected ancestor is in $[-R,R]$ and $|X_0^d|\le C_0 U$. At each positive-time site of the output cone let $I_z$ be the indicator that the selected ancestor there is in the same interval. It is determined before its own layer's fresh weights. In this cone set
$$
               Y_*=\sum_z I_z(\omega_z-\mathbb E\omega).
$$
By orthogonality and translation of the ancestors, $\mathbb E Y_*^2\le C t R$. Indeed in each layer the sum of the marking probabilities over the entire line equals $2R+1$ by summing the translated probabilities of the displacement.

Use $\psi$ the identity clipped at $\pm 2C_0 U$. By the subcritical test in [93 §4](../93-bounded/proof.md) there are fixed $a_0<a_1$ with $\mathbb P(\omega\ge a_1)>0$ for which except on probability $C e^{-ct}$ every path to the specified output uses at least $c t$ weights below or equal to $a_0$. That test concerns only the Bernoulli indicators above $a_0$ and follows for this law by taking their probability below $p_c$. On the indicated good event all these sites on the selected path are marked. In each summand of $\mathbb E Y_*\psi(X_0^d)$ use an independent resampling at that site and half the product of changes times the mark. The mark is unchanged and the product nonnegative. At the specified low sites resampling to at least $a_1$ raises the attained height by at least $a_1-a_0$, also after clipping the test for $C_0$ large. This resampling probability is fixed independently of the old data. Therefore
$$
                 c t\le\mathbb E Y_*\psi(X_0^d)
                                    \le C U\sqrt{tR}
$$
for large $t$. Increasing constants at bounded durations proves (VW3).

Suppose now $B\le B_0$ uniformly. Write $\ell=\log(2/h)$ and $t=\lceil K_0 h^{-4}\ell^9\rceil$. If $D\le h^{-2}\ell^3$, then $L\le 6\ell$ for small $h$ at fixed $K_0$, and $U\le C h^{-1}\ell^3$ with $C$ independent of $K_0$. Consequently $U^2(D+U/h)\le C h^{-4}\ell^9$, contradicting (VW3) when $K_0$ is fixed sufficiently large. Thus $D>h^{-2}\ell^3$, proving (VW4). For any $\nu>2$ this gives $m(d,h)\ge c_\nu h^\nu$ locally. Taking the center and half difference of two nearby slopes and inverting $v$ proves the Hölder assertion. $\square$
