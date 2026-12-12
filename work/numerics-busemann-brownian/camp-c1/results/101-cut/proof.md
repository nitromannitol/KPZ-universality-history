# A bound at a fixed cut for both the displaced and the ordinary law

## 1. Statement

Take the i.i.d. bounded nonconstant law below critical top mass and the antidiagonal field $H$ of [94](../94-rectangles/proof.md), at any difference label $d$ in a fixed compact of the **whole real line**. In particular the bounds below on displaced mass require no exclusion of $d=0$. Write $J_j=H_{j+1}-H_j$.

Let $L,R$ be nonempty finite sets of stations with $\max L<\min R$. Let $G$ be the integer interval strictly between the two sets, $m=\#G\ge1$, $n=\max R-\min L$, $N=\#L+\#R$. Give the sites arbitrary real offsets $a_l$. Put
$$
        M_E(h)=\max_{l\in E}(h_l+a_l),\qquad
        X(h)=M_R(h)-M_L(h),\qquad X=X(H).
$$

At the cut carrying $H$ use all the displaced experiments of (AR2) in [94](../94-rectangles/proof.md). Write $\mathcal V$ for the nonnegative measure on these experiments, including the sum over sources, the integration with the two weights replaced by Lebesgue variables and the factor (AR1), **before** imposing any success constraint. In each experiment use $Q$ for the resulting profile, and $I,J$ for the two classes of outputs forced through the left and right marked stations. Thus $\mathcal D_{ij}$ is $\mathcal V$ restricted to $i\in I,j\in J$, acting on $Q$. Say that the two lists succeed if every maximizing site for $M_L(Q)$ is in $I$ and every one for $M_R(Q)$ is in $J$. Write $\mathcal V_{L,R}$ for the restriction to this success. It is finite since it is bounded by the sum of $\mathcal D_{ij}(1)$ over $L\times R$.

**Theorem 1.** Uniformly over these choices and offsets,
$$
 \begin{split}
  \mathcal V_{L,R}(1)+d^2 &\le C \sqrt{n/m}, \tag{C1}\\
  \mathcal V_{L,R}\{|X(Q)-z|\le a\}+d^2\,\mathbb P\{|X-z|\le a\}
       &\le C\left(\frac{a}{\sqrt m}+
                  \frac{\log^2(2+N)}{\sqrt a}\right)
               \qquad(a\ge1,\ z\in\mathbb R). \tag{C2}
 \end{split}
$$
One may replace $a$ on the right of (C2) by any larger number. For $m\asymp W$, $n\le W^P$ with $P$ fixed, and $0<\epsilon\le1$, the bound for a half-length $\epsilon\sqrt W$ is thus
$$
                       C_P(\epsilon+ W^{-1/6}\log^2(2+W)) \tag{C3}
$$
by taking $a=\max(\epsilon\sqrt W,W^{1/3})$. Constants may depend on the compact, the law and in (C3) the comparison constants. All data of the two lists and the center of the test interval may be fixed by independent later layers. This includes a deterministic time cut with two continuations to prescribed terminal sites. The offset lists may contain one value for each of their possible input sites, using the corresponding continuation score. There is no assumption on how many ties occur in a list.

## 2. An ordered test

We prove the following for any nondecreasing continuously differentiable $\phi$ with bounded derivative. Put $D=M_L((H_{l+1})_l)-M_L(H)$. Then
$$
 m\int \phi'(X(Q))\,d\mathcal V_{L,R}\ \le\
  \mathbb E\left[\left(\sum_{j\in G}(J_j-d)\right)\phi(X-D)\right]
            +d m\,\mathbb E[\phi(X-D)-\phi(X)]. \tag{C4}
$$
To prove it replace each maximum by $\lambda^{-1}\log\sum\exp(\lambda(h_l+a_l))$ and denote the resulting difference by $X_\lambda(h)$. The function $\phi(X_\lambda(h))$ is translation invariant with bounded partial derivatives. Apply (AR4) of 94 at $j\in G$ and sum. On each edge changing $j$ in the ordinary translation the left list has already moved by one site and the right list has not. Thus the left side of (AR4) summed over $G$ tends to the right side of (C4) by the error bound $\log(N)/\lambda$ for each smoothed maximum, using the first moments at fixed $G$.

Every derivative on the right list has nonnegative sign, while those on the left are nonpositive and their signs are reversed in (AR4). In a single displaced profile giving success, the gap $G$ is contained in $I\cup J$ since these intervals are consecutive and contain respective maximizers on the two sides. For $j\in G\cap I$ the total derivative over $R\cap J$ tends to $\phi'(X(Q))$ because all the right maximizers are in $J$. For $j\in G\cap J$ the negative of the sum over $L\cap I$ tends to the same quantity. Here the exponential weights concentrate on the maximizing set even with a tie. All other terms are nonnegative. By (AR2) all the terms at one source share this profile. Fatou's inequality proves (C4).

Take $\phi(t)=t$. Each list maximum changes by $d$ in expectation upon translation of its inputs, by stationarity of differences and centering of individual increments. Hence $\mathbb E D=d$ and the second term in (C4) is $-m d^2$. The variable $X-D$ can be centered by subtracting a deterministic constant at cost at most $C\sqrt n$ in second norm. In fact subtract the difference of the two deterministic maxima obtained by using the profile $h_l=dl$, shifting the left inputs as before. The remaining difference is bounded by twice the largest oscillation of $H_l-dl$ on the span of the two lists, which has this bound by (BL1) of [93](../93-bounded/proof.md) and dyadic summation. The centered sum over $G$ costs $C\sqrt m$ in second norm by the same estimate. Cauchy–Schwarz proves (C1).

## 3. Translation on a short interval

Choose $\phi'=\psi$ equal to one on $[z-a,z+a]$, vanishing outside $[z-2a,z+2a]$, with $0\le\psi\le1$ and Lipschitz constant at most $1/a$. Use a primitive with $|\phi|\le4a$. The first term on the right of (C4) is at most $C a\sqrt m$. We shall use
$$
             |\mathbb E[D\psi(X)]-d\,\mathbb E\psi(X)|
                       \le C\log^2(2+N)/\sqrt a. \tag{C5}
$$
For an integer $r\ge0$ let $D_r,X_r$ be the same tests with every profile input advanced by $r$ sites, retaining the same offsets. Write $B=\log(2+N)$. By (BL1) for the two signed axis blocks composing a centered antidiagonal increment,
$$
 \left\|\max_{l\in L\cup R}|H_{l+r}-H_l-dr|\right\|_2
                            \le C(\sqrt{r B}+B).
$$
Indeed use the $\max(4,B)$ moment of the maximum and sum those powers over the sites, using the individual bound $C(\sqrt{r q}+q)$ at moment $q$ from the two gamma tails. Therefore $\|D_r\|_2\le C B$ by stationarity and $\|X_r-X\|_2\le C(\sqrt{r B}+B)$ since the common $dr$ cancels. For an integer $k\ge1$,
$$
   \left\|\sum_{r=0}^{k-1}(D_r-d)\right\|_2
          \le C(\sqrt{k B}+B)
$$
by telescoping the translated left maxima and comparing at the original sites. All the variables $D_r\psi(X_r)$ have the same mean. Average for $r<k$ and replace $\psi(X_r)$ by $\psi(X)$, using Cauchy–Schwarz. The resulting bound on the left in (C5) is
$$
       C B(\sqrt{k B}+B)/a+C(\sqrt{k B}+B)/k .
$$
Take $k=\lceil a\rceil$. This proves (C5).

The Lipschitz bound on $\psi$ gives
$$
    |\phi(X-D)-\phi(X)+D\psi(X)|\le D^2/(2a).
$$
Use (C5) and $\|D\|_2\le C B$ in (C4), divide by $m$, and use that $\psi$ is at least the test indicator. This yields (C2), including for negative $d$. At $d=0$ the entire second term in (C4) vanishes, so in that case the bound on the displaced term alone improves to $C a/\sqrt m$ for **all** $a>0$.

## 4. Continuations and the limitation of this bound

Here is a precise application at a deterministic cut. Use two later terminal sites $F,G'$ and let $A_i,B_i$ be their raw passage values from station $i$ on the cut, omitting the cut weights. Require finiteness of both on $L\cup R$. On $L$ take offsets $A_i$ and on $R$ take $B_i$. For an ordinary sample suppose a winner for $F$ at the cut is in $L$ and a winner for $G'$ in $R$. For a displaced sample require also that the source be at or before the cut and successful for the two terminals in the sense of (AR2). Its full contribution at the cut is a restriction of $\mathcal V_{L,R}$ with the later weights fixed. In fact each winning origin in the restricted list is a global maximizing origin because the list attains the global maximum. Every optimizing ancestry from it extends to a terminal optimizer, so it belongs to the corresponding marked class. The value $X$ or $X(Q)$ then equals the raw height at $G'$ minus that at $F$.

In both cases this difference lies between the minimum and maximum of $B_i-A_i$ on $L\cup R$. Compare with the other terminal at the two chosen sites. If the oscillation of these continuation differences there is at most $2a$, (C2) bounds the displaced mass plus $d^2$ times the ordinary probability of these choices, conditional on the continuation data, using the midpoint as $z$. This uses independence of all the earlier profile differences and all the displaced experiments up to the cut from the later weights. At station $l$ the raw height at the cut can be pinned arbitrarily since only differences matter.

A time cut or a pair of lists selected after inspecting the earlier weights need not satisfy this conditioning. A union bound over many possible cuts or windows may overwhelm (C2). No assertion about that selection follows here.
