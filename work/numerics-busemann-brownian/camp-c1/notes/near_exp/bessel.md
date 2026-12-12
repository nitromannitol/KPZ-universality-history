# A square-summable family of tests at the actual source

Work with the equilibrium open tandem and $0<z<1$ of [Theorem 12](gradient.md). Write $\mathcal H$ for the one-sided infinite product $L^2$, ordered from the newest queue upstream to the older downstream queues. Operators and inner products below may be complexified. The transfer $\mathcal T$ in (NG3) acts on $\mathcal H$.

**Theorem 15. Author proof.** For a two-queue function $v\in L^2(\nu_2)$ let
$$
f=z(\Delta_2-\Delta_1)^* v,\qquad
U_N=(-K_N)^{-1} f,\qquad d_N=\Delta_N U_N\quad(N\ge2).
$$
In particular $v=\mathbf1_{x_1=x_2=0}$ gives $f=\mathbf1_{\{x_1=0,x_2=1\}}-\mathbf1_{\{x_1=1,x_2=0\}}$. Put $\widehat v=v-\mathbb E[v\mid x_1]$. In the infinite product representation,
$$
\sum_{N=2}^\infty |\langle d_N,\phi\rangle|^2
\le\|\widehat v\|_2^2\|\phi\|_2^2\qquad(\phi\in\mathcal H).
\tag{NS1}
$$
Thus the fixed-cylinder fourth-power assertion of (NG3) improves to square summability against every fixed test at this family of sources.

There are bounded operators $\mathcal U,\mathcal E$ on $\mathcal H$, specified below, such that $d_N=\mathcal T^{N-2}\mathcal U\widehat v$. The series in the following display converges in operator norm on the open unit disc and satisfies
$$
\left\| I-\sum_{n\ge0}\lambda^n\mathcal E\mathcal T^n\mathcal U\right\|\le1
\qquad (|\lambda|<1).
\tag{NS2}
$$
In particular for every integer $M\ge1$,
$$
\left\| I-\sum_{n=0}^{M-1}(1-n/M)\mathcal E\mathcal T^n\mathcal U\right\|\le1 .
\tag{NS3}
$$
Both bounds concern the indicated observed gradients.

## Step 1. Introduce forcing at the newest pair

Use $N$ queues in their original numbering $1,\ldots,N$ and let $\mathcal P$ average out $x_N$. Write $J_N$ for the right inverse of $\Delta_N$ with zero $\mathcal P$-mean. Explicitly it sums over $0\le k<x_N$ in that coordinate and subtracts the conditional geometric average of the resulting function. This is bounded uniformly in $N$ by the one-coordinate estimate of Theorem 12. For a proposed gradient $d$ define
$$
\mathcal E d=(I-\mathcal P)d-\Delta_{N-1} J_N d .
$$
This acts only on the two newest coordinates in the infinite representation, is bounded and has zero conditional mean.

For an old function $g$ and a new forcing $v'$ solve on $\mathcal P D=0$ the weak equation
$$
\langle -K_N D,H\rangle
=z\langle g,\Delta_N H\rangle+z\langle v',\mathcal E\Delta_N H\rangle
\qquad(\mathcal P H=0).
\tag{NS4}
$$
The right side gives a bounded functional on this closed space. By (NG4) the generator and its semigroup preserve the space, so the exponential inverse for fixed $N$ from Theorem 12 solves the equation uniquely there. In the first term $g$ is extended by ignoring $x_N$.

Write $d=\Delta_ND$ and $a=\mathcal P d$. As in (NG2), testing (NS4) against $D$ and completing the two squares gives
$$
\|d\|_2^2+\|a-g\|_2^2+
\|\mathcal E d-v'\|_2^2+
\sum_{i=1}^{N-1}\|\Delta_iD-\Delta_{i-1}D\|_2^2
=\|g\|_2^2+\|v'\|_2^2.
\tag{NS5}
$$
In particular $d=\mathcal T g+\mathcal U v'$ for a contraction $\mathcal U$ consistent under extension by unused downstream coordinates. Indeed $\mathcal E$, its adjoint and the conditional projection only involve the newest two coordinates. The right-side function in (NS4) ignores every downstream coordinate ignored by the data beyond those two. The same is true of the solution by autonomy of the upstream queues and uniqueness. The action with $v'=0$ is exactly (NG1). In the reversed coordinate ordering and by extension from cylinders, (NS5) gives
$$
\|\mathcal T g+\mathcal U v'\|_2^2+
\|\mathcal E(\mathcal T g+\mathcal U v')-v'\|_2^2
\le \|g\|_2^2+\|v'\|_2^2
\qquad(g,v'\in\mathcal H).
\tag{NS6}
$$

## Step 2. Identify the two-queue source

At two queues let $U_1=\mathcal P U_2$ where $\mathcal P$ averages out $x_2$. Then
$$
-K_1 U_1=\mathcal P f=-z\Delta_1^*\mathcal P v,
\qquad
\Delta_1U_1=-\mathcal P v.
$$
The last identity follows from $-K_1=z\Delta_1^*\Delta_1$ and injectivity of $\Delta_1^*$ since $\Delta_1$ has a bounded right inverse. Put $D=U_2-U_1$. For every $\mathcal P H=0$,
$$
\begin{aligned}
z^{-1}\langle-K_2 D,H\rangle
&=\langle v,\Delta_2 H-\Delta_1H\rangle
+\langle\Delta_1U_1,\Delta_2 H\rangle\\
&=\langle\widehat v,\mathcal E\Delta_2 H\rangle .
\end{aligned}
$$
Here $K_2 U_1=K_1U_1+(b_2-z)\Delta_1U_1$ and $\mathcal P\Delta_1H=0$. Consequently $d_2=\mathcal U\widehat v$. For larger $N$ use (NG6). For the empty-pair indicator the claimed source follows by the adjoint formula $\Delta_i^*=z^{-1}B_i-I$.

## Step 3. Transfer estimates

Dropping the observed term in (NS6) and iterating from zero gives
$$
\left\|\sum_{j=0}^{M-1}\mathcal T^j\mathcal U v_j\right\|_2^2
\le \sum_{j=0}^{M-1}\|v_j\|_2^2.
$$
Indeed successively insert $v_{M-1},v_{M-2},\ldots,v_0$ in that order. Applying duality with $v_j$ scalar multiples of $\widehat v$ and increasing $M$ proves (NS1).

For $|\lambda|<1$ set $d=(I-\lambda\mathcal T)^{-1}\mathcal U v'$ and take $g=\lambda d$ in (NS6). This yields
$$
(1-|\lambda|^2)\|d\|_2^2+\|\mathcal E d-v'\|_2^2\le\|v'\|_2^2 ,
$$
proving (NS2). For fixed $0<r<1$ take $\lambda=r e^{i\theta}$ and integrate the operator inside the norm of (NS2) against
$$
\frac{1}{2\pi M}\left|\sum_{j=0}^{M-1} e^{i j\theta}\right|^2\,d\theta .
$$
This is a probability measure whose $n$th Fourier coefficient is $(1-|n|/M)^+$. Letting $r\uparrow1$ in the resulting finite sum proves (NS3).

## First missing step

The fixed test in (NS1) cannot vary with $N$. For instance, orthonormal vectors in an infinite-dimensional space satisfy the same squared bound against fixed tests but do not have summable squared norms. The special structure of $\mathcal T$ would need to enter to get (NG7). The observed estimates (NS2) and (NS3) leave the state gradient itself uncontrolled as $\lambda$ tends to one. These are first-response estimates at the exponential law.
