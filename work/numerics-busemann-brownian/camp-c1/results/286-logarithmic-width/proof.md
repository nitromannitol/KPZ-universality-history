# A comparison between two widths with logarithmic losses

Use the i.i.d. class and notation of [284](../284-stationary-power-gain/proof.md), with $r>5$. Put $\bar\beta=5/6$, take a compact range of labels, and allow a fixed enlargement and reflection for constants. Take any $A$ satisfying (VQ1)–(VQ2) of [273](../273-variable-quantile/proof.md) with $\beta=\bar\beta$, on an interval $I$ in this range with the required fixed small error. Write $h_w=A(w)/w$. Throughout put $\ell=\log k$ for large integers $k$.

**Theorem.** Fix $b_0,\eta>0$ and an integer $D\ge4$. Suppose
$$
 \begin{gathered}
          [d-3k^{-1/20},d+3k^{-1/20}]\subset I,\qquad
            k^{99/100}\le n\le k,\quad n\text{ integral},\\
          A(k)\le k^{11/12},\qquad
          k^2 A(k)^2\ell^{110}\le A(n)^r,\qquad
                  \ell^{31}\sqrt{k/n}\,A(n)\le A(k).
 \end{gathered}                                                   \tag{LW1}
$$
Then for $k$ sufficiently large and $b_0 A(k)\le u\le k^{1-1/20}$,
$$
        \mathbb P(Z_k^d>u)\le\eta+
             \mathbb P\{\exists j\ge Dk:\ Z_j^d>u j/(16k)\}.      \tag{LW2}
$$
The cutoff for $k$ is independent of $A,I,d,n,u$. The fixed numbers in the logarithmic powers are chosen for slack.

## 1. Two preliminary estimates

For $k^{-2}\le s\le1$, within the compact range with enlargement, there exist $a,h$ with
$$
  c s/\ell\le h\le s/64,\qquad
  [a-2h,a+2h]\subset[d+s/16,d+s/4],\qquad
                     m(a,4h)\le C m(a,h).                        \tag{LW3}
$$
Indeed take $h=c_1s/\ell$ and centers spaced $2h$ apart on the grid through $d+s/8$. The initial central mass is at least $c h^\nu$ by (AP1) of [283](../283-affine-power-step/proof.md). If the mass within $4h$ of a center exceeds ten times the mass within $h$, one of the five centers up to two grid steps away has mass within $h$ exceeding twice the latter mass. Move to that center. There can be at most $C_\nu\ell$ moves by the initial bound and total mass at most one. Here $C_\nu$ is fixed large and $k$ sufficiently large for fixed $c_1$. Choose $c_1$ sufficiently small that these steps stay within $s/32$ of the initial center. This proves (LW3). Thus (AP5)–(AP6) for a threshold $s$ times the length apply with these $a,h$ as soon as their slab requirements are met. Their proofs need only the displayed containment and $a$ in that same interval.

Set $L=\ell^{24}$ and $U=A(n)$ and clip both tails at $U$. For deterministic tests with
$$
   1\le t'\le k A(k)^2\ell^{56},\quad
   n\le w'\le k\ell^{21},\qquad
   t' m(f,h_{w'})\le w',\qquad
                       [f-2h_{w'},f+2h_{w'}]\subset I ,          \tag{LW4}
$$
the probability that a clipped affine score from a fixed time to a fixed station at duration through $t'$ lies outside $L A(w')$ of its original plane is $O_Q(k^{-Q})$ for every fixed $Q$. Here we may also test the reflected interval with its reflected estimates. Indeed
$$
       Lt'w'\mathbb P(|\omega|>U)
                        \le C k^2 A(k)^2\ell^{101} A(n)^{-r}
                        \le C\ell^{-9}.
$$
Moreover $U\le A(w')$ and
$$
          h_{w'}\le h_n\le (k/n)^{1/2}h_k
                        \le k^{-1/12+1/200}.
$$
Use the proof of (CA2) of [282](../282-clipped-scores/proof.md). In §1 there the ratio of the target threshold $L/100$ to the initial quantile is at least $c L^{1-\bar\beta}$. The repeated factor-four splitting and squaring give an error at most $\exp(-c L^{(1-\bar\beta)/2})$, up to fixed factors. The analogous ratio in §2 is at least $c L$, giving at least the same decay. The exponent of $L$ is $1/12$, so this beats every inverse polynomial in $k$, including the polynomial counts of tests inside that proof. This proves the assertion. At any one prescribed final station and duration the alteration probability in (CA3) is $o(1)$ by this same argument and $L^{1-2/\bar\beta}=o(1)$.

For the reflection in this argument, the maximum in (VQ2) over both orientations has unchanged law at the reflected label after reversing station order and exchanging axes. Equivalently reflect all the tests of 273 and 282.

## 2. Affine spatial estimates at the inner width

Take
$$
 |f-d|\le k^{-1/20},\quad k\le w\le k\ell^{19},\qquad
 k\le t\le k A(k)^2\ell^{55},\qquad t m(f,h_w)\le w .
$$
Write $\widehat F^f$ for the clipped evolution from the line of slope $f$ at time zero. We claim, off probability $O_Q(k^{-Q})$ for every $Q$, that for all $0\le q\le t$ and all pairs of stations in $[-3t,3t]$,
$$
        \left|\widehat F_{i+n}^f(q)-\widehat F_i^f(q)-fn\right|
                                              \le\ell^{30} A(n). \tag{LW5}
$$

Here are the uniformity details for using the proof of (AP8). Check the positive side from all pairs in $[-4t,4t]$ of lengths $l\ge n$, at thresholds $\ell^{30} A(l)$. All subsequent ancestral tests are inside $[-5t,5t]$. Use (LW4) at slope $f$, width $3w$, duration $t$. The two scores of any pair give a bound $2L A(3w)$ for every $q\le t$, sufficient for $l\ge k\ell^{20}$. For $n\le l\le k\ell^{20}$ use
$$
     s=\ell^{30} A(l)/l,\quad [a-2h,a+2h]\subset[f+s/16,f+s/4]
$$
with (LW3) centered relative to $f$. We have $s\ge k^{-2}$ and $s=o(k^{-1/20})$ by the bound for $h_n$. Choose a fixed large integer $D_1$ with $D_1^{1-\bar\beta}>16$ and set
$$
          S=\lceil 2D_1 l/m(a,h)\rceil,\qquad w'=C_* l .
$$
Take tests at $a,a\pm h,a\pm2h$ of duration $\min(S,t)$ and all shorter durations from all required start times. Indeed $h\ge c\ell^{29} A(l)/l$, giving $h_{w'}\le h$ and $L A(w')=o(hl)$. The duration times the tested velocity spread is at most $(2D_1+1)l\,m(a,4h)/m(a,h)$, at most $w'$ by a fixed large choice of $C_*$. The width is within (LW4) for large $k$, as are the labels including their margins by (LW1). The total number of tests is polynomial since $A(k)\le k^{11/12}$.

For a violation of the positive bound at time $q<S$ use order in the label from the line at $f$ to that at $a$ and the two score tests at $a$. This rules out a violation as in 283. At $q\ge S$ use (AP5) with separation at least $D_1 l$, then (AP6) on the last $S$ layers. The earlier pair has length $j\ge D_1l$ and excess above $sj/16>\ell^{30}A(j)$ by the upper growth power. The decreasing-time iteration cannot reach a violation. Reflecting as in 283, the original interval $[-3t,3t]$ is sent inside $[-4t,4t]$, giving (LW5).

Write $X_k^f(t)$ for the affine spatial excess of length $k$ as in 283. For multiples of $n$ through $\lceil k/n\rceil n\le2k$, all the path tests of [285, (SD1)](../285-spatial-deletion/proof.md) fit the station interval of (LW5). Indeed the path stations lie between $-t$ and $2k$, and the extra displacement costs at most $n\le k\le t$. Each test has deterministic bound $C t(U+1)$, also polynomial. Thus (SD1), starting at length $n$ and using monotonicity to round up, gives
$$
          \mathbb E|\widehat X_k^f(t)|^2
               \le C (k/n)\ell^{60} A(n)^2\le C A(k)^2\ell^{-2}.
$$
At $w,t,f$ the two prescribed terminal scores for the original law agree with the clipped ones except with probability $o(1)$ by §1. Hence for every fixed $c_2>0$,
$$
                    \mathbb P(|X_k^f(t)|>c_2 A(k))=o(1)          \tag{LW6}
$$
uniformly in this range.

## 3. The final test

Take $s=u/k$ and the band in (LW3) relative to $d$. Now $h\ge c b_0 h_k/\ell$. Use the original law and set
$$
          W=k\ell^{18},\qquad w=C_*W,\qquad
                              t=\lceil 2D W/m(a,h)\rceil .
$$
Here $h_W\le \ell^{-3}h_k=o(h)$ by the upper growth ratio. Thus (VQ7) of 273 gives $m(a,h)\ge c A(W)^{-2}$, and
$$
        k\le t\le C W A(W)^2
                          \le C k A(k)^2\ell^{48}\le k A(k)^2\ell^{55}.
$$
At all four slopes $f=a\pm h,a\pm2h$ the time test passes at $w$ for a sufficiently large fixed $C_*$, by (LW3) as in §2. They lie within $k^{-1/20}$ of $d$, and the label margins for the tests are contained in $I$. At output zero the absolute score errors relative to the planes are bounded by $C_\eta A(w)=o(hW)$ for all four slopes off probability $\eta/2$, by the second line of (VQ4) and (VQ5) of 273. Thus (AP5) gives the separation $D k$. At the two outer labels the spatial error at length $k$ is at most $u/4$ off probability $\eta/2$ by (LW6) with $c_2=b_0/4$. Use stationary input independent of the slab and (AP6), then translate by the slab-selected left origin as in [284 §1](../284-stationary-power-gain/proof.md). This proves (LW2). $\square$
