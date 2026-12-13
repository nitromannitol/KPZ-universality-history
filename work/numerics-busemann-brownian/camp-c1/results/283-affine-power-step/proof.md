# Improvement of a spatial power on finite affine slabs

Assume the real i.i.d. class of [117](../117-limits/proof.md) with absolute moment $r>5$ and subcritical top mass. For $\frac12<\beta<1$ write $(E_\beta)$ for the estimate, locally uniformly on the real line of labels with some $p>2$,
$$
                  \|Z_l^d\|_p\le C l^\beta\quad(l\ge1).
$$
Here $Z$ denotes the centered stationary spatial differences of 117. Throughout assume
$$
                        (E_\beta),\qquad r\beta>2+2\beta .
$$
On a fixed compact range of labels, enlarged by a fixed margin and allowing reflection, use
$$
           A(w)=C_0 w^\beta,\qquad h_w=A(w)/w
$$
with $C_0\ge1$ sufficiently large for [273](../273-variable-quantile/proof.md). This is possible by the dyadic maximum inequality from $(E_\beta)$, since $1/p<\beta$. Retain its $m(d,s),v(d),b(d)$. In particular, for some $\nu<\infty$,
$$
                       m(d,s)\ge c s^\nu\quad(0<s\le1) .          \tag{AP1}
$$
This follows for instance from [153](../153-spread/proof.md).

Choose $0<\tau<\min(1/10,1-\beta)$ so small that
$$
             (2+2\beta)(1+4\tau)+\tau<r\beta(1-\tau),
                  \qquad \gamma=\tau(\beta-1/2)/10 .
$$
For a large integer $k$ set
$$
     n=\lfloor k^{1-\tau}\rfloor,\qquad U=n^\beta,\qquad
          T_0=k^{(1+2\beta)(1+2\tau)},\qquad L=k^{\gamma/4}.
$$
Write $F^d$ for the affine evolution at label $d$ and use $X_k^d$ of [276](../276-affine-separation/proof.md) for its centered spatial differences. Hats indicate clipping the weights to $[-U,U]$, retaining the original slopes and planes.

**Theorem.** Fix $d$ in the compact. For every integer $1\le t\le T_0$ such that for some $k\le w\le k^{1+\tau}$,
$$
                              t m(d,h_w)\le w,                     \tag{AP2}
$$
we have
$$
     \mathbb E|\widehat X_k^d(t)|^2\le C k^{2\beta-18\gamma},
             \qquad
       \mathbb P(|X_k^d(t)|>k^{\beta-4\gamma})\le C k^{-c}         \tag{AP3}
$$
for a constant $c>0$. All hypotheses concern the original law.

## 1. A deterministic choice of a band

We record a general rule for use also at a later step. Take a label $a$ in the enlarged compact, $0<s\le1$, $s\ge k^{-2}$, and any fixed $\epsilon>0$. There exists $h$ with
$$
      c_\epsilon s k^{-\epsilon}\le h\le s/64,\qquad
                m(a,4h)\le C_\epsilon m(a,h).                     \tag{AP4}
$$
Indeed test $h=4^{-j}s/64$ for $0\le j\le\lfloor\epsilon\log_4 k\rfloor$. If every ratio exceeds $D$, then $m(a,h)$ at the last test is at most $D^{-\epsilon\log_4 k}$, using $m\le1$. This contradicts (AP1) at that test for fixed $D$ sufficiently large and then large $k$.

At integer length $l$ and threshold $u=s l$ use $a=d+s/8$ and this choice of $h$. Put
$$
      f_-=a-2h,\quad f_+=a+2h,\qquad
             d+s/16\le f_-<f_+\le d+s/4 .
$$
Suppose a slab of duration $S$ is used and the free-line scores at output zero are within $E$ of their planes at $a-2h,a-h,a+h,a+2h$. At the outer two slopes every choice $y_-,y_+$ of winning inputs then satisfies
$$
                    y_+-y_-\ge S m(a,h)-4E/h .                  \tag{AP5}
$$
Indeed the left input is at most the first secant of the score as a function of slope, hence at most $-S v(a-h)+2E/h$. The last secant bounds the right input below by $-S v(a+h)-2E/h$. This uses $b'=-v$ and convexity of the free-line maximum.

Suppose further that $y_+-y_-\ge D l$, with integer $D\ge4$, and that the centered affine differences at length $l$ on this slab are at most $u/4$ at the two outer slopes. For an arbitrary input $g$, if its centered output difference at $0,l$ relative to $d$ exceeds $u$, then at the earlier cut
$$
       g_z-g_{y_-}-d(z-y_-)>s(z-y_-)/16,\qquad z-y_-\ge D l      \tag{AP6}
$$
for some input $z$ winning at $l$. Indeed if $z\le y_+$ exchange of suffixes would bound the centered output by $(f_+-d)l+u/4\le u/2$. Otherwise test the two paths from $z,y_-$ with the affine input at $f_-$ and with $g$ respectively, as in [158 §3](../158-stationary-power/proof.md). The excess is at most $u/2+g_z-g_{y_-}-f_-(z-y_-)$. This proves (AP6). All assertions translate to any output pair, changing the origin of the affine lines by additive constants.


## 2. Simultaneous estimates for the clipped calculation

Take $N=\max(k,t)$. Use (CA2) of [282](../282-clipped-scores/proof.md) with $L$ above, at any polynomially many deterministic choices of label $f$ in the compact with margin, width $w'$ and integer duration $t'$ such that
$$
      n\le w'\le C k^{1+2\tau},\qquad
      1\le t'\le2N,\qquad t' m(f,h_{w'})\le w'.
$$
Indeed $U\le A(w')$, and
$$
             Lt'w'\mathbb P(|\omega|>U)
                 \le C k^{\gamma/4+(2+2\beta)(1+2\tau)-r\beta(1-\tau)}
                 \le C k^{-c_1}                                   \tag{AP7}
$$
for some $c_1>0$. The slope margin suffices since $h_{w'}\to0$ uniformly. Consequently outside an event of probability at most $C_Q k^{-Q}$, for $Q$ as large as desired, **all** such prescribed clipped free-line scores are within $L A(w')$ of their original planes. This includes use of any shorter duration from each prescribed start, and all start layers and output stations in $[0,2N]$ and $[-20N,20N]$ respectively, by the union bound with a sufficiently large exponent in (CA2). We specify the finite lists next.

First use $f=d$, $w'=3w$ at duration $2N$. This passes the duration test by (AP2), $m\le1$, $w\ge k$, and the decrease of $h_w$. Thus at every layer from the initial line every centered difference between allowed stations has absolute value bounded by $2L A(3w)$. For lengths $l\ge k^{1+2\tau}$ this is at most $k^\gamma l^\beta$ for large $k$.

We claim that for outputs in $[-14N,14N]$, $0\le q\le2N$,
$$
       \widehat F_{i+l}^d(q)-\widehat F_i^d(q)-dl
                           \le k^\gamma l^\beta\qquad (l\ge n). \tag{AP8}
$$
Use the following additional score tests, for every integer $n\le l\le k^{1+2\tau}$, only $O(1)$ labels per length. Set
$$
          u=k^\gamma l^\beta,\quad s=u/l,\quad a=d+s/8
$$
and choose $h$ by (AP4) with $\epsilon=\gamma/4$. Here $k^{-2}\le s\le1$ and $s\to0$ uniformly by the definitions. In particular $hl\ge c k^{3\gamma/4}l^\beta$. Fix $D$ so large that $D^{1-\beta}>16$. Set
$$
              S=\lceil 2D l/m(a,h)\rceil,\qquad w'=C_* l
$$
for a large fixed $C_*$. Use $f=a,a\pm h,a\pm2h$, duration $\min(S,2N)$. Indeed $h_{w'}\le h$ for large $k$, so
$$
         S m(f,h_{w'})\le(2D+1) l\,m(a,4h)/m(a,h)\le C_* l
$$
on choosing $C_*$ by (AP4). We have $E=L A(w')=o(hl)$ uniformly.

If (AP8) fails, take an offending pair. While its length is in the tested range consider first $q<S$. The raw spatial increment from the line at $d$ is at most the one from the line at $a$ on this slab. Indeed the one-step update on successive differences $J_i=H_{i+1}-H_i$ is
$$
             J_i\longmapsto J_i^+ -(-J_{i-1})^+ + W_{i+1}-W_i
$$
and preserves order. The two score tests at $a$ thus bound the centered difference relative to $d$ by $u/8+2E<u$. For $q\ge S$, apply (AP5) on the last $S$ layers, giving separation at least $D l$. The two outer affine differences on these layers have errors at most $2E\le u/4$. By (AP6) there is an offending pair at time $q-S$ with length $j\ge D l$, since
$$
             sj/16 = k^\gamma j^\beta(j/l)^{1-\beta}/16
                           > k^\gamma j^\beta .
$$
All pairs so obtained have endpoints among ancestors of the original pair, by construction. Hence they stay in $[-16N,16N]$, inside the range of the score tests. The duration strictly decreases at each step and the larger lengths were already excluded. This proves (AP8).

For the reverse inequality use the reflected evolution $\widehat F_{q-i}^d(q)$ as a function of $i$, with initial line at $-d$ and the reflected array. By symmetry of the shape, $b(-d)=b(d)+d$, $m(-d,h)=m(d,h)$, so (AP2) is unchanged. This gives the absolute bound on $[-11N,11N]$, since the reflected endpoints are within $14N$ there. At lengths $l<n$ in $[-10N,10N]$ write the increment as a difference of increments of lengths $n+l,n$ with a common left endpoint $n$ to the left of the pair. The absolute bound becomes $C k^\gamma n^\beta$.

## 3. Variance and transfer

Apply [281](../281-block-deletion/proof.md) with the clipped weights, box size $N$, $b=b(d)$. Besides the spatial tests just proved, take $w'=n$, $t'=n$, $f=d$ in the first paragraph of §2. This bounds all free-line tests in $C_n,C'_n$ by $L A(n)$. On the exceptional event each test has the deterministic bound $C N(U+1)$ by clipping. Choosing $Q$ large, we obtain
$$
                   \mathbb E(C_n+C'_n)^2\le C k^{2\gamma}n^{2\beta}.
$$
For $t\ge n$, (BD2) now gives
$$
      \mathbb E|\widehat X_k^d(t)|^2
           \le C(k/n) k^{2\gamma} n^{2\beta}
           \le C k^{2\beta-18\gamma}.
$$
For $t<n$ use the two free-line tests with $w'=n$ directly at the shorter duration, giving the same bound. Finally apply (CA3) at $(w,t,d)$ of (AP2) to the two prescribed outputs. By (AP7) and $L=k^{\gamma/4}$ the error probability is bounded by $C k^{-c}$ for some $c>0$. On equality of the scores the two centered differences agree. The second moment bound gives the remaining error $O(k^{-10\gamma})$ at the threshold in (AP3). $\square$

This argument uses only a probability estimate when returning to the original affine profile. In particular it makes no transfer of the variance bound by ignoring high weights.
