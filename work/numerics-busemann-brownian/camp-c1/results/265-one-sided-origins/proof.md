# Origin barriers using only one side of a slope

Use the fields and locations of [264](../264-characteristic-center/proof.md). For a slope $d$, let $\mathcal I_j^d(t)$ be the set of maximizing input stations to output $j$ after $t\ge1$ steps. Write $Z_l^a=H_l^a(0)-H_0^a(0)-la$. The velocity $v$ is continuous, strictly decreasing and takes values in $(0,1)$ by [117](../117-limits/proof.md) and [149](../149-strict/proof.md).

**Theorem.** Let $0<h\le1$, $0\le\beta<1$, $B\ge1$, $p=1/(1-\beta)$, $W=(B/h)^p$. For the first estimate below require (AC1) of 264 just on $[d-h,d]$, for the second just on $[d,d+h]$, with the same numerical threshold $\epsilon_*$. Then
$$
 \begin{split}
    \mathbb P\{\min\mathcal I_j^d(t)<j-tv(d-h)-C_\beta W\}
                                                     &\le 1/20,\\
    \mathbb P\{\max\mathcal I_j^d(t)>j-tv(d+h)+C_\beta W\}
                                                     &\le 1/20.
 \end{split}                                                     \tag{OB1}
$$
For a quantitative variant suppose throughout the respective interval, with $q>1$,
$$
           \mathbb P(|Z_l^a|>u)\le (B l^\beta/u)^q
                             \qquad(l\ge1,\ u>0).
$$
Put $\gamma=\min(1,q/p)$. Then for $R>0$,
$$
 \begin{split}
     \mathbb P\{\min\mathcal I_j^d(t)<j-tv(d-h)-R\}
                          &\le C_{\beta,q} (W/R)^{\gamma/(1+p)},\\
     \mathbb P\{\max\mathcal I_j^d(t)>j-tv(d+h)+R\}
                          &\le C_{\beta,q} (W/R)^{\gamma/(1+p)} .
 \end{split}                                                     \tag{OB2}
$$
In particular the exponent is $1/3$ for weak second moments at the square root scale. For some $\beta<1$, $q>2$ the estimates hold locally without additional hypotheses by [158](../158-stationary-power/proof.md).

The coefficient on the velocity difference in these bounds is exactly one. This matters for proving a crossing when most of the velocity variation is concentrated on a short subinterval. There is no doubling assumption on the velocity variation.

## 1. Selecting an interval with controlled relative variation

It suffices to prove the first estimates. Set $a=d-h$ and
$$
             D(x)=R+t(v(a)-v(x))\qquad (a\le x\le d).
$$
Given any $0<\delta\le1/2$, there exist $x$ and $\rho>0$ with $[x-\rho,x+\rho]\subset[a,d]$ and
$$
          t m(x,\rho)\le\delta D(x),\qquad
          \rho\ge c_\beta\delta h(R/D(x))^{1/p}.              \tag{OB3}
$$
To see this, start at $y=a$ and test an interval to its right of length $2c_\beta\delta h (R/D(y))^{1/p}$. If $D$ at the right end is at most $(1+\delta)D(y)$, use the midpoint and half-length. The variation condition follows since $D$ is nondecreasing and the radius condition since $D(y)\le D(x)$. Otherwise continue from the right endpoint. The total length tested through any first success is at most
$$
     2c_\beta\delta h\sum_{l\ge0}(1+\delta)^{-l/p}\le h/2
$$
on choosing $c_\beta$ sufficiently small. This same bound holds for every finite part consisting of failures and the next attempted interval. Hence all tests fit. They cannot fail indefinitely since $D\le R+t$. This proves (OB3).

## 2. Probabilities

With common weights, both the minimum and maximum winners are nondecreasing as the label increases. Indeed the objective on the input changes by a nondecreasing function of that station. An order violation forces equality in both optimality tests and leaves both choices winners for both labels, which excludes a strict reversal of either extreme. Thus if the first event of (OB2) occurs, some winner at $x$ in (OB3) lies below
$$
                    j-tv(a)-R=j-tv(x)-D(x).
$$
The centered scale in (AC2) at $x$ satisfies
$$
         \frac{(B/\rho)^p+t m(x,\rho)}{D(x)}
                      \le C_\beta\delta^{-p} W/R+\delta .
$$
Choose $\delta$ sufficiently small fixed, then $R=C_\beta' W$ sufficiently large, to make the radius in (AC2) less than $D(x)$. This proves (OB1).

Under the stronger tail hypothesis, (AC1) holds with $B$ increased by $\epsilon_*^{-1/q}$. To quantify the error outside the median shift use (MC1) of [263](../263-median-origin/proof.md) as in 264. For every $D_0$ exceeding a large enough multiple depending on $\beta,q$ of $(B/\rho)^p+t m(x,\rho)$, the probability of an origin deviating beyond $D_0$ from its characteristic center at $x$ is at most
$$
       C_{\beta,q}\left[
           \frac{t m(x,\rho)}{D_0}
                    +\left(\frac{(B/\rho)^p}{D_0}\right)^{q/p}
                         \right].                               \tag{OB4}
$$
Indeed use length $\lfloor D_0/192\rfloor$, step $\rho/2$, and the given $q$th-power tail to bound both spatial terms, with a finite integrated constant since $q>1$. For smaller $D_0$ enlarge the constant to use probability one, valid also for lengths below one. Take $D_0=D(x)$. The right side is at most
$$
                C_{\beta,q}\big[\delta+
                         (\delta^{-p} W/R)^{q/p}\big].
$$
For $W/R$ small choose $\delta=(W/R)^{1/(1+p)}$ and otherwise use probability one. This gives the first claim of (OB2). The other direction follows by reflecting the two physical axes, which sends label $d$ to $-d$, station $i$ on cut $t$ to $t-i$, and $v(d)$ to $1-v(d)$. The spatial tail is the same with opposite sign after translation.

## 3. A crossing for two arbitrary inputs on a common slab

Take slopes $a<b_*$ and $0<h<(b_*-a)/2$, $h\le1$. Draw stationary input differences for these labels, with any dependence between them, independently of the common slab. Take outputs $j+k$ at label $a$ and $j$ at $b_*$, $k\ge1$. Assume the quantitative hypothesis on $[a,a+h]$ and $[b_*-h,b_*]$. Write
$$
              \Delta_*=v(a+h)-v(b_*-h)>0,\qquad
                     E=t\Delta_*-k>0 .
$$
Except with probability at most $C_{\beta,q}(W/E)^{\gamma/(1+p)}$, all such pairs of winners intersect and the full output increments satisfy
$$
       H_l^a(t)-H_i^a(t)
                 \le H_l^{b_*}(t)-H_i^{b_*}(t)
                           \qquad(j\le i<l\le j+k).           \tag{OB5}
$$
In fact apply (OB2) with $R=E/2$. The largest origin of the $a$ winner to $j+k$ lies weakly to the left of the smallest origin of the $b_*$ winner to $j$. For any $i<l$ in the interval the same bound holds by monotonicity of the extreme winners in the terminal station separately in each system. The order of the terminals forces intersection, and exchanging the tails using each prefix in its own input proves (OB5). This also holds with error $1/10$ under (AC1) alone when $E\ge2 C_\beta W$, by (OB1). $\square$
