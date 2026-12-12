# Independent increments in a stationary row

Let $(A_i)_{i\in\mathbb Z}$ and $(W_i)_{i\in\mathbb Z}$ be independent i.i.d. sequences of nonnegative integrable variables with $\mathbb EA_0>\mathbb EW_0$. Suppose $W_0$ is nonconstant with essential infimum zero. Consider the stationary queue
$$
 Y_i=W_i+(Y_{i-1}-A_i)^+,\qquad
 D_i=W_i+(A_i-Y_{i-1})^+=A_i+Y_i-Y_{i-1}.
 \tag{RN1}
$$
Here and below all variables are finite almost surely.

**Proposition RN, proved.** If the entire sequence $(D_i)$ has the law of $(A_i)$, then $Y_i$ is independent of $(D_j)_{j\leq i}$. There are only two possibilities for the three marginal laws.

1. For some $a,b>0$ the laws of $A_i,Y_i,W_i$ are exponential with rates $a,b,a+b$.
2. For some $c>0$ and $p,q\in(0,1)$ the respective laws are the laws of $c$ times geometric variables on $\{0,1,\ldots\}$ with successive mass ratios $p,q,pq$.

Thus an i.i.d. horizontal Busemann process in a nonconstant lower bounded i.i.d. vertex model, with finite horizontal mean strictly above the weight mean and stationary point-to-point limits, forces a translated law of one of these two types. This implication uses only the update (RN1) and independence of a fresh row. The proposition has no conclusion excluding a Brownian limit for dependent increments.

The proof uses an exponential tilt of the whole departure sum. A negative tilt makes the input transform finite without extra tail assumptions. A limiting conditional transform then forces independence at a corner.

## Step 1, proved. A stable queue forgets the initial condition

Write $X_j=W_j-A_j$. Iterating (RN1) gives
$$
 Y_n=\max\left\{Y_0+\sum_{i=1}^nX_i,\
 \max_{1\leq j\leq n}\left(W_j+\sum_{i=j+1}^n X_i\right)\right\}.
 \tag{RN2}
$$
At time zero start the same iteration at $-n$. The term with $Y_{-n}$ tends to $-\infty$ in probability by stationarity and the strong law. The other maximum increases to a finite random variable by the negative mean of $X_i$ and $W_{-n}/n\to0$ almost surely, the latter by summability of the tails. Consequently $Y_0$ equals this limit almost surely. This proves measurability of all queue variables up to time zero with respect to the inputs and services up to time zero, even without an adaptedness hypothesis.

## Step 2, proved. Independence of the state and the past departures

For $s>0$ put $a_s=\mathbb E e^{-sA_0}$, and tilt the law of each $A_i$, $i>0$, by $e^{-sA_i}/a_s$. Denote expectation under these independent tilted inputs and unchanged services by $\mathbb E_s$. For all $0<s<s_0$ with $s_0$ sufficiently small the mean of $X_i$ remains negative by dominated convergence. With $Y_0=y$ in (RN2) define
$$
 g_n(y)=\mathbb E_s\exp\{s(y-Y_n)\}.
$$
By (RN1), Step 1 and the i.i.d. output hypothesis, for $\mathcal D_0=\sigma(D_j:j\leq0)$ one has
$$
 \mathbb E[g_n(Y_0)\mid\mathcal D_0]
 =a_s^{-n}\mathbb E\left[\exp\left\{-s\sum_{i=1}^n D_i\right\}\mid\mathcal D_0\right]=1.
 \tag{RN3}
$$
Reverse the order of the first $n$ tilted input and service pairs in (RN2). The second maximum now has the representation $\max_{j\leq n,\,j\geq1}(W_j+\sum_{i=1}^{j-1}X_i)$, increasing to a finite limit $M$ by the argument of Step 1. The first term tends to $-\infty$ almost surely for fixed $y$. Thus $g_n(y)\to c_s e^{sy}$ with $c_s=\mathbb E_s e^{-sM}>0$, and $0\leq g_n(y)\leq e^{sy}$ for $y\geq0$. Fatou's lemma in (RN3) first gives $c_s\mathbb E e^{sY_0}\leq1$. Dominated convergence then gives
$$
 c_s\mathbb E[e^{sY_0}\mid\mathcal D_0]=1 .
$$
For each event of positive probability in $\mathcal D_0$ the conditional and unconditional transforms agree throughout $(0,s_0)$. Their uniqueness follows by tilting at $s_0/2$ and using uniqueness of the moment generating function near zero. This proves independence.

## Step 3, proved. Classification at a corner

Put $U=D_0$ and $V=Y_0$. These are independent by Step 2, and
$$
 L=\min(U,V)=W_0,\qquad R=U-V=A_0-Y_{-1}
$$
are independent by Step 1. Both signs of $R$ have positive probability. Indeed $\mathbb E R^+=\mathbb EA_0-\mathbb EW_0>0$. If $R\geq0$ almost surely, then $Y_0=W_0$ and $D_0=A_0+W_0-Y_{-1}$ has the law of $A_0$. Independence gives $|\mathbb E e^{itW_0}|=1$ near zero by cancelling the characteristic function of $A_0$, which forces $W_0$ constant. The two signs and independence of $L$ show that $U,V$ both have essential infimum zero, and that each has an atom at zero precisely when $L$ does.

Both variables have unbounded support. For some $d>0$, consecutive events $W_j>2d,A_j<d$ have positive probability at each prescribed finite run length and increase $Y_j$ by at least $d$ per step. For $D_0$, the independent event $W_0>2d,Y_{-1}<d$ gives $D_0>A_0+d$ on an event independent of $A_0$. A finite essential supremum for $A_0$ would contradict equality of the two marginal laws.

Write $T_U(t)=\mathbb P(U\geq t)$ and define $T_V$ correspondingly. For $z\geq0$ and every Borel set $H\subset[0,\infty)$,
$$
 \int_H T_U(t+z)\,dF_V(t)=\mathbb P(R\geq z)\mathbb P(L\in H),
$$
where $F_V$ is the distribution function of $V$. Dividing the Radon–Nikodym derivatives for $z$ and zero gives
$$
 T_U(t+z)=T_U(t)\frac{\mathbb P(R\geq z)}{\mathbb P(R\geq0)}
 \quad\text{for every }z\geq0\text{ and }F_V\text{-almost every }t .
 \tag{RN4}
$$
Use nonnegative rational $z$ first and then left continuity for $z>0$ to take one full measure set of $t$. Equivalently, the law of $U-t$ conditional on $U\geq t$ is a fixed law at all these $t$. Interchanging $U,V$ gives the companion identity.

If $L$ has no atom at zero, choose a sequence of positive $t_j$ in that full measure set decreasing to zero. The conditional laws at $t_j$ converge weakly to the law of $U$, as $\mathbb P(U=0)=0$. Hence $T_U(t_j+z)=T_U(t_j)T_U(z)$. Iterating, and approximating each $x\geq0$ from below by $\lfloor x/t_j\rfloor t_j$, gives $T_U(x+z)=T_U(x)T_U(z)$ by left continuity. A positive nonincreasing multiplicative tail vanishing at infinity is exponential. The same proof applies to $V$.

If $L$ has an atom at zero, then (RN4) holds at $t=0$, so the fixed conditional law is again the law of $U$. In particular $\mathbb P(U=t)=T_U(t)\mathbb P(U=0)$ for $F_V$-almost every $t$. On each bounded interval the right side is bounded below by a positive constant, so $V$ is supported on a locally finite set of atoms of $U$. By symmetry the atomic supports coincide. Let $c$ be their first positive point. The conditional law at $c$ gives $T_U(c+z)=T_U(c)T_U(z)$, so the support is $c\mathbb Z_+$ and the mass ratio is $T_U(c)\in(0,1)$. The same holds for $V$. In either case taking the minimum multiplies the tails and gives the stated law of $W_0$.

## Step 4, proved. Application to the LPP recursion

Subtract the essential infimum of the weights from every weight and from every positive-coordinate unit increment, which preserves (RN1). For horizontal sites $(-i,0)$ read the row from right to left. Use as $A_i$ the horizontal increment at $(-i,1)$, as $W_i$ the weight at $(-i,0)$, and as $D_i,Y_i$ the horizontal and vertical increments there. Recovery and additivity give (RN1). Upper point-to-point limits use only weights in rows at height at least one, so the upper sequence is independent of the services. Stationarity makes the output an i.i.d. copy in law under the horizontal independence hypothesis. The strict mean assumption gives stability, as required.
