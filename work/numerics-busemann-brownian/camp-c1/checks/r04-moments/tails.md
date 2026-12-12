# Replacing the tagged covariances by area sums

Use [Theorems 4 and 5](palm.md), a fixed integer $L\geq1$ and $z_i=(i,L)$. Write
$$
 u_i=u(z_i),\quad v_i=v(z_i),\quad U'_i=U_{z_i},\quad V'_i=V_{z_i},\quad
 U=U_0,\quad V=V_0,\quad V^-=V_{-e_1}\,.
$$
Set $a=c_U L$, $b=c_V L$, $M=\lfloor a\rfloor$, $K=\lfloor b\rfloor$ and $\theta(x)=(x-\lfloor x\rfloor)(1-x+\lfloor x\rfloor)$. The nonnegative deviations on either side of the two cutoffs are
$$
 h_i=(-u_i)_+,\quad k_i=(-v_i)_+,\quad
 e_i=h_i+u_i\mathbf1_{i\le M},\qquad f_i=k_i+v_i\mathbf1_{i\le K}\,.
$$
In particular $e_0=f_0=0$. Put
$$
 R_U=\sum_{i\ge1}\mathbb E[e_i(V'_{i-1}+V^-)],\qquad
 R_V=\sum_{i\ge1}\mathbb E[f_i(U'_i+U)]\,.
$$

**Theorem 6.** Author proof pending the lead's check. For each integer $i$,
$$
 d_U\mathbb E_{Q_U}(X_L-i)_+=\mathbb E h_i,\qquad
 d_U\mathbb E_{Q_U}(i-X_L)_+=\mathbb E (u_i)_+
 \tag{MC15}
$$
and similarly with $V,Y,k,v$. Further,
$$
 \sum_{i\ge1}\mathbb E e_i=\frac{d_U}{2}
 \left(\operatorname{Var}_{Q_U}X_L-\theta(a)\right),\quad
 \sum_{i\ge1}\mathbb E f_i=\frac{d_V}{2}
 \left(\operatorname{Var}_{Q_V}Y_L-\theta(b)\right).
 \tag{MC16}
$$
The identity for the term $D_L$ of (MC11) is
$$
 \begin{aligned}
 D_L={}&-\operatorname{Cov}(u_{M+1},v_M)-\operatorname{Cov}(u_{K+1},v_K)\\
       &+R_U+R_V+d_Ud_V(\theta(a)+\theta(b))\,.
 \end{aligned}
 \tag{MC17}
$$
By [09, Theorem 2](../../results/09-labels/proof.md), for every $\delta>0$,
$$
 -\operatorname{Cov}(u_{i+1},v_i)
 =\frac12\sum_{j=i}^{i+1}\operatorname{Var} B^1(0,z_j)
   +O_\delta(L^\delta)\qquad(i=M,K)\,.
 \tag{MC18}
$$

## Proof of Theorem 6

**Step 1. Inverting a rank, author proof.** The length of $[0,U)$ above $u_{i+1}$ is $(U-u_{i+1})_+-h_{i+1}$. Translation by $e_1$ in the first term gives
$$
 d_U Q_U(X_L>i)=\mathbb E(h_i-h_{i+1})\,.
$$
Since $u_i\to\infty$ almost surely as $i\to\infty$ and $h_i$ decreases, the expectations on the right telescope to the first formula in (MC15). The second follows by subtracting the means. Summing from $i=0$ and using $X_L\geq0$ gives
$$
 \sum_{i\ge0}\mathbb E h_i=\frac{d_U}{2}\mathbb E_{Q_U} X_L(X_L+1)\,.
$$
The sum of $d_U(a-i)_+$ over these $i$ equals $d_U(a^2+a+\theta(a))/2$. Subtract and use $\mathbb E_{Q_U}X_L=a$ to obtain (MC16). The same proof with $v$ gives both other assertions.

**Step 2. Summation by parts, author proof.** The product law and [09, Theorem 1](../../results/09-labels/proof.md) give $\mathbb P(h_i+k_i>0)\le C_A i^{-A}$ for each $A>0$ for $i\ge C(L+1)$. Indeed $u_i$ is the sum of a horizontal increment of $B^1-B^0$ of mean $d_U i$ and a vertical increment of mean $-d_A L$. The horizontal lower bound follows directly from (L1). For the vertical term bound the negative part by a sum of $J^0$ up to a length $\lfloor c i\rfloor\ge L$, with $c>0$ so small that its mean is below $d_U i/4$, and apply (L1). The same argument applies to $v_i$. Thus all sums below converge absolutely in expectation by Hölder and the moment bounds in 01.

As in Step 1, the length of the interval of $s\in[0,U)$ with $X_L(s)=i$ is
$$
 (U-u_i)_+-(U-u_{i+1})_+-h_i+h_{i+1}\,.
$$
Multiply by $i v_i$ and sum over $i\ge1$. In the first two terms translate by $e_1$, so $v_i$ becomes $v_{i-1}+V^-$ in the translated field. The result is
$$
 \begin{aligned}
 d_U\mathbb E_{Q_U}[X_L(\eta_L-\eta_0)]
 &=\sum_{i\ge0}\mathbb E\left[(h_i-h_{i+1})v_i+h_iV^-\right]\\
 &=\mathbb E h_0v_0+\sum_{i\ge1}\mathbb E h_i V'_{i-1}
                +\sum_{i\ge0}\mathbb E h_i V^-\,.
 \end{aligned}
$$
For $Y_L$ multiply the corresponding length by $i(u_{i+1}-U)$, since $\zeta_0=U$ on $Y_0=0$. Translation by $e_1$ in the first two terms changes $u_{i+1}-U$ to $u_i$. Summing gives
$$
 \begin{aligned}
 d_V\mathbb E_{Q_V}[Y_L(\zeta_L-\zeta_0)]
 &=\sum_{i\ge0}\mathbb E[(k_i-k_{i+1})u_{i+1}]
     +\sum_{i\ge1}\mathbb E k_i U\\
 &=\mathbb E k_0 u_0 +\sum_{i\ge0}\mathbb E k_i U'_i
                 +\sum_{i\ge1}\mathbb E k_i U\,.
 \end{aligned}
$$
Here $h_0=-u_0$ and $k_0=-v_0$. Subtracting $F\lambda L^2$ from the sum of the two left sides gives $D_L$ by the means from Theorem 5. Use the definitions of $e_i,f_i$ in the two right sides. Their contributions are $R_U,R_V$. Products of means give
$$
 d_Ud_V[-2ab+a^2+\theta(a)+b^2+\theta(b)]-F\lambda L^2
 =d_Ud_V[\theta(a)+\theta(b)]\,.
$$

**Step 3. Stationary covariance identity, author proof.** For any $i$ one has
$$
 D_i'=\operatorname{Cov}(u_i,V^-)=\operatorname{Cov}(v_i,U'_i)\,.
 \tag{MC19}
$$
In fact the two covariances on the two sides have identical increments as $i$ increases by one, since
$$
 \operatorname{Cov}(v_{i+1},U'_{i+1})-\operatorname{Cov}(v_i,U'_i)
 =\operatorname{Cov}(V,U'_{i+1})=\operatorname{Cov}(V^-,U'_i)\,.
$$
The difference is therefore constant in $i$. At $L=0$ it vanishes by evaluating at $i=0$. For fixed $L$ the difference from $L=0$ in each covariance tends to zero as $i\to+\infty$ by horizontal mixing. For the left covariance the change is $\operatorname{Cov}(u(i,L)-u(i,0),V^-)$. For the right it is $\operatorname{Cov}(v(0,L),U'_i)$ by vertical translation. Mixing follows by approximation in $L^2$ by functions of finite sets of the independent weights. This proves (MC19).

Writing $P_i=\operatorname{Cov}(u_i,v_i)$, the product difference identity and its translate yield
$$
 P_{i+1}-P_i=\operatorname{Cov}(u_{i+1},V'_i)+D_i'
             =D_i'+\operatorname{Cov}(v_{i+1},U)\,.
$$
Indeed the second equality uses $\operatorname{Cov}(u_{i+1}-U,V)=D_i'$. The remaining covariance terms in Step 2 are consequently
$$
 \begin{aligned}
 &-2P_0-\left(\sum_{i=1}^M\operatorname{Cov}(u_i,V'_{i-1})+\sum_{i=0}^M D_i'\right)
        -\left(\sum_{i=0}^K D_i'+\sum_{i=1}^K\operatorname{Cov}(v_i,U)\right)\\
 &=-P_M-D_M'-P_K-D_K'
  =-\operatorname{Cov}(u_{M+1},v_M)-\operatorname{Cov}(u_{K+1},v_K)\,.
 \end{aligned}
$$
This proves (MC17). Since $u_i=B^1(0,z_i)-B^0(0,z_i)$ and $v_i=B^2(0,z_i)-B^1(0,z_i)$, (L2) leaves only the covariance of the two $B^1$ increments in (MC18). Their difference has variance $\operatorname{Var} I^1_0$, a constant. Polarization completes the proof.
