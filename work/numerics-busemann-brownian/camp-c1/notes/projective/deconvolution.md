# A deconvolution identity for the uniform queue

All statements here are author claims. We work with the selected stationary uniform model in [the projective report](REPORT.md), using its assumptions of existence, positive means above $1/2$, moments and recovery. We include constants in the real ray space $L^2(\nu)$ and let $QF$ denote the conditional mean of the bottom observable $F$ given the upper row $A=(A_i)_{i\ge0}$ as in [the one-row calculation](noise.md). Write $R=Q^*$, $S$ for the left shift on ray arguments and $I=(I_i)_{i\ge0}$ for the bottom ray. Recall
$$
 I_i=W_i+(A_i-J_{i+1})^+,
 \qquad J_i=W_i+(J_{i+1}-A_i)^+,
$$
with independent fresh uniforms $W_i$ independent of $A$. By (J8) the current $J_i$ uses only $A,W$ at indices at least $i$.

## Theorem 37. Density from large observations

For $L\ge0$ set $\mathcal D_L=\{F\in L^2(\nu):F(I)=0\text{ on }I_0\le L\}$. For every integer $k\ge1$,
$$
 \overline{Q^k\mathcal D_{L+k}}=\mathcal D_L.
 \tag{D37.1}
$$
In particular $R$ is injective. More precisely, $R^k f$ vanishes on $I_0>L+k$ if and only if $f$ vanishes on $I_0>L$. This result does not bound the cost of approximating a given vector in (D37.1).

### Step 1. Two uniforms

Let $a\in C_c^\infty((0,\infty))$, extended by zero. Let $b(y,V)$, $y\ge0$, be smooth in $y$ with support in a fixed compact subinterval of $(0,\infty)$, measurable in its tail argument $V$, and uniformly bounded with all its $y$ derivatives. For $x,s\in\mathbb R$, $y\ge0$ set
$$
 \begin{aligned}
 G(s,y,V)&=\sum_{j\ge0}\big(a'(s-j)b(y+j,V)-a(s-j)b_y(y+j,V)\big),\\
 F(x,y,V)&=\sum_{l\ge1}G_s(x-l,y,V).
 \end{aligned}
 \tag{D37.2}
$$
The number of nonzero summands is uniformly bounded, since $b$ cuts off $j$ and $a$ cuts off $s-j$. In particular $F$ is bounded. If $a$ is supported above $L$, then $F$ vanishes at $x\le L+1$. Telescoping gives
$$
 \int_0^1 F(s+w,y,V)\,dw=G(s,y,V).
 \tag{D37.3}
$$
Put $Y=(A_1-J_2)^+$, $T=(J_2-A_1)^+$ and $V=(I_i)_{i\ge2}$. Conditional on $A$ and $W_i$ for $i\ge2$, the two uniforms $W_0,W_1$ yield
$$
 \begin{aligned}
 \mathbb E[F(I_0,I_1,V)\mid A,(W_i)_{i\ge2}]
 &=\int_0^1 G((A_0-T-w)^+,Y+w,V)\,dw\\
 &=a(A_0-T)b(Y,V)\\
 &=a(A_0)b(Y,V).
 \end{aligned}
 \tag{D37.4}
$$
Indeed $G$ vanishes at nonpositive first arguments, so the positive part can be dropped. The $j$ term in the integral equals the drop from $w=0$ to $w=1$ of $a(A_0-T-w-j)b(Y+w+j,V)$ and the drops telescope. The last equality uses $Y T=0$ and $b(0,V)=0$.

### Step 2. Iteration along the ray

Take a nonnegative $b_*(y)\in C_c^\infty((0,\infty))$ with
$$
 r(A)=\mathbb E[b_*((A_0-J_1)^+)\mid A],\qquad
 \bar r=\mathbb E r(A)>0 .
$$
Such a choice exists since $\mathbb E I_0>1/2$ and $I_0=W_0+(A_0-J_1)^+$. For every $m\ge1$ and every list $a_0,\ldots,a_{m-1}$ in $C_c^\infty((0,\infty))$ with $a_0$ supported above $L$, the product
$$
 a_0(A_0)\cdots a_{m-1}(A_{m-1})(S^m r)(A)
 \tag{D37.5}
$$
is exactly $QF$ for some bounded $F\in\mathcal D_{L+1}$.

Start at the final factor $a_{m-1}$ with $b=b_*$ in (D37.2). At each preceding index, take the function already constructed on the remaining coordinates, say $F_1(y,V)$, and set $b(y,V)=\int_0^1 F_1(y+w,V)\,dw$. This $b$ has the required smoothness, support in its first argument and bounds on derivatives. Indeed by (D37.3) it is the corresponding $G$, whose first argument ranges over the support of the preceding $a$ extended by bounded nonnegative integer shifts. Shifting (D37.4) to this index, averaging $b(Y,V)$ over the remaining fresh uniforms is the same as applying $Q$ to $F_1$ on the remaining ray. The extra A-dependent factor in (D37.4) is the desired next $a_i(A_i)$. This proves (D37.5) by induction.

### Step 3. Density

Fix a product of the indicated smooth tests on the first $d\ge1$ sites. For $m\ge d$ replace all extra tests in (D37.5) by the constant one by bounded approximation, using $A_i>0$ almost surely. The product on $d$ sites times $S^m r$ therefore belongs to the closed linear space $\overline{Q\mathcal D_{L+1}}$. Cesàro averages of $S^m r$ converge to $\bar r$ in $L^2$ by horizontal ergodicity. Hence the product on $d$ sites itself belongs to this space. Such tests span a dense subspace of $\mathcal D_L$, by cylinder approximation and approximation of interval indicators by bounded smooth functions on the positive half-line. The opposite inclusion holds because $I_0\le A_0+1$. This proves (D37.1) at $k=1$, and applying the continuous map $Q$ successively gives every $k$. The assertion for $R^k$ is its orthogonal-complement formulation, including injectivity since $I_0>0$ almost surely. $\square$

## Proposition 38. Explicit tests in the two-row kernel

Let $\psi$ be smooth and one-periodic, vanishing near each integer and of zero integral on $[0,1]$. With $b$ as in Step 1, define the following observable for $x=I_0$, $y=I_1$, $V=(I_i)_{i\ge2}$:
$$
 F(x,y,V)=\sum_{j=0}^{\lfloor x\rfloor-1}
 (\lfloor x\rfloor-j)
 \big(\psi''(x)b(y+j,V)-\psi'(x)b_y(y+j,V)\big).
 \tag{D38.1}
$$
Then $Q^2 F=0$. In addition the closure of $Q(\ker Q^2)$ contains every phase space
$$
 \mathcal L_i=\{u(\{I_i\},I_{i+1},\ldots):
      u\in L^2,\ \int_0^1u(s,I_{i+1},\ldots)\,ds=0
      \text{ a.s.}\}
$$
of [Proposition 5](phase.md). In particular $\ker Q^2$ strictly contains $\ker Q$.

**Proof.** In (D37.2) take $a(s)=\psi(s)$ on $s>0$ and zero elsewhere. The sum over $l$ now has at most $\lfloor x\rfloor$ terms for fixed $x\ge0$, yielding exactly (D38.1) by periodicity. The first moment bound on $F^2$ follows from boundedness of the derivatives, the fixed cutoff in $j$, and the second moment of $I_0$. Equations (D37.3) and (D37.4) hold by the same telescoping. Thus $QF$ is $\psi(A_0)$ times a function of $A_i$ for $i\ge1$. It is killed by a second $Q$ by the independent uniform fractional part.

For density repeat Step 2 with this $a$ only at the very first index. The output is (D37.5) with $\psi(A_0)$ as the first factor. The argument of Step 3 gives all products of $\psi(A_0)$ with bounded tail tests in the closure. Periodic smooth functions of mean zero vanishing near the integers are dense in the centered $L^2$ space on $[0,1]$, for example by subtracting a smooth interior test of integral one times the mean of each approximant. Independence of $\{A_0\}$ and the tail gives the assertion for $i=0$. Since $S$ commutes with $Q$, the same holds at every $i$. Nonzero $\mathcal L_0$ gives strict containment. $\square$

## Limits for prediction

These are qualitative statements about a transfer, with no uniform inverse bound. In fact every approximation $Q^k F$ of one with $F\in\mathcal D_k$ and $L^2$ error at most $1/2$ must have $\|F\|_2\ge (2\sqrt{\mathbb P\{I_0>k\}})^{-1}$ by testing against the constant one. This grows faster than any power by [01](../../results/01-moments/proof.md). Proposition 5 applies to (D38.1), but the estimates for its orthogonal complement remain open. Density of $Q^k\mathcal D_k$ does not assert density of $\bigcup_k\ker Q^k$.
