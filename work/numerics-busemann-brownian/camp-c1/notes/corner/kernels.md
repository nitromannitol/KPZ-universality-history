# Two frequencies at a turning point

Use the state family and the notation in [the corner report](REPORT.md), after (DC26). For real $z,w$, let
$$
 \begin{aligned}
 A(w)f&=\mathbb E\big[e^{\mathrm iw(B(0,e_1)-1/2)}\tau_{e_1}f\mid\mathcal P_0\big],\\
 Q(z)f&=\mathbb E\big[e^{-\mathrm iz(B(-e_2,0)-1/2)}\tau_{-e_2}f\mid\mathcal P_0\big],\\
 \phi(w)&=\int_0^1 e^{\mathrm iw(u-1/2)}\,du .
 \end{aligned}
$$
Write $A=A(0)$ and $Q=Q(0)$. These are contractions of $L^2(\mathcal P_0)$ and commute at a common argument by (DC27).

**Proposition.** Proved at author level. For $\phi(w)\phi(-z)\ne0$,
$$
 Q(z)A(w)=\phi(w-z)
 \left(\frac{QA(w)}{\phi(w)}+\frac{Q(z)A}{\phi(-z)}-QA\right).
 \tag{KF1}
$$
Moreover $Q(z)A(w)=0$ whenever $w-z$ is a nonzero integer multiple of $2\pi$, with no denominator condition. If $X,Y$ denote the same conditional kernels as $A,Q$ with their respective exponentials replaced by $B(0,e_1)-1/2$ and $B(-e_2,0)-1/2$, then
$$
 YX=\tfrac1{12}QA.
 \tag{KF2}
$$
The latter identity may be read on bounded input functions, with the composition interpreted by conditional integration. It does not require bounded derivative kernels on $L^2$.

Proof. At the intermediate vertex $x=-e_2$ put $D=B(0,x+e_1)$. Then recovery gives
$$
 B(x,x+e_1)=\omega_x+D^+,\qquad B(x,0)=\omega_x+D^- ,
$$
where $D^-=(-D)^+$. The input and output states $\mathcal P_0$ and $\mathcal P_{x+e_1}$ depend only on weights other than $\omega_x$. So does $D$, which is readable from the endpoint states by coalescence. The Markov property allows the operator product to be computed using this actual triple of states. Given the endpoints, integration of $\omega_x$ therefore leaves the multiplier
$$
 \phi(w-z)e^{\mathrm iwD^+-\mathrm iz D^-}
    =\phi(w-z)(e^{\mathrm iwD^+}+e^{-\mathrm izD^-}-1).
$$
The three terms give (KF1) and the separate zero assertion, initially on bounded functions and hence by contraction on $L^2$. For (KF2) the multiplier after integration of the product is $\int_0^1(u-1/2)^2\,du$ since $D^+D^-=0$. The moments in 01 justify the integrations.

The identity at two frequencies treats a single turn. In particular, (KF2) does not permit replacing $YA^kX$ by $\tfrac1{12}QA^{k+1}$ for $k>0$. Only $A,Q$ without edge weights are known to commute. For the horizontal covariance at lag $k+1$ the required term is the stationary matrix element of $XA^kX$ minus $(\mu_1-1/2)^2$. Bounds on the negative part of these matrix elements have not been obtained from (KF1).
