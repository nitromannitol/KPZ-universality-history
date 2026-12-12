# Distant near ties at a fixed level

Use [Theorem 24](uniform.md), with the same notation, inputs and pending checks. Put
$$
 A_T(u)=\{j:B(0,y_j)-L(0,y_j)\le u\}.
$$
Measure diameters by differences of the first coordinates. Let $b>0$ be as in (INU8).

**Theorem 25. Author proof pending checks.** At the selected $t_*$ there are constants $C,c>0$ such that for every integer $1\le D\le T$ and real $u>0$,
$$
 \mathbb P\{\operatorname{diam} A_T(u)\ge D\}
 \le C u(1+u)^C D^{-b/2}\sqrt{\log(2D)}+C e^{-c\sqrt D}.
 \tag{IND1}
$$
In particular
$$
 \mathbb P\{\operatorname{diam} \mathcal K_T\ge D\}
 \le C D^{-b/2}\sqrt{\log(2D)}.
 \tag{IND2}
$$

**Step 1. A partition.** Work in the finite problem of [Theorem 24](uniform.md) with $R\ge T^2$ and $h=0$. Use $P=P_0$, $M=M_0$, and replace $A_T(u)$ temporarily by $\{j:P(j)\ge M-u\}$. The argument uses only large $D$ since the constant in the exponential term can absorb bounded values of $D$. Choose $r$ dyadic in $[D/8,D/4]$. Take $u$ with $r\ge C(1+2u)^2$, since the other case follows by increasing the polynomial in (IND1). Call a tested terminal good when all the events $\mathcal B_{j,d}$ in Step 2 of [Theorem 24](uniform.md) are absent.

Choose $w=\lceil C_1 r^{1-b}\rceil$ with $C_1$ large enough that (INU8) gives error at most $w$. Partition the first coordinate into cells $[l w,(l+1)w)$ for integers $l$. Use just the cells meeting $[0,T]$. Let $\mathcal C_l$ consist of indices $j\in[0,T]$ in cell $l$ or one of the three nearest cells on each side. Each index belongs to at most seven such sets. All indices are accessible for $T$ large, since $R\ge T^2$ and $t$ is interior. For large $D$ the diameter of $\mathcal C_l$ is smaller than $D/2$, so its complement is nonempty.

At distances $s\in[r/2,r)$ before the cut take the sites with first coordinate $i$ satisfying
$$
 lw-w\le i+st<(l+1)w+w.
$$
Write $S_l$ for the set of sites over these distances. For differentiable functions of the weights let
$$
 \partial_l=\frac1r\sum_{x\in S_l}\phi(\omega_x)\partial_{\omega_x},
 \qquad Z_l=\frac1r\sum_{x\in S_l}\phi'(\omega_x).
 \tag{IND3}
$$
The finite scores have unique maximizing paths almost surely since distinct paths through the cut visit different vertices and all weights are continuous. At differentiability points $0\le\partial_lP(j)\le1$ by nonnegativity and the number of levels being changed. For good $j$ with $P(j)\ge M-2u$, (INU8) and (INU6) imply
$$
 \partial_l P(j)\ge c_0\quad\text{if }j\text{ belongs to cell }l,\qquad
 \partial_l P(j)=0\quad\text{if }j\notin\mathcal C_l.
 \tag{IND4}
$$
The first assertion follows since the entire relevant path segment lies in $S_l$. For the second, any terminal whose segment meets $S_l$ lies within $2w$ of the core cell when the path satisfies (INU8).

![Core cell, expanded cell, and the tested path strip](diameter.svg)

**Step 2. Cost of bad indices.** Let $\mathcal F$ denote the event that some bad $j$ has $P(j)\ge M-2u$. We have
$$
 \mathbb E\left[N(0,2u){\bf1}_{\mathcal F}\right]\le C e^{-c\sqrt r}.
 \tag{IND5}
$$
Indeed sum over the index $j$ and its possible failed dyadic scales $d\ge r/2$. As in (INU11), the cost at each scale is at most
$$
 C e^{-c\sqrt d}\mathbb E\left[N(8d,2u+16d+1)^2\right].
$$
The second moment is at most a polynomial in $d$ by Step 6 of [Theorem 24](uniform.md). This proves (IND5).

**Step 3. Integration by parts.** Write
$$
 \Delta_l=\max_{j\in\mathcal C_l}P(j)-\max_{j\notin\mathcal C_l}P(j),
 \qquad
 \Psi_l=\max\left(0,\min\left(1,\frac{\Delta_l+2u}{4u}\right)\right).
$$
These functions are Lipschitz in the finitely many weights, with piecewise affine restrictions to each coordinate line. Independence and uniformity, with $\phi(0)=\phi(1)=0$, give
$$
 \mathbb E\partial_l\Psi_l=-\mathbb E[\Psi_l Z_l].
 \tag{IND6}
$$
A nonzero $\Psi_l$ requires a terminal within $2u$ of $M$ in $\mathcal C_l$, so $\sum_l\Psi_l\le7 N(0,2u)$. Where its derivative can be nonzero both maximizing terminals in $\Delta_l$ are within $2u$ of $M$. On $\mathcal F^c$, the second of these terminals has zero derivative by (IND4), so $\partial_l\Psi_l\ge0$. If the diameter at tolerance $u$ is at least $D$, take $l$ to be the cell containing the global maximizing terminal. At least one tested near terminal lies outside $\mathcal C_l$, and $0\le\Delta_l\le u$. Consequently $\partial_l\Psi_l\ge c_0/(4u)$ there on $\mathcal F^c$. The exceptional points where a derivative is undefined form a null set by continuity of the distributions of differences between distinct path scores.

On $\mathcal F$ apply the bound $1/(4u)$ in absolute value for each nonzero derivative, over at most $7 N(0,2u)$ cells. From (IND5) and (IND6),
$$
 \mathbb P\{\operatorname{diam} A_T(u)\ge D\}\le
 C u\mathbb E\sum_l\Psi_l |Z_l|+C e^{-c\sqrt r}
 \tag{IND7}
$$
with the finite interpretation of $A_T$.

**Step 4. The divergence at a selected cell.** Each $S_l$ has at most $C r^{2-b}$ sites, so
$$
 \mathbb P(|Z_l|>v)\le 2\exp(-c v^2 r^b).
$$
Indeed $\phi'(\omega_x)$ is symmetric, of absolute value at most one, so its moment generating function at any real $q$ is at most $\cosh q\le e^{q^2/2}$. Use independence in (IND3) and optimize.

Put $v_0=A r^{-b/2}\sqrt{\log(2r)}$. The part where $|Z_l|\le v_0$ in the expectation in (IND7) is at most $C v_0(1+u)^C$ by Theorem 24 in the finite case. For the other part use (INU2) to obtain the bound
$$
 \sum_l\sum_{j\in\mathcal C_l}
 \mathbb E\left[{\bf1}_{E_j(2r,2u+4r+1)}
                 |Z_l|{\bf1}_{|Z_l|>v_0}\right]
 \le 7\,\mathbb E N(2r,2u+4r+1)
              \max_l\mathbb E[|Z_l|{\bf1}_{|Z_l|>v_0}].
$$
Here $Z_l$ is independent of the environment with the slab deleted. The first expectation on the right is at most a polynomial in $r$ by Theorem 24. The maximum is at most $C r^{-b/2}\exp(-c A^2\log(2r))$ by the tail bound and Cauchy–Schwarz. Taking $A$ sufficiently large proves (IND1) in the finite problem.

**Step 5. Transfer.** For fixed $T$ and $\epsilon>0$, two stationary terminals within slack $u$ give the corresponding finite event with slack $u+\epsilon$ eventually almost surely as $R\to\infty$. Apply Fatou's lemma and then send $\epsilon$ to zero. Finally the conditional construction in [Corollary 23](competitors.md) realizes the admissible terminals as a subset of the terminals at slack one for another field with the correct conditional distribution. Thus the diameter bound transfers too, proving (IND2).

**Scope.** In particular the moments of every order strictly below $b/2$ of the diameter of the admissible set are bounded independently of $T$. The exponent obtained by this argument is small. The estimates do not compare the locations of winners seen from different starting points or after resampling the remote profile. They therefore leave open the covariance and predictor estimates.

