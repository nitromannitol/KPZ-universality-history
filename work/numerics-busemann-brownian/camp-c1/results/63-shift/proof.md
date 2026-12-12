# Spatial translation of one layer and an identity for the variance

In this note the vertex weights are independent and uniform on $[0,1]$. Use the shape, point-to-point limits and uniform estimates of [01](../01-moments/proof.md), [19](../19-tilts/STATUS.md) and [20](../20-profile/STATUS.md). In particular the use of differentiability here has the same dependency as [20, Theorem 1](../20-profile/proof.md). The only assertion about shape regularity beyond differentiability needed for the identity is the Hölder bound there.

## 1. Coordinates and result

Use $x(j,t)=(j,t-j)$ and
$$
 H_j(t)=B(-x(j,t),0),\qquad W_j(t)=\omega_{-x(j,t)},\qquad
 (\Phi_W h)_j=W_j+\max(h_{j-1},h_j).
$$
Then $H(t)=\Phi_{W(t)} H(t-1)$. Heights are considered up to translation except when taking a difference. Modulo translation, $H(t)$ depends only on layers through $t$ by quadrant measurability. All subsequent layers are independent of it. Its law modulo translation is stationary in space and time. These facts follow by taking point-to-point limits and using stationarity, additivity and recovery. Write $a,b$ for the means of the two axis increments and set
$$
 d=a-b,\qquad J_j=H_{j+1}(0)-H_j(0),\qquad
 V(k)=\operatorname{Var}(H_k(0)-H_0(0)).
$$
Thus $\mathbb E J_j=d$. The direction is any deterministic interior direction. Equivalently one can prescribe $a>1/2$, use $b=\mathfrak b(a)$ and any contact as in 20. In particular $V$ refers to the antidiagonal.

Here is the experiment for a source at $(x,-s)$, $s\ge0$, with $x$ an integer site index. Take $h=H(-s-1)$ and $A_i=\max(h_{i-1},h_i)$. At time $-s$ use
$$
 L_i=\begin{cases}
 A_{i+1}+W_i(-s), &i<x,\\
 A_{x+1}+u,&i=x,\\
 A_{x+1}+v,&i=x+1,\\
 A_i+W_i(-s),&i>x+1 ,
 \end{cases}
 \qquad 0<u,v<1 .
 \tag{S1}
$$
Apply the $s$ subsequent layers to $L$, giving $Q$. Write $P(j)$ for the index attaining the maximum for $Q_j$ on the input layer $L$. With the integration below all relevant paths and maximizing indices are unique almost surely. For $i<j$ define the positive measure on output profiles modulo translation by
$$
 \begin{split}
 \mathcal D_{ij}(g)
 &=\sum_{s\ge0}\sum_{x\in\mathbb Z}\int_0^1\int_0^1
    K(u,v)\,
    \mathbb E\,[ g(Q)\mathbf1_{\{P(i)=x,\ P(j)=x+1\}}]\,du\,dv,\\
 K(u,v)&=\min(u,v)-uv .
 \end{split}\tag{S2}
$$
Use $g\ge0$ initially. In a fixed layer only finitely many terms are possible.

For a continuously differentiable function $f$ of finitely many coordinates, invariant under adding a constant and with bounded partial derivatives, define
$$
 M_j(f)=\mathbb E\int_{H_j}^{H_{j+1}} f(\ldots,H_j,z,H_{j+1},\ldots)\,dz,\qquad H=H(0).
 \tag{S3}
$$
More precisely the argument has index $j$ equal to $z$, every $r<j$ equal to $H_{r+1}$ and every $r>j$ equal to $H_r$. Integrals with reversed endpoints are signed.

**Theorem 1.** For every $k\ge1$,
$$
 V(k)-V(k-1)=d^2+2\mathcal D_{0k}(1).
 \tag{S4}
$$
In particular $V(k)\ge k d^2$ at every length and every $\mathcal D_{ij}$ is finite. More generally,
$$
 M_j(f)-d\,\mathbb E f(H)
  =\sum_{l>j}\mathcal D_{jl}(\partial_l f)
   -\sum_{l<j}\mathcal D_{lj}(\partial_l f).
 \tag{S5}
$$
The law in (S1) duplicates a maximum on one layer. We use this law explicitly on the event in (S2). No independence of increments is assumed.

**Corollary 2.** For the scales of [20, (PF1)](../20-profile/proof.md) one has
$$
 \Lambda_a(k)\ge c |d|\sqrt k,\qquad A_T(a)\ge c |d|\sqrt{w_T(a)} ,
 \tag{S6}
$$
uniformly on compact intervals of horizontal means. This bound loses its content at $d=0$.

## 2. The finite layer calculation

Given a profile $h$, let $S h$ be its spatial translate, $(S h)_r=h_{r+1}$. Join $h$ to $S h$ by the path changing each coordinate in turn, in increasing order of its index, by linear interpolation. Denote this path by $m(h)$. For a function of finitely many output coordinates we need use only the coordinate changes in the finite input dependence set, with all earlier changes already made. This convention is consistent under enlarging the set. Integrating $f\,dh_j$ on $m(H)$ gives the random integral of (S3).

Under a layer $\Phi_W$, the image of the change of site $j$ involves sites $j,j+1$ only. At the moment of this change the two neighboring input values are $h_j,h_{j+1}$. As $z$ goes from $h_j$ to $h_{j+1}$, the two maxima are $\max(h_j,z)$ and $\max(z,h_{j+1})$. When $h_{j+1}\ge h_j$ only the first can change. In the opposite case only the second can change. Consequently the output path changes the sites in increasing order, site $i$ going from $W_i+A_i$ through $W_i+h_i$ to $W_i+A_{i+1}$. Any retracing cancels, also after applying further continuous piecewise linear maps. Thus in a line integral we may replace this by a single segment between its endpoints.

Write $X_i=W_i+A_i$. In comparing $m(X)$ to this image path there is just one change of law at each site. On $m(X)$ the already changed coordinates use the weights $W_{i+1}$, and the unchanged ones the weights $W_i$. For the edge at $j$, the initial weight $W_j$ is repeated at $j-1$ and the final weight $W_{j+1}$ is already present at $j+1$. In the image path the neighboring weights are independent of the weight on the edge. To treat both endpoints separately, integrate first from the initial value to $A_j$, then to $A_{j+1}$, then to the final value. The middle integral is the same in expectation in both calculations. Each end integral uses just one of the two endpoint weights. Thus we compare a repeated uniform to independent uniforms at one neighboring pair at a time.

Here are the signs and the two-dimensional calculation. Condition on $h$, the other layer weights and all later layers through the output. For the pair $x,x+1$ write $P\,du+R\,dv$ for the pullback of the output form to (S1), where $u$ is the weight on the left. This notation for $P$ is local to the calculation. The final piece of the edge at $x$ and the initial piece at $x+1$ give the following difference, in order $m(X)$ minus image:
$$
 \int_{(0,1)^2}
 \Big[(\mathbf1_{v\ge u}-(1-u))P
   -(\mathbf1_{u\ge v}-(1-v))R\Big]\,du\,dv
 =\int_{(0,1)^2}[-K_v P+K_u R]\,du\,dv .
 \tag{S7}
$$
For example the first coefficient uses $\int_0^{v}P(u,v)\,du$ at fixed $v$ in the repeated case. The second has a negative sign because its edge runs back to zero in the weight coordinate. In the two terms the other coordinates have exactly the same law, as in (S1).

For the form $f(Q)\,dQ_j$, the last integral equals
$$
 -\int_{(0,1)^2} K(u,v)\sum_l \partial_l f(Q)
  \big(\partial_u Q_l\,\partial_v Q_j-\partial_v Q_l\,\partial_u Q_j\big)\,du\,dv .
 \tag{S8}
$$
Indeed integrate by parts on the finite polygonal pieces of the maximum maps, also cutting on $u=v$. The terms across an internal side cancel because the common tangential derivative of $Q_j$ times the continuous $f(Q)$ is the same on the two pieces. The outer terms vanish by the boundary values of $K$. Ties among different paths from a fixed input to the same output have probability zero by an independent weight at a differing subsequent vertex. Ties between distinct inputs have probability zero upon integrating their independent continuous weights, including $u,v$. Thus $\partial_u Q_l=\mathbf1_{\{P(l)=x\}}$ a.e. and $\partial_v Q_l=\mathbf1_{\{P(l)=x+1\}}$, using the ancestor notation again. Ancestor indices are nondecreasing by planar crossing and uniqueness. This gives exactly the signs of (S5) in (S8) for each source. All finite calculations are integrable by the finite input cones, unit moments and the derivative bound.

Let $M_{j,T}(f)$ be the expected integral of $f(Q)\,dQ_j$ on the image of $m(H(-T))$ by the following $T$ layers. In particular $M_{j,0}=M_j$. The differences $M_{j,s}-M_{j,s+1}$ are the sums just computed by stationarity and independence of the layers. Summing to $T-1$ gives (S5) with $M_{j,T}(f)$ in place of $d\,\mathbb E f(H)$ and the measures cut off at $s<T$.


## 3. Forgetting the initial profile

We prove
$$
 \lim_{T\to\infty} M_{j,T}(f)=d\,\mathbb E f(H).
 \tag{S9}
$$
All tests and indices here are fixed. The convergence of the integrals requires control of the whole image path, including its possible changes of direction.

### Envelopes

For a real label $e$ near $d$ put
$$
 b(e)=\max_{0\le r\le1}\{g(r,1-r)-e r\},\qquad a(e)=e+b(e).
$$
Thus $b(d)=b$. Each $e$ has contacts bounded uniformly away from the endpoints by the axis estimates in 19, and $a(e),b(e)$ range in compact subintervals of $(1/2,\infty)$. At each contact $r$ the derivative of $r\mapsto g(r,1-r)$ is $e$ by differentiability. That derivative is Hölder on this compact interval by [20, Theorem 1](../20-profile/proof.md) and $g(r,1-r)=(1-r)G(r/(1-r))$. Hence contacts at labels $e<e'$ are ordered, those at $e$ larger by at least $c(e'-e)^p$ for some fixed $p\ge1$. This also follows at the endpoints of any intervals of contacts. In particular, at $e,e+h,e+2h$ with $h>0$ small,
$$
 \frac{b(e+2h)-b(e+h)}h-\frac{b(e+h)-b(e)}h\ge c h^p .
 \tag{S10}
$$
To see the strict margin, use the two half-intervals making up each secant. The middle two half-intervals give ordered secants by convexity. For the outer ones use the lower supporting slope at $e+3h/2$ and the upper endpoint supporting slope at $e+h/2$ respectively. A supporting slope of $b$ at any label is the negative of a contact. This proves (S10).

Couple the five fields at $e=d,d\pm h,d\pm2h$ with the same weights. Pin each at station zero at time $-T$. For any such $e$ the means at $-T,0$ are $e l,\,e l+T b(e)$ at station $l$. By (PF3) of 20 and reflection, centered differences over distance at most $5T$ have every fixed $q$-norm bounded by $C_q T^\beta$ for a common $\beta<1$. Indeed decompose into two axis differences and use the compact interval bounds on both means. All choices of contacts agree in increments at a fixed label by the comparison quoted at the beginning of 20. The reflection may equivalently be performed on the selected contact. Fix $\beta<\beta'<1$. With failure probability $O_D(T^{-D})$ for every $D$, all heights at both times in $|l|\le 2T$ differ from their respective means by at most $T^{\beta'}$. Use large fixed moments and a union bound. Take $h=T^{-\delta}$ with $\delta>0$ small enough that $\beta'+\delta(p+1)<1$.

Compare all intermediate profiles of $m(H(-T))$ to these fields. Include also the deterministic profile $l\mapsto d l$ at the initial time. Their input differences from $d l$ are at most $C T^{\beta'}$ on the indicated event and within the needed cones. Their outputs at $|i|\le T/2$ therefore differ from $d i+T b(d)$ by at most $C' T^{\beta'}$, by nonexpansion of the maximum formula in supremum norm on the input cone. This property holds for the two outer stationary fields at their own means as well.

Let $l$ be any maximizing input index at output $i$ in a profile with this approximation at label $e$. Comparing the same path in the stationary field at $e'$ gives
$$
 (e'-e)(l-i)\le T(b(e')-b(e))+C T^{\beta'}.
 \tag{S11}
$$
For a profile at $d$ take $e'=d+h$, and for the outer field at $d+2h$ take $e'=d+h$. By (S10), the outer field's index exceeds every such index for the perturbed profiles by at least $c T h^p-C T^{\beta'}/h$ at the same output. The field at $d-2h$ gives the reverse separation. These inequalities also hold for neighboring output indices with a loss of one. Thus for all large $T$, the output increment from $i$ to $i+1$ of every intermediate profile and the deterministic profile is between the increments in the outer fields. Indeed the path to $i+1$ in the middle and the path to $i$ in the upper field have to intersect, by the strict reverse order of the two starting indices. Exchange tails to get the upper bound. Exchange between the path to $i+1$ in the lower field and that to $i$ in the middle for the lower bound. This argument applies to any choice of optimizing paths. In particular it is uniform along the entire interpolation.

Write $Q(\tau)$ for the image profile at a point of the path, $Q(0)$ for its initial profile, and $Q^{\rm flat}$ for the deterministic-input output in the same weights. With $D_i q=q_{i+1}-q_i$ the sandwich gives
$$
 \mathbb E\Big[\sup_\tau |D_i Q(\tau)-D_i Q(0)|
              +|D_i Q^{\rm flat}-D_i Q(0)|\Big]\le C T^{-\delta}
 \quad(|i|\le T/2-1).
 \tag{S12}
$$
Indeed the difference of the outer increments has expectation $4h$, and the omitted exceptional event costs less than every inverse power by the unit moments. The exceptional bound for the intermediate gradients uses the maximum over the input cone of absolute one-step differences at $-T$, together with the ordinary output increment. This maximum, denoted by $U_T$ with the interval enlarged to $[-2T,2T]$, has $q$-norm $O_{q,\epsilon}(T^\epsilon)$ for every $q,\epsilon>0$, by a larger moment and a union bound. The deterministic profile also has a polynomial bound in every fixed norm by the height moments and the bounded layer weights. In (S12), the supremum can be taken on a finite path of segments for any finite set of indices. Interpolating with fourth moments gives the same estimate in second norm with some exponent $\delta_1>0$ in place of $\delta$.

### Integrating the path

At any fixed output $j$ the total variation along the image path is bounded by $4 U_T$ for large $T$. To prove this write the output as $\max_l(c_l+h_l)$ over the input cone, with $c_l$ fixed by subsequent weights. At a completed step, the contribution of the already changed sites is a partial maximum of $c_l+h_{l+1}$ nondecreasing in the step index. The contribution of the remaining sites is a nonincreasing partial maximum of $c_l+h_l$. The maximum of the two first decreases and then increases, with a possible change at the crossing step. During each individual step the output is monotone. Every value differs from the initial one by at most $U_T$, proving the bound. Write
$$
 D_{j,T}=Q_j(1)-Q_j(0)
$$
for the end-to-start difference where 1 denotes the completed path. It is stationary in $j$ and $\mathbb E D_{j,T}=d$. Indeed $S H(-T)$ recentered at its station zero has the law of $H(-T)$ recentered there, independently of the subsequent layers, and the change of input pin has expectation $d$.

The second norm version of (S12), the derivative bound for $f$ and translation invariance give
$$
 M_{j,T}(f)=\mathbb E[f(Q(0))D_{j,T}]+o(1).
 \tag{S13}
$$
Use Cauchy–Schwarz with the total variation bound and take $\epsilon<\delta_1$. Also $\|D_{j+r,T}-D_{j,T}\|_2\le C r T^{-\delta_1}$ for $0\le r\le T/4$, by summing the gradient differences.

For clarity, the average of $f$ on $L$ successive spatial translates of the ordinary output has second norm distance $O_f(L^{-\gamma})$ from $\mathbb E f(H)$ for some $\gamma>0$. Indeed use (S12) at depth $m=\lfloor\sqrt L\rfloor$, translating the estimate separately at each site by stationarity. The resulting flat-input tests have uniformly bounded second norms by approximation and the ordinary unit moments. They are independent at distances exceeding $m$ plus the test diameter, since the weights in their cones are then disjoint. The second norm error is at most $C_f(m^{-\delta_1}+\sqrt{(1+m)/L})$. The law of the ordinary output modulo translation is the same at every depth.

In (S13) translate both factors by $r$ and average over $0\le r<L$ with $L=\lfloor T^{\delta_2}\rfloor$, $0<\delta_2<\min(1,\delta_1)/2$. Replacing the second factors by $D_{j,T}$ costs $O(L T^{-\delta_1})$. Replace the first-factor average by its mean at cost $O(L^{-\gamma}\|U_T\|_2)=o(1)$. This proves (S9).

## 4. First differences and the scale bound

For $i<j$ take $f(h)=h_i-h_j-d(i-j)$. At the $j$ segment of (S3) the left coordinate is already $H_{i+1}$. With $k=j-i$ the expectation of the integral is
$$
 \mathbb E\left[\left(d-\sum_{r=i+1}^{j-1}(J_r-d)\right)J_j-\frac12 J_j^2\right]
  =\frac12\{d^2-V(k)+V(k-1)\}.
$$
The equality follows by expanding the variance of the sum of $k$ increments ending with $J_j$. The limiting term (S9) vanishes. The only off-$j$ derivative is $+1$ at $i$, hence the finite telescoping formula gives a nonpositive sum. Monotone convergence proves (S4), including finiteness. This justifies absolute convergence for every bounded derivative in (S5). The finite telescoping formula and (S9) now prove (S5).

For (S6) one has $\sqrt{V(k)}\le C\Lambda_a(k)$. To verify this directly, by stationarity take the antidiagonal difference from $(0,k)$ to $(k,0)$. Insert the point $(k+\lfloor\rho k\rfloor,k)$. One leg is a horizontal difference of length at most $C k$ and the other a characteristic difference. After centering, (PF2) and (PF16) bound their second norms by $C\Lambda_a(k)$ and $C A_k(a)$, respectively. Since $w_k(a)\le C k$ and $A_k(a)\asymp\Lambda_a(w_k(a))$, the first line of (PF2) gives the stated bound. Use (S4), then set $k=w_T(a)$ and apply (PF4). This proves Corollary 2.

