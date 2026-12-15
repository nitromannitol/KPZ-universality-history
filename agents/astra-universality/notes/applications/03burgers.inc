
\section{The Burgers equation with Poisson forcing}\label{sec:burgers}
Use time first in a space-time point in this section. Let $\Pi$ be a Poisson process of intensity $\rho>0$ on $\R^2$. For $s<t$, let $F_{s,t}(x,y)$ be the supremum over absolutely continuous paths $\pi$ from $(s,x)$ to $(t,y)$ of
\begin{equation*}
 q\,\#\{(r,z)\in\Pi:s\leq r<t,\ \pi(r)=z\}
 -\frac{m}{2}\int_s^t|\dot\pi(r)|^2\dd r\,,\qquad q,m>0\,.
\end{equation*}
At $\rho=q=m=1$ this is the negative of the path action of \citet[(2.1)]{BCK} with zero starting price. For a fixed velocity $v\in\R$ let $H(t,y)$ be the difference of scores along backward maximizing paths of asymptotic velocity $v$ to $(t,y)$ and to $(0,0)$, measured from a common point before their separation. These are paths maximizing on every finite subinterval and satisfying $\pi(r)/r\to v$ as $r\to-\infty$. The definition is independent of the choices almost surely by \citet[Proposition 3.4]{Bu} and the change of variables below. In the unit model $-H$ is the potential of the global solution.

Use the following constants of the unit model at velocity zero. Let $g=\lim_{T\to\infty}\E F_{0,T}(0,0)/T$, positive and finite by \citet[Lemma 4.5(iii)]{Bu}, and $c_*$ the nonnegative finite constant of \citet[Theorem 16.1 and Definition 16.17]{Bu}. It is the constant in the comparison of local changes at the last Poisson point common to two geodesics. Set
\begin{align*}
 l&=\left(\frac{q}{m\rho}\right)^{1/3},&
 T&=\frac{1}{\rho l},&
 f(v)&=\frac{qg}{T}-\frac{m v^2}{2}\,,\\
 D&=\frac{2q^2 c_*}{l},&
 \lambda&=\frac{m}{2}\,.
\end{align*}
For real $n\geq2$ put $p_n(t,y)=vnt+n^{2/3}y$ and
\begin{align*}
 K^n_{s,t}(x,y)
 &=\frac{F_{ns,nt}(p_n(s,x),p_n(t,y))-n(t-s)f(v)+m v n^{2/3}(y-x)}{n^{1/3}}\,,\\
 H^n(t,y)&=\frac{H(nt,p_n(t,y))-nt f(v)+m v n^{2/3}y}{n^{1/3}}\,.
\end{align*}
Use continuous multilinear interpolation on the coordinate mesh $1/n$, evaluating the four-variable interpolation with $t$ replaced by $\max(t,s+4/n)$.

\begin{theorem}\label{poisson}
For each fixed $\rho,q,m>0$ and $v\in\R$, the constant $D$ is positive. With $A,B$ as in \eqref{AB}, jointly in $C(\D)\times C(\R^2)$,
\begin{equation*}
 \left(\frac{K^n_{s,t}(Ax,Ay)}{B},\frac{H^n(t,Ay)}{B}\right)
 \tod\big(\DL(x,s;y,t),\mathcal H(t,y)\big)\,.
\end{equation*}
The interpolation errors vanish locally uniformly in probability. The joint law is specified by $\mathcal H(0,0)=0$, the evolution
\begin{equation*}
 \mathcal H(t,y)=\max_x\{\mathcal H(s,x)+\DL(x,s;y,t)\}
 \qquad(s<t,\ y\in\R)\,,
\end{equation*}
almost surely simultaneously, and the following property at each fixed $s$. The pinned profile $\pin\mathcal H(s,\cdot)$ is two-sided Brownian motion of variance rate two, independent of the landscape on intervals starting at or after $s$.
\end{theorem}

The unit case is the conclusion of \citet[Theorem 1.5]{Bu}. We derive it from the compactness estimates and a single derivative of the characteristic functions in that paper. The latter is used only at zero frequency in the last increment and for one scalar normalization. Theorem~\ref{ct} supplies the limiting laws.

\begin{proof}
\step{The scores}
Start in the unit case with $v=0$. By \citet[Definition 13.2, Lemma 13.3 and Theorem 13.5(a)]{Bu}, the two interpolated fields are jointly tight and the interpolation errors vanish as asserted, in the sense of bounds on measurable events of probability tending to one. Let $(K,H^*)$ have a subsequential law. Parts (b) to (d) of that theorem give condition 1 with $\lambda=1/2$. In particular the corrected single score has exponential tails in units $(t-s)^{1/3}$, with absolute constants. The paths concatenate by the half-open convention. For Proposition~\ref{escape}, use the raw scores for $P^n,S^n$ after the further rescaling at $h$. Restrict paths to the strip in normalized coordinates $[y-r,y+r]$. This uses only the Poisson points there and gives measurable scores, since on a bounded time interval in the strip it suffices to take polygons through subsets of the finitely many points in increasing time order. Straightening between visits stays in the strip and can only improve the score. Every exiting path hits a side by continuity. The two concatenations and the cut of Section~\ref{sec:escape} are exact. This proves condition 2.

\step{An invariant profile}
Let $X=H^*(0,\cdot)$. By \citet[Theorem 13.5(b),(e)]{Bu} the maximum evolution with $K$ holds simultaneously with attainment, $H^*(0,0)=0$, and the pinned profile at each fixed time has the law of $X$ and is independent of the future score field. The increments of $X$ are stationary, with $\Var X(1)\geq c>0$ and $\|X(z)-X(y)\|_4\leq C\sqrt{|z-y|}$. On dyadic mesh $2^{-i}$ in $[0,1]$ the largest adjacent increment in absolute value has fourth norm at most $C2^{-i/4}$ by summing fourth powers. Summing these bounds over $i\geq0$ controls $\sup_{[0,1]}|X|$ by continuity. This proves condition 3.

\step{Prediction}
Fix $k\geq2$ and real $\xi_1,\ldots,\xi_k$ of sum zero. On $x_1<\cdots<x_k$ let
\begin{equation*}
 \Phi(x)=\E\exp\left(\mathrm i\sum_{j=1}^k\xi_j X(x_j)\right)\,.
\end{equation*}
Use \citet[Lemma 17.5, equation (17.13)]{Bu} with $i=k$. Since $\sum_{j<k}\xi_j=-\xi_k$, it gives the weak derivative
\begin{equation}\label{last}
 \partial_{x_k}\Phi=-c_*\xi_k^2\Phi\,.
\end{equation}
Let $y=x_{k-1}$, $z=x_k$ and $V=\sum_{j<k-1}\xi_j(X(x_j)-X(y))$. Keep the earlier coefficients through $k-2$ fixed, put $\xi_k=b$ and choose $\xi_{k-1}$ for sum zero. Differentiate \eqref{last} at $b=0$ by testing against smooth compactly supported functions. This is permitted by the increment bound from the previous step. It gives
\begin{equation*}
 \partial_z\E[(X(z)-X(y))e^{\mathrm i V}]=0\,.
\end{equation*}
The continuous function inside the derivative is constant on each interval $z>y$ with all the earlier coordinates fixed. Indeed, convolution inside each open rectangle has zero derivative and converges locally uniformly to that function. Its boundary value as $z\downarrow y$ is zero. By uniqueness of Fourier transforms of finite measures, the signed law of the earlier differences weighted by $X(z)-X(y)$ vanishes. Here one can apply \citet[Theorem 3.10.5]{Dur} to the normalized positive and negative parts, whose masses agree by the zero frequency. The empty list just gives mean zero. This proves condition 4, since repeated earlier points and terms at $y$ use the same vector of distinct earlier differences.

\step{The constants and the joint law}
Theorem~\ref{ct} now gives a Brownian profile and the field on each subsequence. For $k=2$ and $\xi_2=1$, the Brownian characteristic function is $\exp(-D(x_2-x_1)/2)$ for the rate of this subsequence. Substituting in \eqref{last} gives $D=2c_*>0$. Thus both constants in \eqref{AB} are fixed. Rescaling the maximum evolution by $A,B$ gives the asserted profile properties, since $DA/B^2=2$. These properties determine the joint law. For a finite list of evaluations choose a deterministic time earlier than every time on the list and earlier than zero. The pinned profile at this time and the entire later landscape have a specified product law. Evolve by the displayed maximum and subtract the value obtained at $(0,0)$. These maxima are measurable by continuity and rational approximation. This determines the list, and continuity determines the joint law.

\step{Changing the units}
Map a unit point $(s,x)$ to $(Ts,vTs+lx)$. The image Poisson process has intensity $\rho$, and $m l^2/T=q$. The image path score is $q$ times its original score minus
\begin{equation*}
 m v l(y-x)+\frac{m v^2}{2}T(t-s)\,.
\end{equation*}
This holds for every path by expansion of the energy. It also transports the defining past paths and the corresponding difference for $H$ with the affine change between the two endpoints. Hence the raw fields are those of the unit model at index $n/T$, with transverse unit multiplied by $l/T^{2/3}$ and score unit by $q/T^{1/3}$. These are exactly the changes of $A,B$ in \eqref{AB} since $D=2q^2c_*/l$ and $\lambda=m/2$. After this fixed linear change, interpolation on the stated mesh still has vanishing error. Indeed on each compact set the original raw fields differ uniformly in probability from tight continuous functions, whose oscillation at the new mesh tends to zero in probability on a slightly larger compact set.
\end{proof}

