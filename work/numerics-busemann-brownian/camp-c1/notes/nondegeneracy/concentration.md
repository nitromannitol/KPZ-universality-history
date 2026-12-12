# Vanishing interval probabilities at all lengths

Let $S_N=B_a(0,N e_1)-aN$ and $h(N)=\mathbb E\max_{0\le i\le N}(-S_i)$ in the independent uniform model at horizontal mean $a$ in a compact interval $I\subset(1/2,\infty)$. Use [the proof of (NL1)](tails.md), including its notation. All claims have author status pending checks.

**Theorem.** For every $\epsilon>0$,
$$
 \sup_{a\in I,\,y\in\mathbb R}
 \mathbb P\{|S_N-y|\le N^{-\epsilon} h(N)\}
 \longrightarrow 0
 \quad(N\to\infty).
 \tag{NS1}
$$
For the prescribed label at $t_*$, there exists $\delta>0$ such that
$$
 \sup_{y\in\mathbb R}\mathbb P\{|S_N-y|\le N^{1/3+\delta}\}
 \longrightarrow 0 .
 \tag{NS2}
$$
More generally, if at a label $c n^\gamma\le h(n)\le C n^\gamma$ holds for all $n$ and some $0<\gamma<1$, then
$$
 \lim_{s\downarrow0}\limsup_{N\to\infty}
       \sup_{y\in\mathbb R}\mathbb P\{|S_N-y|\le s N^\gamma\}=0 .
 \tag{NS3}
$$

The proof uses an increasing sequence of scales at which conditioning on upper rows still leaves a definite probability of shifting the lower sum. If a short interval retained appreciable mass, its conditional probability would have many changes with a fixed lower bound on their second moments.

## Proof

**Step 1. A conditional test.** Let $\mathcal F_T$ be the sigma field of weights at heights at least $T$. Fix $\alpha>0,C_0\ge1$ and $b\in(0,1)$. Whenever $n$ is sufficiently large and satisfies
$$
 h(r)\le C_0 (r/n)^\alpha h(n)\qquad(1\le r\le n),
 \tag{NS4}
$$
we can choose a deterministic height $T=T(n)$ with
$$
 A_T\asymp h(n),\qquad w_T\asymp n .
 \tag{NS5}
$$
There exist $K\ge1$ and $c>0$ such that for every integer $N\ge K n$, except on an event in $\mathcal F_T$ of probability at most $b$,
$$
 \mathbb P\{|S_N-y|\ge c h(n)\mid\mathcal F_T\}\ge c
 \qquad(y\in\mathbb R).
 \tag{NS6}
$$
Moreover
$$
 \mathbb E|S_N-\mathbb E[S_N\mid\mathcal F_T]|^2\le C h(n)^2 .
 \tag{NS7}
$$
All constants may depend on $b,\alpha,C_0,I$.

To see this, use [Steps 1–3 of (NL1)](tails.md) with the following change. In (NL11) use a constant $C_3$ large enough to make the probability of that upper event at least $1-b/3$, possible by [20, (PF17)](../../results/20-profile/exits.md). Then fix the sufficiently large $q$ with this constant as in Step 3. Take $T=H$ from (NL8), which gives (NS5) by (NL4). The proof of (NL9) gives on this upper event
$$
 \operatorname{Var}(X_T(0)\mid\mathcal F_T)\ge c_1 h(n)^2 .
$$
Here $X_T(i)=B_a((i,0),(i+j_T,T))-a j_T-\mathfrak b(a)T$ as in [20, Theorem 2](../../results/20-profile/exits.md). Conditional covariance of $X_T(0),X_T(N)$ given $\mathcal F_T$ is nonnegative by conditional Harris association in the proof of (PF16). Its expectation $k_T(N)$ is at most $C h(n)^2 e^{-c_2 (N/n)^\eta}$ by (PF16), (NS5). Thus take $K$ sufficiently large for this conditional covariance to be at most $c_1 h(n)^2/4$ except on upper probability at most $b/3$. Since $S_N$ differs from $X_T(0)-X_T(N)$ by an upper measurable variable, the conditional variance of $S_N$ is at least $c_1 h(n)^2/2$ on the two good events. Equation (NS7) also follows by the second moment bound for each $X_T$ from (PF16), (NS5).

Draw a second conditionally independent copy $\widetilde S_N$ as in Step 4 of (NL1). For $Z=S_N-\widetilde S_N$ the two good events give
$\mathbb E[Z^2\mid\mathcal F_T]\ge c_1 h(n)^2$. Its unconditional fourth moment is at most $C h(n)^4$ by (PF16), (NS5), because the upper term cancels in the difference. The conditional fourth moment is thus at most $(3C/b)h(n)^4$ except on an upper event of probability at most $b/3$. By conditional Cauchy–Schwarz the conditional probability of $|Z|\ge\sqrt{c_1/2}\,h(n)$ is bounded below by a fixed positive number on the intersection. At least one of the two draws then differs from any prescribed $y$ by at least $\sqrt{c_1/2}\,h(n)/2$. The two conditional laws coincide, giving (NS6).

**Step 2. Bounded number of separated records when an interval has mass.** Fix $\tau\in(0,1)$ and use Step 1 with $b=\tau/4$. Write $\mathcal E=\{|S_N-y|\le d\}$ for a deterministic $y$ and $d>0$. Suppose $\mathbb P(\mathcal E)\ge\tau$. Take a list $n_1<\cdots<n_J\le N/K$ satisfying (NS4), all sufficiently large for that step, with
$$
 d\le c h(n_1)/4,\qquad h(n_i)\ge L h(n_{i-1})\quad(2\le i\le J).
 \tag{NS8}
$$
We show $J$ is bounded by a constant depending only on $\tau,\alpha,C_0,I$, for a sufficiently large fixed $L$. In (NS8), $c$ is the constant from (NS6).

Set $T_i=T(n_i)$ and $h_i=h(n_i)$. By (NS5) and $A_j\le C A_m$ for $j\le m$ in [19, (TU1)](../../results/19-tilts/basic.md), the heights $T_i$ increase strictly for sufficiently large $L$. Put
$$
 M_i=\mathbb E[\mathbf1_{\mathcal E}\mid\mathcal F_{T_i}],
 \qquad V_i=\mathbb E[S_N\mid\mathcal F_{T_i}].
$$
For $2\le i\le J$ let $\mathcal B_i$ be the event in $\mathcal F_{T_i}$ where $M_i\ge\tau/2$ and (NS6) holds at $n_i$. We have $\mathbb P(\mathcal B_i)\ge\tau/4$ since $\mathbb E M_i\ge\tau$. Put $\mathcal D_i=\{|V_{i-1}-y|\ge c h_i/2\}$ in $\mathcal F_{T_{i-1}}$. By (NS6), (NS7) and (NS8),
$$
 \begin{aligned}
 \mathbb P(\mathcal D_i\cap\mathcal B_i)
 &\ge \mathbb P(\mathcal B_i\cap\{|S_N-y|\ge c h_i\})
        -\mathbb P(|S_N-V_{i-1}|\ge c h_i/2)\\
 &\ge c\tau/4-C' L^{-2},\\
 \mathbb E[M_{i-1}\mathbf1_{\mathcal D_i}]
 &=\mathbb P(\mathcal E\cap\mathcal D_i)
 \le \mathbb P(|S_N-V_{i-1}|\ge c h_i/4)
 \le 4 C' L^{-2}.
 \end{aligned}
$$
Consequently
$$
 \mathbb E[(M_i-M_{i-1})\mathbf1_{\mathcal D_i\cap\mathcal B_i}]
 \ge c\tau^2/16
$$
by taking $L$ sufficiently large. Cauchy–Schwarz bounds $\mathbb E(M_i-M_{i-1})^2$ below by $(c\tau^2/16)^2$. But $\mathbb E[M_{i-1}\mid\mathcal F_{T_i}]=M_i$, so the sum of these second moments is at most $\mathbb E M_1^2\le1$. This bounds $J$.

**Step 3. Selecting the lengths.** For (NS1) take $\alpha=\epsilon/8$ and $C_0=1$. If $h(N)\le N^{\epsilon/2}$ the independent initial uniform gives $\mathbb P(\mathcal E)\le2 N^{-\epsilon/2}$ at $d=N^{-\epsilon}h(N)$. Otherwise $h(N)N^{-\epsilon/4}\to\infty$. Take $M=\lfloor N/K\rfloor$. The expected maximum $h$ is nondecreasing and subadditive by stationarity and centering, so $h(M)\ge c_K h(N)$ for all large $N$. In particular
$$
 h(M)/M^\alpha\ge c_K h(N)N^{-\epsilon/8}.
$$
Set $B=2L$ with $L$ as in Step 2. Use each successive level
$$
 u_i=h(N)N^{-\epsilon/4} B^{i-1}
 \le c_K h(N)N^{-\epsilon/8}.
$$
Take $n_i$ the first $k\le M$ with $h(k)/k^\alpha\ge u_i$. Each $n_i$ satisfies (NS4), and $n_1\to\infty$ uniformly since $u_1\to\infty$ and $h$ is bounded uniformly at bounded lengths by (PF2), (PF11). Since $h(k)\le2h(k-1)$ for $k\ge2$, at each first crossing the ratio is at most $2u_i$. Thus the $n_i$ are strictly increasing and $h(n_i)\ge L h(n_{i-1})$. We have $d/h(n_1)\le N^{-3\epsilon/4}$, so (NS8) holds. The number of levels tends to infinity, excluding $\mathbb P(\mathcal E)\ge\tau$ by Step 2. This proves (NS1) uniformly.

At $t_*$, [17](../../results/17-variance-power/proof.md) and (PF3), (PF11) give $h(N)\ge c N^{1/3+\eta'/2}$ for some fixed $\eta'>0$. Take $\epsilon,\delta>0$ with $\epsilon+\delta<\eta'/2$ to get (NS2).

Finally, under the hypothesis of (NS3), (NS4) holds at every length with $\alpha=\gamma$ and a fixed $C_0$. At any fixed $\tau$ take $L,K,c$ from Steps 1–2. If $h(n)\ge c_0 n^\gamma$ and $d=s N^\gamma$, begin at $n_1=\lceil(4s/(c c_0))^{1/\gamma}N\rceil$. Multiply successive lengths by a fixed sufficiently large integer to ensure (NS8), stopping at $N/K$. For any prescribed list size choose $s>0$ small enough, and then $N$ sufficiently large. With a list longer than the bound from Step 2 this excludes mass at least $\tau$ and proves (NS3).

The concentration estimates concern one real variable at a time. The lower power in (NS2) is strictly below $1/2$ in the current argument. No Brownian law or all-length sign estimate follows here.

