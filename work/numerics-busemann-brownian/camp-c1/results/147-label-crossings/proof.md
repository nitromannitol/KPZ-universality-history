# A contact-spread identity from meetings of ordered label increments

Use the original weight law of [117](../117-limits/proof.md) and its stationary arriving profiles $H^a_i(t)$ at finitely many deterministic labels $a$. No moment bound on spatial sums is imposed. Take the fields jointly on the given weights. Write
$$
 J_i^a=H^a_{i+1}-H_i^a,\quad
 S_i^a=(J_i^a)^+,\quad R_i^a=(-J_i^a)^+,
      \qquad \sigma^2=\operatorname{Var}\omega .
$$
In the arriving convention the spatial increments have mean $a$. They are nondecreasing in $a$ by crossing and the point-to-point limit in 117. In particular all $S_i^a$ increase and all $R_i^a$ decrease weakly. These fields are jointly stationary, with finite second moments and ergodic under spatial shifts. Use the intercept $b(a)=\max_v(f(v)-av)$.

For a label interval $I=(a,b']$ of length $h_I>0$ set
$$
 M_i^I=J_i^{b'}-J_i^a,\quad
 U_i^I=S_i^{b'}-S_i^a,\quad V_i^I=R_i^a-R_i^{b'},\quad
               c_I=\frac{b(a)-b(b')}{h_I}.
$$
Thus $M^I=U^I+V^I$ with both parts nonnegative. For two intervals $I,J$ with the upper endpoint of $I$ at most the lower endpoint of $J$, we write $I<J$.

**Theorem 1.** For $I<J$,
$$
                  \mathbb E[V_0^I U_1^J]
                         =h_I h_J(c_I-c_J).              \tag{LC1}
$$
In particular for $I=(d-h,d]$ and $J=(d,d+h]$ this expectation is exactly
$$
               h\big(b(d-h)+b(d+h)-2b(d)\big).
$$
The identity holds at any fixed deterministic site and layer. The corresponding formula for the unperturbed slopes $a\le e$ is
$$
 \mathbb E[R_0^a S_1^e]=\sigma^2+
             \mathbb E R_0^a\,\mathbb E S_0^e
                    -\mathbb E S_0^a\,\mathbb E R_0^e.     \tag{LC2}
$$
At $a=e$ the product expectation is $\sigma^2$.

There is a path interpretation over any integer duration $T\ge1$. For either interval move the mass $M_i^I(t)$ at site $i$ by retaining $U_i^I(t)$ there and sending $V_i^I(t)$ one place to the right. At a site with several origins one may use any measurable splitting with the prescribed totals, equivariant under translation, for example proportional splitting. Use the resulting product measure on pairs of trajectories from given sites. For $i<j$ let $C_T(i,j)$ be the mass of pairs starting at $i$ in $I$ and $j$ in $J$ at time zero for which the first trajectory is at or to the right of the second at time $T$. Then
$$
            \sum_{j=1}^T \mathbb E C_T(0,j)
                                 =T h_Ih_J(c_I-c_J).       \tag{LC3}
$$

Take any deterministic label $d$ between the two intervals, including a common endpoint. Let $\mathcal A_T(d)$ be the set of input sites at time zero used by the stationary paths from all outputs at time $T$ at that label, using the lower parent at each tie. For any $i<j$, on the event
$$
                         \mathcal A_T(d)\cap(i,j]=\varnothing ,
$$
all pairs counted from $i,j$ have met, that is,
$$
                       C_T(i,j)=M_i^I M_j^J.               \tag{LC4}
$$
In this display and below products without time arguments on the input are at time zero. In particular, for consecutive intervals $I=(d-h,d]$, $J=(d,d+h]$, any integer $u\ge1$, and $M^A(D)=\sum_{i\in D}M_i^A$,
$$
 \mathbb E\left[M^I([0,u)) M^J([u,2u))\,
          \mathbf1_{\{\mathcal A_T(d)\cap (0,2u)=\varnothing\}}\right]
             \le uT h\big(b(d-h)+b(d+h)-2b(d)\big).        \tag{LC5}
$$
This is a finite-time bound using only ordinary profiles.

## 1. The local identities

Writing $W$ for the next layer, recovery gives exactly
$$
       J_i^a(t+1)= S_i^a(t)-R_{i-1}^a(t)+ W_{i+1}-W_i .
                                                               \tag{LC6}
$$
Indeed the maximum at $i+1$ uses $H_i^a+S_i^a$ and that at $i$ uses $H_i^a+R_{i-1}^a$. Since the mean time increment at the same station is $b(a)$, the means of $R_i^a,S_i^a$ are $b(a)-\mathbb E\omega$ and $b(a)+a-\mathbb E\omega$. Subtract (LC6) at the endpoints of $I$ to get
$$
 M_i^I(t+1)=U_i^I(t)+V_{i-1}^I(t),
 \quad\mathbb E V_i^I=h_I c_I,\qquad
 \mathbb E U_i^I=h_I(1-c_I).
$$
In particular the prescribed mass transport has the correct totals at each step. For $I<J$,
$$
                            U_i^I V_i^J=0                  \tag{LC7}
$$
because positivity of the first factor forces the increment at the upper endpoint of $I$ to be strictly positive, while positivity of the second requires a strictly negative one at the lower endpoint of $J$.

Expand $\mathbb E[M_0^I M_l^J]$ on consecutive layers and use stationarity to cancel the same-component terms. This gives for each integer $l$
$$
  \mathbb E[V_0^I U_{l+1}^J-U_0^I V_l^J]
        =\mathbb E[V_0^I U_l^J-U_0^I V_{l-1}^J] .
$$
Take a spatial Cesàro average in $l$ and use ergodicity and square integrability. The common value is $h_Ih_J(c_I-c_J)$. At $l=0$ use (LC7) to obtain (LC1).

For (LC2), put $D_l=\mathbb E[R_0^a S_{l+1}^e-S_0^a R_l^e]$. Expanding $\mathbb E[J_0^a J_l^e]$ in (LC6) now gives
$$
       D_l-D_{l-1}=\sigma^2
               (2\mathbf1_{\{l=0\}}-\mathbf1_{\{|l|=1\}}).
$$
Here the weight difference is independent of the old gradients and centered. For $l\ge1$ the value is constant and equals the product-of-means difference by the same Cesàro argument. Thus $D_0=D_1+\sigma^2$, and $S_0^a R_0^e=0$ for $a\le e$, proving (LC2).

## 2. First meetings

For clarity, finite-duration trajectories can be generated by keeping, at each site, the masses of the finitely many histories there. Split each such mass into two parts with the required sum over histories that move and the complementary sum that stay. Discard zero parts. This gives the same total masses at each layer by (LC6). In taking products of two trajectory measures, each of the two splittings uses the corresponding single interval. The construction can be performed in the entire array since only finitely many histories are relevant at each site.

When a trajectory from $I$ and one from $J$ coincide, the trajectory from $I$ can no longer be strictly left of the one from $J$ at any later time. At equality of their positions, a stay for $I$ and a rightward step for $J$ are prohibited by (LC7). When $I$ is strictly right, the unit step bound prevents a strict reversal in one step. Thus a pair with first initial site strictly left of the second is counted by $C_T$ exactly when it makes a step from adjacent sites to one site during these $T$ steps. It does so in that order only once.

At a given time $0\le t<T$ and pair of adjacent sites $x,x+1$ the total arriving-together mass in that order is $V_x^I(t)U_{x+1}^J(t)$. This product counts all histories, since positions in this strict order at $t$ already imply the strict order from time zero to $t$. Summing expectations per unit spatial length gives (LC3). More explicitly, sum for first origin zero over second origins and over $x,t$ of the meeting. For each $x$ translate to meeting edge $0,1$. Summing over $x$ now ranges over all first origins, and the second-origin sum covers all possible origins strictly to their right. Only distances at most $T$ can contribute. This leaves exactly the expected product at edge $0,1$ at each time, giving (LC3) by stationarity and (LC1).

## 3. Skipped input intervals

Let $a_T(l)$ be the selected ancestor at time zero of output $l$. This map is nondecreasing, with $l-T\le a_T(l)\le l$. If it misses the interval $(i,j]$, there is $l$ with $a_T(l)\le i$ and $a_T(l+1)>j$. Trace those two stationary paths **forward** in the same array. The $I$ trajectory starting at $i$ stays at or to the right of the first path. Indeed it can first fall behind only at equality of positions, say $z$, when the path steps to $z+1$. Such a path step requires $J_z^d\le0$, so both increments in the $I$ comparison are nonpositive, $U_z^I=0$, and all its mass moves right.

The $J$ trajectory starting at $j$ remains strictly left of the second path. A first equality could occur only when it moves from $z$ into $z+1$ and the path stays at $z+1$. This path step requires $J_z^d\ge0$, implying $V_z^J=0$, again excluding the move. Both arguments include a tie at $d$. At the final time the $I$ trajectory is therefore at least at $l$ and the $J$ trajectory at most at $l$, proving (LC4).

For the indices in (LC5) every interval $(i,j]$ is contained in $(0,2u)$. The product on the indicated event is at most the sum of the $C_T(i,j)$ over those indices by (LC4) and nonnegativity. Sum (LC3) at each of the $u$ first origins to bound this last expectation. This proves (LC5). The formula also covers $j-i>T$ since a step past one another requires at least $j-i$ steps.

In particular, taking $T=1$ in (LC3), the meeting rate equals the product at **adjacent** input sites. It need not be computed from the product of the two crossing portions at a common site. To obtain a quantitative lower bound for the contact spread using (LC5) one still needs a lower bound on its left side. It is not justified to multiply the two means on the event that the interval is skipped.

## 4. Some single-label averages

As a further consequence, for $I=(a,b']$ and $e\ge b'$,
$$
 \frac{\mathbb E[V_0^I S_1^e]}{h_I}
           =c_I\,\mathbb E S_0^e+(1-c_I)\,\mathbb E R_0^e .
                                                               \tag{LC8}
$$
For $e\le a$ we likewise have
$$
 \frac{\mathbb E[R_0^e U_1^I]}{h_I}
           =c_I\,\mathbb E S_0^e+(1-c_I)\,\mathbb E R_0^e .
                                                               \tag{LC9}
$$
Subtract (LC2) first at the two lower labels and then, for (LC9), at the two upper labels. The variance terms cancel. This gives a bounded mean for the opposite neighboring part under weighting by the moving or staying mass, on any compact of labels, since the contacts are uniformly separated from both axes. In (LC8) divide by $c_I$ to normalize to a probability, and in (LC9) divide by $1-c_I$.
