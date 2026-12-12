# Comparing a forward predictor with the perpendicular reversed predictor

Use the law and fixed direction of [01, Corollary 2](../../main/results/01-moments/proof.md). In particular all single steps are in $L^2$, are measurable in the weights of their northeast quadrants, and all recovering runs are finite almost surely. Write $J_{i,k}=B((i,k),(i,k+1))$, $V^i=(J_{i,k})_{k\geq0}$, $H_{n,k}=B((0,k),(n,k))-n\mu_1$, where $\mu_1$ is the horizontal mean. Let $\nu$ be the law of $V^0$ and $\mathcal H=L^2_0(\nu)$ the Hilbert space of centered real functions. Define the two predictors
$$
 F_n(V^0)=\mathbb E[H_{n,0}\mid V^0],\qquad h_r(V^0)=\mathbb E\left[\sum_{k=-r}^{-1}(J_{0,k}-\mu_2)\ \middle|\ V^0\right],
$$
where $\mu_2$ is the vertical mean. Let $S$ act by deleting the first coordinate of the argument of a function. Let $P$ be the column transition on functions,
$$
 (Pu)(V^1)=\mathbb E[u(V^0)\mid V^1]\,.
$$
Both operators preserve $\mathcal H$ and are contractions.

**Theorem 1.** Proved at author level under the inputs of 01. For every $n,r\geq1$,
$$
 b_n^+\leq\|F_n\|_2,\qquad
 (S^*)^rF_n-F_n=(1-(P^*)^n)h_r\,.
 \tag{FB1}
$$
In particular the following conditions are equivalent.

1. The limit inferior of $\|h_r\|_2$ is finite as $r\to\infty$.
2. The sequence $h_r$ converges in norm.
3. The sequence $F_n$ is bounded in norm.
4. The limit inferior of $\|F_n\|_2$ is finite as $n\to\infty$.

When these conditions hold, write $h=\lim_r h_r$. Then $F_n=(P^*)^nh-h$ for every $n$, and $F_n$ converges weakly to $-h$. In particular $b_n^+\leq2\|h\|_2$.

The bound in (FB1) conditions on the vertical ray at the corner. The identity uses conservation around a rectangle and the two independent half-strips west and south of the corner. The equivalence of items 1 and 2 is [the projective note, Proposition 2](../../main/notes/projective/REPORT.md) with the roles of the axes interchanged. A direct proof below also establishes necessity for this enlarged forward bound.

**Step 1. Conditional independence, proved.** For $x<y$, $k\geq0$, let $L_{x,y,k}(l)$ be the last-passage value from $(x,k)$ to $(y-1,k+l)$ including both endpoints. By domination and equality on a recovering path,
$$
 B((x,k),(y,k))=\max_{l\geq0}\left(L_{x,y,k}(l)-\sum_{m=k}^{k+l-1}J_{y,m}\right)\,.
$$
In fact the first entrance of that path to column $y$ occurs at finite height since all vertical runs are finite. Consequently the left side and all vertical increments in column $x$ at heights at least zero are functions of $V^y$ and the weights in columns $x,\ldots,y-1$ on rows at least zero. For the increments this follows by conservation around rectangles of height one. The weights in the strip are independent of all weights in columns at least $y$. Thus the westward column sequence is Markov with transition $P$, and $P^n u$ evaluated at $V^n$ equals the conditional expectation of $u(V^0)$ given all columns at least $n$. By the product tail law,
$$
 \|P^nu\|_2\to0,\qquad (P^*)^n u\to0\quad\text{weakly}\qquad(u\in\mathcal H)\,.
 \tag{FB2}
$$
The same strip formula with $y=0$ shows that the negative horizontal ray is a function of $V^0$ and independent west weights. Conditioning $H_{n,0}$ on these data gives $F_n(V^0)$, hence the first assertion in (FB1).

**Step 2. The rectangle, proved.** Shift the two columns in height by $r$. The conditional expectation of $H_{n,0}$ given $(J_{0,k})_{k\geq r}$ is $((S^*)^rF_n)((J_{0,k})_{k\geq r})$. Write $T_i=\sum_{k=0}^{r-1}(J_{i,k}-\mu_2)$, so $H_{n,0}=H_{n,r}+T_0-T_n$. The first two terms on the right condition to $F_n$ and $h_r$ evaluated at the shifted ray. For the last term, condition first on the shifted vertical ray in column $n$ and the weights in columns $0,\dots,n-1$ on rows at least $r$. The additional weights are independent of $T_n$ and that ray. The shifted vertical ray at zero is measurable in these data by Step 1. Conditioning down to it gives $(P^*)^nh_r$ since $P$ runs westward. This proves the identity.

**Step 3. Limits, proved.** The isometry $S$ is pure on $\mathcal H$. Indeed $S^r\mathcal H$ consists of centered functions of the vertical ray at heights at least $r$, which uses only weights in rows at least $r$. By the trivial product tail and reverse martingale convergence, $(S^*)^r u\to0$ strongly for every $u\in\mathcal H$. Write $g(v)=v_0-\mu_2$. Then $h_r=\sum_{j=1}^r(S^*)^j g$. Under item 1, take a subsequence converging weakly to $h\in\mathcal H$. Applying $1-S^*$ gives $(1-S^*)h=S^*g$, so $h_r=h-(S^*)^r h\to h$ in norm. Under item 2, send $r\to\infty$ in (FB1) to obtain $F_n=(P^*)^nh-h$. Use (FB2) for the weak limit. This proves item 3, which implies item 4. Under item 4, let $n_j\to\infty$ have $\|F_{n_j}\|_2\leq K$ uniformly. The right side of (FB1) converges weakly to $h_r$ by (FB2), whereas the left side has norm at most $2K$. Hence $\|h_r\|_2\leq 2K$ for every $r$. This proves item 1.

**Open.** The uniform boundedness in these equivalent conditions is unproved. In particular the necessity direction concerns $F_n$, not the smaller forward natural predictor.
