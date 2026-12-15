# Supporting proofs for counterexamples and array reductions

*Notes accompanying `CANDIDATES.md`, 15 December 2026. Every statement is labeled as proved, conditional (stating on what), or heuristic.*

---

## 1. Sharpening the strip counterexample (proved)

Let $\mu_{\mathrm{ord}}$ and $\mu_{\mathrm{spec}}$ be the two bounded smooth laws of `KPZ-universality-history/agents/astra-universality/results/microscopic.tex` (pp. 2-3, lines 116-124): each is the law of $Y+W$, where $W$ has smooth symmetric density $g^2$ supported on $[-1/4,1/4]$ with $\int g^2 = 1$, and independently $Y$ has mean $0$ and variance $256$, taking $(1, -256)$ with probabilities $(256/257, 1/257)$ under $\mu_{\mathrm{ord}}$ and $(16, -16)$ with probabilities $(1/2, 1/2)$ under $\mu_{\mathrm{spec}}$. Both laws are bounded, smooth, mean zero, and have the same variance.

Consider directed arrival scores on $\mathbb{Z}^2$ with steps $(0,1),(1,1)$, using either the maximum or the log-sum-exp aggregation. Fix even $n$ and an even integer $\ell \in [2, n]$. Assign $\mu_{\mathrm{spec}}$ to the strip
$$S_\ell = \{(x,t)\in\mathbb{Z}^2 : 1 \le t \le \ell,\ |2x - t| \le 1\},$$
and $\mu_{\mathrm{ord}}$ to all other sites. Note that $S_\ell$ has $1$ site at each even $t$ and $2$ sites at each odd $t$, so $|S_\ell| = 3\ell/2$.

### Part A: Failure of tightness after any deterministic centering for $\ell = 2\lfloor n^{2/3}\omega_n/2\rfloor$ (proved)

Let $\omega_n \to \infty$ arbitrarily slowly with $\omega_n = o(n^{1/3})$, and set $\ell = 2\lfloor n^{2/3}\omega_n/2\rfloor$.

1. Every step of `microscopic.tex` lines 130-143 holds unchanged with this $\ell$. Specifically, let $F_j = G(j,\ell; n/2, n)$ for $0\le j\le \ell$. By concavity and symmetry of $\mathbb{E} F_j$, $\max_j \mathbb{E} F_j = \mathbb{E} F_{\ell/2}$. Changing one layer of ordinary weights changes each $F_j$ by at most $300$, so McDiarmid's inequality and a union bound give
   $$\mathbb{P}\!\left(\max_{0\le j\le \ell} F_j > F_{\ell/2} + \ell/4\right) \le C(\ell + 1)\exp\!\left(-c\ell^2/n\right).$$
   Since $\ell^2/n \asymp n^{1/3}\omega_n^2 \gg \log n$, this probability tends to $0$.
2. On the first $\ell$ layers, taking the unique site of $S_\ell$ at even times and the better of the two sites of $S_\ell$ at odd times gives a path to $(\ell/2,\ell)$ whose score is a sum of $\ell/2$ independent bounded two-step gains of mean at least $8$: at each even step $Y$ has mean $0$ and $W$ has mean $0$; at each odd step $\max(Y_1, Y_2)$ takes $16$ with probability $3/4$ and $-16$ with probability $1/4$ (mean $8$), and the selected $W$ has nonnegative mean. By the law of large numbers, this score is at least $7\ell/2$ with probability tending to $1$.
3. Any path from $(0,0)$ to $(n/2,n)$ using at most $\ell/16$ sites of $S_\ell$ earns at most $(5/4)\ell + (65/4)(\ell/16) < (9/4)\ell$ over the first $\ell$ steps. Including the factor $2^\ell$ for the number of prefixes (for log-sum-exp) and $\ell/4$ from step 1, all such prefixes combined contribute at most $F_{\ell/2} + (9/4 + \log 2 + 1/4)\ell < F_{\ell/2} + 13\ell/4$. Hence with probability tending to $1$, every maximizing path uses more than $\ell/16$ sites of $S_\ell$, and in log-sum-exp these paths carry mass at least $1 - e^{-\ell/4}$.
4. Shift all $W$'s on $S_\ell$ by $d_n = n^{-1/3}\omega_n^{-3/4}$. By the Hellinger distance calculation in `microscopic.tex` line 149, the total variation distance between the original and shifted product laws is at most
   $$\sqrt{|S_\ell|}\, d_n \|g'\|_2 \le C (n^{1/3}\omega_n^{1/2})(n^{-1/3}\omega_n^{-3/4}) = C \omega_n^{-1/4} \longrightarrow 0.$$
   In the coupled sample, on the high-probability event of step 3, the score increases by at least
   $$d_n \ell/16 + \log(1 - e^{-\ell/4}) \ge c n^{1/3} \omega_n^{1/4} \gg n^{1/3}.$$
   Therefore $(G(0,0; n/2, n) - b_n)/n^{1/3}$ cannot be tight for any deterministic sequence $b_n$.

### Part B: Failure of affine-centered convergence for $\ell = 2\lfloor n^{1/3}\omega_n/2\rfloor$ (proved, conditional on tightness of the homogeneous ordinary model)

Take $\ell = 2\lfloor n^{1/3}\omega_n/2\rfloor$ with any $\omega_n \to \infty$, $\omega_n = o(n^{2/3})$.

1. Every pair of endpoints $(p_n(x,s); p_n(y,t))$ with $s > 0$ avoids $S_\ell$ for large $n$ and therefore has the exact law of the homogeneous ordinary model $\mu_{\mathrm{ord}}$. Under convergence of the homogeneous ordinary model to $\mathcal{L}$ in fixed $1:2:3$ units, the only possible affine centering has time slope $b = f_{\mathrm{ord}}(1/2) \le 5/4$ (since every ordinary reward is at most $5/4$).
2. At $(0,0; n/2, n)$, by superadditivity (or restricting the log-sum-exp to paths passing through $(\ell/2,\ell)$),
   $$G(0,0; n/2, n) \ge G(0,0; \ell/2, \ell) + G^{\mathrm{ord}}(\ell/2, \ell; n/2, n).$$
   By the law of large numbers on $S_\ell$, $G(0,0; \ell/2, \ell) \ge 7\ell/2$ with probability tending to $1$. By tightness of the homogeneous ordinary model, $G^{\mathrm{ord}}(\ell/2, \ell; n/2, n) = (n-\ell) f_{\mathrm{ord}}(1/2) + O_{\mathbb{P}}(n^{1/3})$.
3. Combining these bounds gives
   $$G(0,0; n/2, n) - n f_{\mathrm{ord}}(1/2) \ge \left(\frac{7}{2} - \frac{5}{4}\right)\ell - O_{\mathbb{P}}(n^{1/3}) = \frac{9}{4}\ell - O_{\mathbb{P}}(n^{1/3}).$$
   Dividing by $n^{1/3}$ gives a sequence diverging to $+\infty$ in probability, contradicting convergence to $\mathcal{L}$.

---

## 2. Growing-period periodic lane counterexample (proved)

This construction shows that even strict space-time periodicity with period $q_n = o(n^{2/3})$ and box-averaged total variation distance $O(q_n^{-1}) \to 0$ to a fixed homogeneous law does not suffice for tightness at scale $n^{1/3}$.

**Construction.** Use the same two bounded smooth mean-$0$, variance-matched laws $\mu_{\mathrm{ord}}$ and $\mu_{\mathrm{spec}}$ as in Section 1. Let $q_n$ be an integer with $q_n / \sqrt{n \log n} \to \infty$ and $q_n = o(n^{2/3})$, for example $q_n = \lceil n^{1/2}\log n\rceil$ or $q_n = \lfloor n^{5/9}\rfloor$. For each integer $k$, define the $k$-th thin lane
$$L_k = \{(x,t)\in\mathbb{Z}^2 : |2x - t - k q_n| \le 1\}.$$
Assign independent rewards of law $\mu_{\mathrm{spec}}$ to all sites in $\bigcup_{k\in\mathbb{Z}} L_k$, and $\mu_{\mathrm{ord}}$ to all remaining sites.

**Properties of the array.** The laws are independent, uniformly bounded in $[-257, 17]$, have smooth densities, identical mean $0$, identical variance, and are strictly periodic under the lattice translations $(x,t) \mapsto (x+1, t+2)$ and $(x,t) \mapsto (x+q_n, t)$ (if $q_n$ is even, $(x + q_n/2, t)$). On every box of side at least $q_n$, the fraction of $\mu_{\mathrm{spec}}$ sites is $O(1/q_n) \to 0$, so the box-averaged total variation distance to $\mu_{\mathrm{ord}}$ is $O(q_n^{-1}) \to 0$.

**Proposition (proved).** For both maximum and log-sum-exp arrival scores, $(G(0,0; n/2, n) - b_n)/n^{1/3}$ along even $n$ is not tight for any deterministic sequence $b_n$.

**Proof.**

*Step 1: Isolated single-lane growth rate.* Consider the auxiliary environment in which only $L_0$ has law $\mu_{\mathrm{spec}}$ and every site outside $L_0$ has law $\mu_{\mathrm{ord}}$. Let $G_{\mathrm{iso}}$ denote its arrival score (for either max or log-sum-exp), and for even $L \ge 2$ set $g_{\mathrm{iso}}(L) = \mathbb{E}[G_{\mathrm{iso}}(0,0; L/2, L)]$. Concatenating paths at $(L_1/2, L_1)$ gives exact superadditivity $g_{\mathrm{iso}}(L_1 + L_2) \ge g_{\mathrm{iso}}(L_1) + g_{\mathrm{iso}}(L_2)$, so the limit $f_{\mathrm{iso}} = \lim_{L\to\infty} g_{\mathrm{iso}}(L)/L = \sup_{L\ge 2\text{ even}} g_{\mathrm{iso}}(L)/L$ exists. By the greedy path inside $L_0$, $g_{\mathrm{iso}}(L) \ge 4L - O(1)$ and hence $f_{\mathrm{iso}} \ge 4$.

For any $0 \le t_1 < t_2 \le n$, let $F_0(t_1, t_2)$ be the maximum (or log-sum-exp) of $G_{\mathrm{iso}}(p; q)$ over all $p = (x_1, t_1) \in L_0$ and $q = (x_2, t_2) \in L_0$. Because $L_0$ has at most $2$ sites on any layer, any $p \in L_0$ at time $t_1$ is reachable in at most $2$ steps from the centerline at even time $2\lfloor t_1/2\rfloor - 2$, and any $q \in L_0$ at time $t_2$ can reach the centerline at even time $2\lceil t_2/2\rceil + 2$ in at most $2$ steps. Since every reward is at least $-257$, prepending and appending these deterministic connectors (and using at most $4$ choices of endpoints in $L_0$ for log-sum-exp) yields
$$\mathbb{E}[F_0(t_1, t_2)] \le g_{\mathrm{iso}}\big(2\lceil t_2/2\rceil - 2\lfloor t_1/2\rfloor + 4\big) + 1200 \le f_{\mathrm{iso}}(t_2 - t_1) + C_0$$
for a universal constant $C_0$ independent of $t_1, t_2, q_n, n$.

*Step 2: Subadditive rate of convergence $0 \le f_{\mathrm{iso}} L - g_{\mathrm{iso}}(L) \le C\sqrt{L\log L}$.* Let $L$ be even and consider paths from $(0,0)$ to $(L, 2L)$ in the isolated-lane environment. For any path $\pi$, let $t_1 \le L$ be its last visit to $L_0$ at or before time $L$, and let $t_2 \ge L$ be its first visit to $L_0$ at or after time $L$ (with $t_1 = t_2 = L$ if $\pi$ visits $L_0$ at time $L$). Between $t_1$ and $t_2$, every step of $\pi$ lies outside $L_0$ and therefore earns at most $5/4$. For log-sum-exp, there are at most $2^{t_2 - t_1}$ paths between $t_1$ and $t_2$, so the log-sum-exp over all such bridges is at most $(5/4 + \log 2)(t_2 - t_1) \le 2(t_2 - t_1)$. Summing over the $(L+1)^2$ pairs $(t_1, t_2)$ gives
$$G_{\mathrm{iso}}(0,0; L, 2L) \le \max_{0\le t_1\le L\le t_2\le 2L}\Big(F_0(0, t_1) + 2(t_2 - t_1) + F_0(t_2, 2L)\Big) + 2\log(L+1).$$
Each $F_0(a, b)$ has bounded differences at most $300$ per layer, so by McDiarmid's inequality and a union bound over all $(L+1)^2$ pairs, $\mathbb{E}[\max_{t_1, t_2}(F_0(0,t_1) - \mathbb{E}F_0(0,t_1) + F_0(t_2, 2L) - \mathbb{E}F_0(t_2, 2L))] \le C_1\sqrt{L\log(2+L)}$. Write $m_1 = L - t_1 \ge 0$ and $m_2 = t_2 - L \ge 0$. Using the upper bound of Step 1 (with $g_{\mathrm{iso}}$ in place of $f_{\mathrm{iso}}$ before passing to the limit), superadditivity $g_{\mathrm{iso}}(t_1) + g_{\mathrm{iso}}(m_1) \le g_{\mathrm{iso}}(L)$, and $g_{\mathrm{iso}}(m) \ge 4m - C_2$, we obtain
$$\mathbb{E}F_0(0, t_1) + 2(m_1 + m_2) + \mathbb{E}F_0(t_2, 2L) \le 2 g_{\mathrm{iso}}(L) - 2(m_1 + m_2) + C_3 \le 2 g_{\mathrm{iso}}(L) + C_3.$$
Hence $g_{\mathrm{iso}}(2L) \le 2 g_{\mathrm{iso}}(L) + C_4\sqrt{L\log(2+L)}$. Dividing by $2L$ and summing over dyadic doublings $2^j L$ yields
$$0 \le f_{\mathrm{iso}} L - g_{\mathrm{iso}}(L) \le C_5\sqrt{L\log(2+L)}.$$

*Step 3: Paths never leave lane $0$ in the periodic environment.* Return to the $q_n$-periodic environment and consider any path $\pi$ from $(0,0)$ to $(n/2, n)$ that visits at least one lane $L_k$ with $k \neq 0$. Decompose $\pi$ into $r \ge 1$ cross-lane bridges (each from the last visit to some lane $L_{k_i}$ before hitting a different lane $L_{k_{i+1}}$, to the first visit to $L_{k_{i+1}}$) and $r+1$ in-lane clusters (each starting and ending in a single lane $L_{k_i}$ and never touching any other lane $L_k$, $k \neq k_i$).
- Each cross-lane bridge has length $m_j \ge q_n - 3$ and uses only $\mu_{\mathrm{ord}}$ sites. Its maximum score is at most $(5/4)m_j$, and the log-sum-exp over all paths in the bridge is at most $(5/4 + \log 2)m_j \le 2 m_j$.
- Each in-lane cluster of length $L_i$ sees only the isolated lane $L_{k_i}$ surrounded by $\mu_{\mathrm{ord}}$. Let $F_k(t_1, t_2)$ be the corresponding isolated-lane score for lane $k$. By Step 1 and McDiarmid's inequality, a union bound over all $\le n^3$ triples $(k, t_1, t_2)$ shows that with probability at least $1 - n^{-10}$, simultaneously for all triples,
  $$F_k(t_1, t_2) \le f_{\mathrm{iso}}(t_2 - t_1) + C_0 + C_6\sqrt{(t_2 - t_1)\log n}.$$
- Let $m = \sum_{j=1}^r m_j \ge r(q_n - 3)$ and $\sum_{i=1}^{r+1} L_i = n - m$. Summing over pieces and applying Cauchy-Schwarz $\sum_{i=1}^{r+1}\sqrt{L_i} \le \sqrt{(r+1)n}$ gives, on this event, for every fixed sequence of switching times and lane indices $(k_i, t_i^-, t_i^+)$ with $r \ge 1$ switches, total score (or log-sum-exp for that sequence) at most
  $$f_{\mathrm{iso}} n - (f_{\mathrm{iso}} - 2)m + C_0(r+1) + C_6\sqrt{(r+1)n\log n} \le f_{\mathrm{iso}} n - 2 r(q_n - 3) + C_0(r+1) + C_6\sqrt{(r+1)n\log n}.$$
- For log-sum-exp, the number of sequences of $(k_i, t_i^-, t_i^+)$ with $r$ switches is at most $n^{2r} \cdot 2^r$ (each switch goes to $k_i \pm 1$), adding at most $3r\log n$ to the log-sum-exp.
- On the other hand, staying in the isolated lane $L_0$ gives score $G_{\mathrm{iso}}(0,0; n/2, n)$, which by Step 2 and McDiarmid's inequality is at least $f_{\mathrm{iso}} n - C_7\sqrt{n\log n}$ with probability at least $1 - n^{-10}$.
- Since $q_n / \sqrt{n\log n} \to \infty$, for every $r \ge 1$ we have $2r(q_n - 3) - C_0(r+1) - 3r\log n - (C_6\sqrt{r+1} + C_7)\sqrt{n\log n} \ge r q_n$ for all large $n$. Summing $e^{-r q_n}$ over $r \ge 1$ shows that with probability tending to $1$, every maximizing path stays in the isolated lane $L_0$ (and in log-sum-exp, paths staying in the isolated lane $L_0$ carry mass at least $1 - e^{-q_n/2}$).

*Step 4: Total variation shift.* Just as in Section 1, any path from $(0,0)$ to $(n/2, n)$ using at most $n/16$ sites of $L_0$ earns at most $(5/4 + 65/64 + \log 2)n < 3n$, whereas $G_{\mathrm{iso}}(0,0; n/2, n) \ge 4n - O_{\mathbb{P}}(\sqrt{n\log n})$. Hence with probability tending to $1$, every maximizing path (or $1 - e^{-cn}$ of polymer mass) uses more than $n/16$ sites of $L_0$. Shifting all $3n/2$ smooth noises $W$ on $L_0$ by $d_n = n^{-7/12}$ changes the product law in total variation by at most $C\sqrt{n}\, d_n = C n^{-1/12} \to 0$, while shifting $G(0,0; n/2, n)$ by at least $c n d_n = c n^{5/12} \gg n^{1/3}$. This contradicts tightness after any deterministic centering. $\square$

---

## 3. Sparse-spike counterexample at the cubic-favorable homogeneity boundary (proved)

This construction shows that even if an inhomogeneous array has $d_{\mathrm{TV}}(\mu_{n,z},\mu_0) = o(n^{-2/3})$, $W_1(\mu_{n,z},\mu_0) = o(n^{-2/3})$, $W_2(\mu_{n,z},\mu_0)^2 = o(n^{-2/3})$, $W_5(\mu_{n,z},\mu_0) \to 0$, identical mean and variance everywhere, and satisfies the author's parabolic-cone tail test `(L*)` identically, convergence to $\mathcal{L}$ can still fail when $n \mathbb{E}[\Delta_+^3] \gg n^{1/3}$.

**Construction.** Let $\tilde\eta_z \stackrel{\mathrm{i.i.d.}}{\sim} \mathrm{Exp}(1)$ on $\mathbb{Z}^2$, with arrival directed LPP (maximum aggregation; the polymer extension using log-gamma weights is noted at the end). Set
$$M_n = n^{1/4}, \qquad p_n = \frac{n^{-5/4}}{\log n}.$$
In experiment $n$, for sites $z=(x,t)$ with $t \le n/2$ (or alternatively in the spatial half-space $x - t/2 < 0$), set
$$\eta_{n,z} = \alpha_n \tilde\eta_z + M_n \xi_{n,z} - p_n M_n + (1-\alpha_n),$$
where $\xi_{n,z} \sim \mathrm{Bernoulli}(p_n)$ is independent of $\tilde\eta$ and across sites, and $\alpha_n = \sqrt{1 - p_n(1-p_n)M_n^2} = 1 - O(n^{-3/4}/\log n)$ is chosen so that $\mathbb{E}[\eta_{n,z}] = 1$ and $\operatorname{Var}(\eta_{n,z}) = 1$ identically. On the complementary region ($t > n/2$, or $x - t/2 \ge 0$), keep $\eta_{n,z} = \tilde\eta_z$.

**Metrics and tail checks.**
- $d_{\mathrm{TV}}(\mu_{n,z}, \mathrm{Exp}(1)) = O(p_n + (1-\alpha_n) + p_n M_n) = O(n^{-3/4}/\log n) = o(n^{-2/3})$. (Without the optional variance matching $\alpha_n$, $d_{\mathrm{TV}} = p_n = n^{-5/4}/\log n$.)
- $W_1(\mu_{n,z}, \mathrm{Exp}(1)) = O(p_n M_n + 1 - \alpha_n) = O(n^{-3/4}/\log n) = o(n^{-2/3})$. (Without variance matching, $W_1 = p_n M_n = n^{-1}/\log n$.)
- $W_2(\mu_{n,z}, \mathrm{Exp}(1))^2 = O(p_n M_n^2) = O(n^{-3/4}/\log n) = o(n^{-2/3})$.
- $W_5(\mu_{n,z}, \mathrm{Exp}(1)) = O((p_n M_n^5)^{1/5}) = O((\log n)^{-1/5}) \to 0$.
- Because $M_n = n^{1/4} = o(n^{1/3})$ and $\mathrm{Exp}(1)$ has exponential tails, for every $C,\varepsilon > 0$ the parabolic-cone tail sum `(L*)` of `000frontier.inc` vanishes exponentially fast.
- However, the cubic favorable perturbation moment is $\mathbb{E}[(M_n \xi_{n,z})^3] = M_n^3 p_n = n^{-1/2}/\log n \gg n^{-2/3}$.

**Proposition (proved, using standard moderate-deviation bounds for exponential LPP).** For the time-half perturbation ($t \le n/2$), with probability tending to $1$,
$$G_n(0,0; n/4, n/2) - \tilde G_n(0,0; n/4, n/2) \ge \frac{c n^{1/2}}{\log n} \gg n^{1/3},$$
while $G_n(n/4, n/2; n/2, n) = \tilde G_n(n/4, n/2; n/2, n)$ identically. Hence no affine centering can give tightness of $K^n$ in $C(\mathcal{D})$. (For the spatial half-space perturbation $x - t/2 < 0$, the same gain occurs on paths in $x - t/2 < 0$ while paths in $x - t/2 > 0$ are unchanged, ruling out convergence even with time-dependent centering.)

**Proof.**

1. *Negligibility of mean and variance matching.* Replacing $\alpha_n \tilde\eta_z - p_n M_n + (1-\alpha_n)$ by $\tilde\eta_z$ changes the score of every path of length $n/2$ by at most $O(n(1-\alpha_n) + n p_n M_n) = O(n^{1/4}/\log n) = o(n^{1/3})$ with high probability (since $\tilde G_n \le 5n$ with probability $1 - e^{-cn}$). It therefore suffices to bound $G_n^0 - \tilde G_n$ for $\eta_{n,z}^0 = \tilde\eta_z + M_n \xi_{n,z}$.
2. *Slab decomposition of the unperturbed exponential geodesic.* Fix constants $D, C_1 > 0$ (chosen below, depending only on $\mathrm{Exp}(1)$) and put $c_0 = (4 C_1)^{-3}$. Set $T_n = \lfloor c_0 M_n^3 \rfloor = \lfloor c_0 n^{3/4} \rfloor$ and $K = \lfloor n / (2 T_n) \rfloor \asymp c_0^{-1} n^{1/4}$. Partition the layers $\{1, \dots, K T_n\}$ into $K$ disjoint time slabs of duration $T_n$.
   In each slab $j$, partition the horizontal lines at the bottom and top faces into intervals $I$ of length $W_n = \lfloor T_n^{2/3}\rfloor$. For a pair $(I, J)$ on the bottom and top of slab $j$ with horizontal offset $|J - I - T_n/2| \le D W_n$, let $R_j(I,J)$ be the central sub-box of duration $T_n/3$ and spatial width $W_n/4$ centered at the midpoint of $(I, J)$, so $|R_j(I,J)| \asymp T_n W_n = c_0^{5/3} M_n^5$. Define the good event $\mathcal{G}_j(I,J)$ (depending only on $\tilde\eta$ in slab $j$) that:
   - $\sup_{a\in I, b\in J} \tilde G(a; b) \le T_n f_{\mathrm{Exp}}(1/2) + C_1 T_n^{1/3}$, and
   - $\inf_{a\in I, b\in J, z\in R_j(I,J)} \big(\tilde G(a; z) + \tilde G(z; b)\big) \ge T_n f_{\mathrm{Exp}}(1/2) - C_1 T_n^{1/3}$.
   By the moderate-deviation and parallelogram estimates for exponential LPP (Basu, Sidoravicius and Sly, 2014, arXiv:1408.3464, Propositions 10.1, 10.5 and 12.2; see also Basu, Sarkar and Sly, 2019), $\mathbb{P}(\mathcal{G}_j(I,J)^c) \le C e^{-c C_1}$ uniformly in $T_n$ and $(I, J)$ with offset at most $D W_n$.
3. *Positive fraction of good slabs along the unperturbed geodesic $\tilde\Gamma$.* Let $\tilde\Gamma$ be the $\tilde\eta$-geodesic from $(0,0)$ to $(n/4, n/2)$, crossing slab boundary $j T_n$ in interval $I_j$. Let $\Delta_j = |I_{j+1} - I_j - T_n/2| / W_n$. Because the shape $f_{\mathrm{Exp}}$ is uniformly strictly concave around $1/2$ and each slab's score exceeds its shape by an exponential-tailed random variable of order $T_n^{1/3}$ independently across slabs, standard multiscale path concentration for exponential LPP implies that with probability tending to $1$, $\sum_{j=1}^K \Delta_j^2 \le C' K$ for an absolute constant $C'$. Fix $D = 2\sqrt{C'}$; then at least $3K/4$ slabs along $\tilde\Gamma$ satisfy $\Delta_j \le D$.
   Moreover, the number of interval sequences $(I_0, I_1, \dots, I_K)$ starting at $0$ with $\sum_{j=1}^K \Delta_j^2 \le C' K$ is at most $e^{C'' K}$. Choosing $C_1$ large enough (depending only on $D$ and $C''$) that $\mathbb{P}(\mathcal{G}_j(I,J)^c) \le e^{-8 C''}$, independence across slabs and a union bound over all such interval sequences imply that with probability tending to $1$, at most $K/4$ of the slabs with $\Delta_j \le D$ fail $\mathcal{G}_j(I_j, I_{j+1})$. Thus with probability tending to $1$ in $\tilde\eta$, at least $K/2$ slabs along $\tilde\Gamma$ satisfy both $\Delta_j \le D$ and $\mathcal{G}_j(I_j, I_{j+1})$.
4. *Rerouting through independent spikes.* On any good slab $j$, for every $z \in R_j(I_j, I_{j+1})$, letting $x_j \in I_j$ and $x_{j+1} \in I_{j+1}$ be the crossing points of $\tilde\Gamma$,
   $$\tilde G(x_j; z) + \tilde G(z; x_{j+1}) - \tilde G(x_j; x_{j+1}) \ge -2 C_1 T_n^{1/3} \ge -2 C_1 c_0^{1/3} M_n = -\frac{1}{2} M_n.$$
   Condition on $\tilde\eta$ (so $\tilde\Gamma$ and the $\ge K/2$ good slabs are fixed). Because $\xi$ is independent of $\tilde\eta$ and independent across disjoint slabs, in each good slab $j$ the box $R_j(I_j, I_{j+1})$ contains a site $z_j$ with $\xi_{n,z_j} = 1$ with probability
   $$q_n = 1 - (1 - p_n)^{|R_j|} \ge c_1 |R_j| p_n \ge c_2 c_0^{5/3} M_n^5 p_n = \frac{c_3}{\log n}.$$
   Let $N_{\mathrm{boost}}$ be the number of good slabs containing such a site. Then $N_{\mathrm{boost}}$ stochastically dominates $\mathrm{Binomial}(\lceil K/2\rceil, c_3/\log n)$, whose mean is at least $c_4 K / \log n \asymp n^{1/4}/\log n \to \infty$. By Chebyshev's inequality, $N_{\mathrm{boost}} \ge \frac{1}{2} c_4 K / \log n$ with probability tending to $1$. Rerouting $\tilde\Gamma$ inside each boosted good slab through $z_j$ yields a feasible path gaining at least $M_n - \frac{1}{2} M_n = \frac{1}{2} M_n$ on each boosted slab, so
   $$G_n^0(0,0; n/4, n/2) - \tilde G_n(0,0; n/4, n/2) \ge \frac{1}{2} M_n N_{\mathrm{boost}} \ge \frac{c_5 n^{1/2}}{\log n}$$
   with probability tending to $1$. $\square$

*Remark (positive-temperature polymers).* Using the analogous parallelogram moderate-deviation bounds for the log-gamma polymer, conditioning on $\tilde\eta$ and restricting the slab-$j$ partition function on each boosted good slab to paths passing through $z_j$ multiplies the slab partition function by at least $e^{M_n/2}$ for every $(x_j, x_{j+1}) \in I_j \times I_{j+1}$, yielding the same lower bound $\frac{c n^{1/2}}{\log n}$ for $\log Z_n - \log \tilde Z_n$.

---

## 4. Truncated fifth moment implies the parabolic-cone visibility sum (proved)

**Lemma (proved).** Let $X_n$ be a real random variable (the common site law in row $n$), let $a = n^{1/3}$, fix $v\in\mathbb{R}$, and write $u = (x - vj)/a^2$ for $(x,j)\in\mathbb{Z}^2$. There is an absolute constant $K < \infty$ such that for all $C \ge 1$, $\varepsilon > 0$, and $n \ge 1$,
$$\sum_{|x|\le Cn,\ |j|\le Cn} \mathbb{P}\!\left(X_n^+ > \varepsilon a(1 + u^2)\right) \le K C \varepsilon^{-5} \mathbb{E}\!\left[(X_n^+)^5 \mathbf{1}_{\{X_n^+ > \varepsilon a\}}\right].$$
In particular, the truncated fifth-moment Lindeberg condition $\mathbb{E}[(X_n^+)^5 \mathbf{1}_{\{X_n^+ > \varepsilon n^{1/3}\}}] \to 0$ automatically excludes the author's full-diamond detour counterexample $6n \operatorname{Bernoulli}(n^{-2})$ and implies the positive part of `(L*)` in `000frontier.inc`.

**Proof.** Split the sum over $(x,j)$ into $|u| \le 1$ and $|u| > 1$.
1. For $|u| \le 1$, each layer $j$ has at most $2a^2 + 1 \le 3a^2$ sites, so there are at most $3(2Cn+1)a^2 \le 9 C a^5$ sites in total. By Markov's inequality,
   $$\sum_{|j|\le Cn,\ |u|\le 1} \mathbb{P}(X_n^+ > \varepsilon a) \le 9 C a^5 (\varepsilon a)^{-5} \mathbb{E}\!\left[(X_n^+)^5 \mathbf{1}_{\{X_n^+ > \varepsilon a\}}\right] = 9 C \varepsilon^{-5} \mathbb{E}\!\left[(X_n^+)^5 \mathbf{1}_{\{X_n^+ > \varepsilon a\}}\right].$$
2. For $|u| > 1$, fix $j$ and bound the integer sum over $x$ by an integral using monotonicity of the survival function:
   $$\sum_{|u|>1} \mathbb{P}\!\left(X_n^+ > \varepsilon a(1 + u^2)\right) \le 2 a^2 \int_1^\infty \mathbb{P}(X_n^+ > \varepsilon a u^2)\,du + 2\mathbb{P}(X_n^+ > 2\varepsilon a).$$
   Substitute $y = \varepsilon a u^2$, so $du = \frac{1}{2}(\varepsilon a)^{-1/2} y^{-1/2}\,dy$. Summing over at most $2Cn + 1 \le 3C a^3$ layers $j$ and applying Tonelli's theorem gives
   $$3 C a^3 \cdot a^2 (\varepsilon a)^{-1/2} \int_{\varepsilon a}^\infty y^{-1/2} \mathbb{P}(X_n^+ > y)\,dy = 3 C \varepsilon^{-1/2} a^{9/2} \cdot 2 \mathbb{E}\!\left[\big((X_n^+)^{1/2} - (\varepsilon a)^{1/2}\big)\mathbf{1}_{\{X_n^+ > \varepsilon a\}}\right].$$
   For every $y > \varepsilon a$, we have $y^{1/2} \le (\varepsilon a)^{-9/2} y^5$, so the right side is at most
   $$6 C \varepsilon^{-5} \mathbb{E}\!\left[(X_n^+)^5 \mathbf{1}_{\{X_n^+ > \varepsilon a\}}\right].$$
   Adding the boundary term $6 C a^3 \mathbb{P}(X_n^+ > 2\varepsilon a) \le 6 C \varepsilon^{-5} \mathbb{E}[(X_n^+)^5 \mathbf{1}_{\{X_n^+ > \varepsilon a\}}]$ completes the proof with $K = 21$. $\square$

---

## 5. Path-coupling reduction for inhomogeneous arrays (proved)

**Lemma (proved).** Let $G_n$ be a directed max-plus or log-sum-exp score field (or undirected FPP with simple paths of length at most $C_0 R n$) on a region $R_n$. Suppose $(X_{n,z})_{z\in R_n}$ are independent with laws $\mu_{n,z}$, $(\tilde X_{n,z})_{z\in R_n}$ are independent with laws $\tilde\mu_{n,z}$, and there exist intermediate laws $\nu_{n,z}$ such that
$$\sup_{\pi \subset R_n} \sum_{z\in\pi} W_\infty(\mu_{n,z}, \nu_{n,z}) = o(H_n) \qquad \text{and} \qquad \sum_{z\in R_n} d_{\mathrm{TV}}(\nu_{n,z}, \tilde\mu_{n,z}) \longrightarrow 0,$$
where the supremum runs over all admissible paths in $R_n$. Suppose further that the rescaled reference field $\tilde K^n$ converges in law in $C(\mathcal{D})$ to $\mathcal{L}$, and that for every compact $K \subset \mathcal{D}$ the optimizing paths (or $1 - o_{\mathbb{P}}(1)$ of the polymer partition function) for both $X_n$ and $\tilde X_n$ stay inside $R_n$ with probability tending to $1$ as $R \to \infty$ after $n \to \infty$. Then $K^n$ converges in law in $C(\mathcal{D})$ to $\mathcal{L}$ with the same centering and units.

**Proof.** On a common probability space, couple the independent vectors $(X_{n,z}, \hat X_{n,z})$ sitewise so that $\hat X_{n,z} \sim \nu_{n,z}$ and $\|X_{n,z} - \hat X_{n,z}\|_\infty \le W_\infty(\mu_{n,z}, \nu_{n,z})$ almost surely. For every admissible path $\pi \subset R_n$, its score changes between $X_n$ and $\hat X_n$ by at most $\sum_{z\in\pi} W_\infty(\mu_{n,z}, \nu_{n,z}) = o(H_n)$. Because both $\max$ and $\log\sum\exp$ are $1$-Lipschitz in the supremum norm on path scores, the restricted fields $G_n^{R_n}(X_n)$ and $G_n^{R_n}(\hat X_n)$ differ uniformly over all endpoint pairs in $R_n$ by $o(H_n)$ deterministically. Next, by tensorization of total variation distance for product measures,
$$d_{\mathrm{TV}}\!\left(\bigotimes_{z\in R_n} \nu_{n,z},\ \bigotimes_{z\in R_n} \tilde\mu_{n,z}\right) \le \sum_{z\in R_n} d_{\mathrm{TV}}(\nu_{n,z}, \tilde\mu_{n,z}) \longrightarrow 0.$$
Hence the law of the restricted field $G_n^{R_n}(\hat X_n)$ agrees asymptotically in total variation with $G_n^{R_n}(\tilde X_n)$. Removing the restriction to $R_n$ via confinement (taking $R \to \infty$ after $n \to \infty$) yields the same limit $\mathcal{L}$ in $C(\mathcal{D})$. Note that for finite-range directed steps (such as $(0,1),(1,1)$), if $R_n = \{|t|\le Cn,\, |x|\le Cn\}$ is the full reachable diamond for a given compact $K\subset\mathcal{D}$, then every admissible path lies deterministically inside $R_n$, so no separate confinement hypothesis on $X_n$ is needed. For undirected FPP, simple paths of length at most $C_0 Rn$ are confined once the reference model satisfies the linear lower cost bound of Lemma 2.1 in `microscopic.tex` (with the coupling preserving nonnegative useful costs). $\square$
