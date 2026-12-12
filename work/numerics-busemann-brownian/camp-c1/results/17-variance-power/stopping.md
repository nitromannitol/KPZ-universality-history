# Ordinary scores on a wide interval of starts

Use independent uniform weights, a direction $t$ satisfying [15, (AT1)](../15-all-lengths/proof.md), and the notation of [the mean costs](../15-all-lengths/proof.md). In particular $R_{m,x}(y)=R_x^m(y)$ is the reward from column $x$ to first entrance in column $y$ at height $m$, centered by the supporting plane. Put $U_{m,x}=\max_{y\geq x}R_{m,x}(y)$, $U_m=U_{m,0}$, $D_m=\mathbb E|U_m|$, $a_m(j)=-\mathbb E R_{m,0}(j)$ and $e_m=\min_{j\geq0}a_m(j)$. For $A\geq D_m+e_m$ write $w=w_m(A)=|\{j\geq0:a_m(j)\leq2A\}|$.

**Theorem 1.** Proved, author claim. There is a constant $C$ depending only on the law and direction such that for every positive integer $m$, every $A\geq D_m+e_m$, every nonempty finite interval $I$ of integer columns and every $z\geq1$,
$$
 \mathbb P\{\max_{x\in I}U_{m,x}>z A\}
 \leq C\left(\frac1z+\frac{|I|}{w z^2}\right)\,.
\tag{ST1}
$$

The fixed-time mean bound comes from [15, Step 1](../15-all-lengths/proof.md). The interval of displacements is given by [the mean costs, Step 1](../15-all-lengths/proof.md). The new step is to test a large score at a bounded stopping time. If any of several successive slabs has such a score, its starting column can be reached by concatenating deterministic displacements in the preceding slabs. Conditioning on failure of the preceding tests multiplies the expected cost by at most two per slab in the sum of costs. Repeating the stopped strategy forces nonpositive expected reward.

## Proof

**Step 1. A bounded number of slabs, proved.** Use slabs of $m$ rows. Suppose a rule from a fixed starting vertex in row zero stops after $\tau$ slabs, where $1\leq\tau\leq M$ is a stopping time for the independent slabs with $M$ a deterministic integer. Suppose the rule chooses a path to first entrance on row $m\tau$ using only the stopped slabs, with integrable centered reward $Y$. Then $\mathbb E Y\leq0$.

Indeed use the rule repeatedly, starting each new path at the first entrance of the preceding one and translating the new slabs to its starting vertex. Independence of the unused slabs and translation invariance give independent copies of $(\tau,Y)$. Fix a large deterministic integer $n$ and begin another application as long as at least $M$ of the $n$ slabs remain. The decision to begin application $j$ is independent of its reward. Thus the expected sum of the rewards equals $\mathbb E Y$ times the expected number of applications. This number is at least $(n-M)/M$. Complete to height $nm$ by vertical steps with total centered reward at least $-|\mu_2|Mm$, where $\mu_2$ is the vertical coefficient of the supporting plane. The complete path has expected reward at most $\mathbb E U_{nm}\leq0$ by [15, Step 1](../15-all-lengths/proof.md). Let $n$ tend to infinity with $m,M$ fixed.

**Step 2. The test in one slab, proved.** By [the mean costs, Step 1](../15-all-lengths/proof.md) the minimizing interval of cost at most $2A$ consists of $w$ consecutive displacements, beginning at some $j_0$. Include also $j_0+w$, at cost at most $2A+\mu_1$ by extending a path by a horizontal step. Since $A\geq D_m\geq1/4$ by the independent initial weight, all these displacements have
$$
 \mathbb E R_{m,0}(j)^-\leq C_1 A\,.
\tag{ST2}
$$
Indeed $\mathbb E R_{m,0}(j)^+\leq D_m$. The constant $C_1$ is independent of all the scale parameters.

Fix a small constant $c_0>0$ to be chosen below, take $z$ sufficiently large and set $K=\lfloor c_0 z\rfloor\geq1$. Number the slabs $0,1,\ldots$ from the bottom. For $K\leq i\leq 2K$ test in slab $i$ the event that $U_{m,x}>zA$ for some $x$ in the interval
$$
 I_i=[i j_0,\,i j_0+K w]\cap\mathbb Z\,.
$$
The event uses the ordinary scores in that slab alone. These events are independent with the same probability $p$. For every $x\in I_i$ fix a deterministic decomposition of $x$ as a sum of $i$ integers in $[j_0,j_0+w]$, possible since $i\geq K$.

First use only the test at $i=K$. Connect to the maximizing $x$ by those deterministic displacements in the preceding $K$ slabs, and take the ordinary maximizing path in slab $K$ from $x$. All maximizers can use least ties. Attainment and integrability follow by [15, Step 1](../15-all-lengths/proof.md) and the finite interval of starts. By independence the cost of the connection in expectation is at most $C_1 K A$. The maximum in the last slab has expected positive part at least $z A p$ and expected negative part at most $D_m$ by a single fixed start. Nonpositivity of the expected total reward gives
$$
 p\leq (1+C_1 K)/z\leq1/2
\tag{ST3}
$$
for $c_0$ small and $z$ large.

**Step 3. The first successful test, proved.** Stop after the first successful slab $i\in[K,2K]$, or after slab $2K$ if all tests fail. On success, choose its maximizing $x$ and the preceding connection from Step 2. Conditional on this successful slab and the index $i$, earlier tested slabs are independent with their original laws conditioned individually on failure. Untested slabs have their original laws. Each displacement and starting column in the connection is fixed by $x$ and $i$, so (ST2) and (ST3) bound the expected negative part in each earlier slab by $2C_1 A$. If all tests fail, use displacement $j_0$ in every slab, with the same bound on the expected negative parts.

![A stopped path using the first slab with a high score](stopping.svg)

The shaded intervals show possible starts in each tested slab. The path to the selected column uses displacements chosen from the fixed interval of affordable displacements.

By Step 1 the expected reward of this rule is nonpositive. Therefore
$$
 z A\{1-(1-p)^{K+1}\}\leq 2C_1(2K+1)A\,.
$$
Take $c_0$ sufficiently small and then $z$ sufficiently large so that the expression in braces is at most $1/2$. Since $(1-p)^{K+1}\leq e^{-(K+1)p}$ this gives $p\leq C/z$. Translation invariance and a covering by at most $1+|I|/(Kw)$ intervals now give (ST1). Bounded $z$ are covered by increasing the constant.
