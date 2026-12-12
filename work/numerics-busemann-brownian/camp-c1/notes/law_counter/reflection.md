# Reflection at a down-right corner determines the service law

Take the usual real vertex last-passage model with a stationary recovering cocycle measurable from the northeast. Use increments
$$
 I_x=B(x,x+e_1),\qquad J_x=B(x,x+e_2).
$$
The service $W_x=\min(I_x,J_x)$ is i.i.d. over $x\in\mathbb Z^2$. Each increment based at $x$ depends only on the weights on $x+\mathbb Z_+^2$. These are the only model assumptions used below.

On a finite down-right path, a letter $X_E$ says that a right step from $x$ to $x+e_1$ has $I_x\in E$. A letter $Y_E$ says that a down step from $x+e_2$ to $x$ has $J_x\in E$. Here $E$ is any Borel set of real numbers. Extend the word probability $F$ complex linearly to formal polynomials in the letters. The empty word has probability one. By stationarity the placement of the path does not matter. For a polynomial $P$, define $P^*$ by conjugating coefficients, reversing the letters and interchanging $X$ with $Y$. Consider the positivity requirement
$$
 F(P^*P)\ge0\qquad\text{for every finite polynomial }P.\tag{LC124}
$$
This tests joint observations on two reflected paths. At a symmetric direction invariance under reflection alone does not imply (LC124).

**Theorem 22. Author proof, pending review.** Suppose the service is nonconstant. Under (LC124) each of the following conclusions holds in the indicated case.

1. If the service law is purely atomic, it is a translated and positively scaled geometric law.
2. If the service law has a bounded Lebesgue density, it is a translated and positively scaled exponential law.

There is no finite rank assumption. In particular a reflected positive kernel for every down-right observation cannot be used to obtain the full theorem at the uniform law. This condition is much stronger than a sign for centered linear observations alone.

## 1. Operators associated with the paths

The positive semidefinite form $\langle P,Q\rangle=F(P^*Q)$ follows by polarization of (LC124). Divide by its null space and complete. Each left multiplication $Z$ by a letter induces a contraction. Indeed with $D=Z^* Z$ we have
$$
 |F(P^* D^m P)|\le \|P\|_1^2 F(D^m)
$$
where $\|P\|_1$ is the sum of the absolute values of the coefficients of any fixed expression for $P$. This is just discarding the two outer events in each probability. Iterating Cauchy-Schwarz gives
$$
 \|ZP\|^2=F(P^*D P)\le
 \|P\|^{2(1-2^{-r})} F(P^* D^{2^r} P)^{2^{-r}}.
$$
The bound proves the null-space assertion and, on taking $r\to\infty$, the contraction property. We have the stronger bound
$$
 \|Z\|^2\le \liminf_{r\to\infty} F\big((Z^* Z)^{2^r}\big)^{2^{-r}}.\tag{LC125}
$$
We retain the letters for the resulting operators. In particular $Y_E=X_E^*$.

Additivity over disjoint sets holds in matrix entries between words by definition. Increasing unions converge strongly because the squared norm of a difference applied to a polynomial tends to zero by continuity of the corresponding probabilities. The space is separable. In detail, the events on each edge can be approximated in marginal probability by finite unions of intervals with rational endpoints, and the resulting words converge in Hilbert norm by discarding all but one differing event. Finite rational linear combinations, using rational real and imaginary parts, therefore suffice.

Two consecutive letters $Y_E X_G$ meet at a vertex $x$. The opposite corner of the same square has letters $X$ then $Y$ with values $u=I_{x+e_2}$ and $v=J_{x+e_1}$. Writing $d=u-v$ gives
$$
 I_x=W_x+d^+,\qquad J_x=W_x+d^-,\qquad d^+=\max(d,0),\quad d^-=\max(-d,0).
$$
The opposite corner, prefix and suffix of the path are all independent of $W_x$ jointly. The prefix stays at height at least $x_2+1$, and the suffix stays at horizontal coordinate at least $x_1+1$. Thus every matrix entry of $Y_E X_G$ is obtained from the law of the opposite corner with the same two exterior events, followed by this independent update. This is the same corner relation as in [(QL1)](../queue_law/REPORT.md) for integer services.

## 2. Atomic service

Here and below a subscript consisting of one real number denotes a singleton set. Write $p_s=\mathbb P(W_0=s)$ and $S=\{s:p_s>0\}$. The corner relation on singleton events gives
$$
 X_s^* X_t=p_{\min(s,t)} A_{t-s},\qquad
 A_d=\sum_{z\in\mathbb R} X_{z+d^+}X_{z+d^-}^*
 \quad\text{if the opposite increments are purely atomic}.\tag{LC126}
$$
We first justify the last hypothesis when using this formula. For a purely atomic service, take intervals or Borel sets $E$. Applying (LC125) to $Z=X_E$, the event $(Y_E X_E)^m$ requires the $m$ distinct corner services to belong to $E$. Thus $\|X_E\|^2\le \mathbb P(W_0\in E)$. In particular $X_{\mathbb R\setminus S}=0$, and also $Y_{\mathbb R\setminus S}=0$. Consequently both opposite increments are supported on $S$ almost surely. The series in (LC126) reduces to countably many terms and holds entrywise on words by the corner relation. At $d=0$ the series is positive, and converges to a bounded operator since $X_s^*X_s=p_s A_0$ for any $s\in S$. At other $d$ convergence in matrix entries on the whole space follows by Cauchy-Schwarz using the diagonal series. In particular the formula holds even for $s$ or $t$ outside $S$.

Let $N=\|A_0\|$. It is strictly positive since both increments are supported on a countable set and not all the $X_s$ vanish. We have $\|X_s\|^2=p_s N$. For unit vectors $v_n$ with $\langle v_n,A_0 v_n\rangle\to N$,
$$
 \sum_s \big(p_s N-\|X_s^*v_n\|^2\big)\to0.
$$
Each summand is nonnegative by the norm bound. For every $s$ the norm $\|X_s^*v_n\|$ tends to $\sqrt{p_s N}$ and $X_s X_s^*v_n-p_s Nv_n\to0$ in norm. The second fact follows by applying $0\le D^2\le p_s N D$ to $D=p_s N\,\mathrm{Id}-X_s X_s^*$. Testing $X_s^* X_t$ on $X_t^*v_n$ now gives
$$
 \|X_s^* X_t\|=N\sqrt{p_s p_t}.\tag{LC127}
$$
When $p_t=0$ the formula is immediate, and in all other cases the test attains the product of the two operator norms in the limit.

For $d\ge0$ set $h(d)=\|A_d\|^2/N^2$. Equations (LC126) and (LC127) show
$$
 p_{s+d}=p_s h(d)\qquad (s\in S,\ d\ge0).\tag{LC128}
$$
In particular a positive gap $d$ between any two support points has $h(d)>0$. The set of such gaps, together with zero, is closed under addition by (LC128), and under nonnegative differences by translating both gaps to a common support point. Also $h(d)<1$ at every positive gap by summability on $s+d\mathbb Z_+$.

This gap set has a least positive element. Otherwise take distinct gaps $d_j\downarrow0$ and one fixed gap $a>0$. For $m_j=\lfloor a/d_j\rfloor$ the gap $a-m_j d_j$ is nonnegative, and
$$
 0<h(a)=h(d_j)^{m_j} h(a-m_jd_j)\le h(d_j)^{m_j}.
$$
This forces $h(d_j)\to1$, contradicting summability of $p_{s+d_j}$. Write $c$ for the least gap. Every positive gap is a multiple of $c$ by subtraction. Since $h(c)<1$, the support is bounded below by (LC128), and from its smallest element it contains the entire arithmetic progression of step $c$. The masses have constant ratio $h(c)$ as required.

## 3. Service with bounded density

Write $w$ for the density and $M=\|w\|_\infty$. For a bounded interval $E$ of length $l$ the estimate from (LC125) improves to
$$
 \|X_E\|^2\le 2M l\,\mathbb P(W_0\in E).\tag{LC129}
$$
Indeed $(Y_E X_E)^m$ requires $m$ independent services in $E$ and all the corresponding incoming differences to have absolute value at most $l$. The latter differences are the successive differences of $m+1$ cocycle heights on the next antidiagonal. Conditional on all higher antidiagonals, the heights on that antidiagonal, relative to a fixed common reference farther northeast, equal deterministic offsets plus independent fresh weights there. This follows by the maximum recursion for the heights and northeast measurability of the two successor heights. Revealing these $m+1$ new weights in order costs at most $(2Ml)^m$ for the difference restrictions. These restrictions are independent of the first $m$ services. This proves (LC129).

In particular $\|X_E\|\le\sqrt2 M l$ for intervals. There is a weakly measurable operator density $X_s$ with $X_E=\int_E X_s\,ds$ in matrix entries for bounded intervals and
$$
 \|X_s\|^2\le 2M w(s)\quad\text{a.e.}\tag{LC130}
$$
In this section the notation $X_s$ is used only for the density. To see existence, differentiate the scalar interval measures between vectors in a countable dense rational linear space. They are Lipschitz in the interval endpoints. On a common full-measure set the derivatives are sesquilinear on that space, obey the bound (LC130) by (LC129) and differentiation of $w$, and extend by continuity to the stated operators. Integrating each matrix entry recovers the interval measures. For fixed vectors, $X_s$ and $X_s^*$ applied to the vectors are strongly measurable by separability and belong to $L^2(ds)$ by (LC130).

Define
$$
 A_d=\int_{\mathbb R} X_{z+d^+} X_{z+d^-}^*\,dz .\tag{LC131}
$$
The integrals converge in matrix entries and define bounded operators by (LC130). They are weakly continuous in $d$ by $L^2$ continuity under translations of the vector functions just described. The corner relation becomes
$$
 X_s^*X_t=w(\min(s,t)) A_{t-s}\quad\text{for a.e. }(s,t).\tag{LC132}
$$
Indeed for any two exterior words, the opposite-corner pair measure has density given by the corresponding matrix entry of $X_u X_v^*$ by integrating over bounded rectangles first. This density is nonnegative almost everywhere for these entries and has finite integral since the measure is a subprobability. Integrating along the lines $u-v=d$ gives (LC131) in those entries. The independent corner service and the unit Jacobian on the two order regions then give (LC132) by differentiation on bounded rectangles. One may take a common full-measure set for a countable dense family of exterior words.

For a.e. $s$ one also has
$$
 X_s^*X_s=w(s)A_0 .\tag{LC133}
$$
To avoid restricting an almost-everywhere identity to a null set, integrate (LC132) on a square $[s,s+\epsilon]^2$ and divide by $\epsilon^2$. On the left, averages of $X_t$ applied to each of a countable dense set of vectors converge in Hilbert norm to $X_s$ on that vector. This follows by scalar differentiation of the vector coordinates and of the squared norm, then Cauchy-Schwarz. On the right, weak continuity of $A_d$ at zero and differentiation of $w$ give (LC133). The averaged absolute difference between $w(\min(t,u))$ and $w(s)$ is at most $2\epsilon^{-1}\int_s^{s+\epsilon}|w(z)-w(s)|\,dz$.

Again $N=\|A_0\|>0$, since vanishing of $A_0$ would force every $X_s=0$ almost everywhere and then all bounded interval probabilities to vanish. By (LC133), $\|X_s\|^2=Nw(s)$ almost everywhere. For a maximizing sequence $v_n$ of unit vectors for $A_0$,
$$
 \int_{\mathbb R} (Nw(s)-\|X_s^*v_n\|^2)\,ds\to0.
$$
The integrands are nonnegative, so along a subsequence they tend to zero almost everywhere. On this common full-measure set the proof of (LC127) applies verbatim with $w(s)$ in place of $p_s$. Combining with (LC132) yields
$$
 w(s+d)=w(s)h(d)\quad\text{for a.e. }(s,d)\text{ with }w(s)>0,\ d\ge0,
 \qquad h(d)=\|A_d\|^2/N^2.\tag{LC134}
$$

The function $h$ is positive in a neighborhood of zero by weak continuity of $A_d$ and $N>0$. By Fubini the identity in (LC134) holds for almost every $d$ at almost every $s$ with $w(s)>0$. In particular for almost every $s$ in that set, $w$ is positive almost everywhere in an interval $(s,s+\delta)$ of fixed length. Repeating this observation at points in the last half of each interval gives positivity almost everywhere on $(s,\infty)$. Letting these initial points approach the essential infimum $a$ of the support, we obtain positivity almost everywhere on $(a,\infty)$, with $a=-\infty$ allowed provisionally.

For any $b>a$ put $T(b)=\int_b^\infty w(s)\,ds$. Equation (LC134) now gives $T(b+d)=h(d)T(b)$ for a.e. $d\ge0$. Fixing one $b$ shows that $h$ agrees almost everywhere with a positive continuous function $h_0$ on $[0,\infty)$. For every $b>a$ the identity $T(b+d)=h_0(d)T(b)$ holds for all $d\ge0$ by continuity. Consequently $h_0$ is multiplicative under addition, and tends to zero at infinity. It is $e^{-\lambda d}$ for some $\lambda>0$. A bounded tail $T$ of this form cannot extend to $a=-\infty$. At finite $a$, $T(a)=1$, giving the translated exponential law.

## Scope

Corollary 23 below extends the atomic case to laws with any atom. The atomless case without a bounded density remains open here. Ordinary reflection symmetry with no positivity assumption is not excluded. A limit of the rescaled profile could have reflected positive kernels even if (LC124) fails in the original model.

## 4. An atom rules out a continuous part

**Corollary 23. Author proof, pending review.** Under (LC124), a nonconstant law having any atom is necessarily purely atomic and hence a translated positively scaled geometric law.

Write $\rho$ for the service law, fix an atom $a$ of mass $p>0$, and write $X_a$ for the singleton operator. The argument preceding (LC126) gives $\|X_E\|^2\le\rho(E)$ for every Borel set, including for mixed laws.

For two exterior words, denote the matrix entry of the opposite-corner difference measure by $D(B)$ for a Borel set $B\subseteq\mathbb R$. These entries come from the event $u-v\in B$ with the specified exterior events. They obey $D(-B)=D(B)^*$ in matrix entries by interchanging the two opposite increments and reversing the exterior words. To see this, test a rectangle in $(u,v)$, where the operator is $X_U X_V^*$. Taking adjoints gives $X_V X_U^*$, and the identity extends by uniqueness of measures. For $B\subseteq[0,\infty)$ the corner relation gives
$$
 D(B)=p^{-1} X_a^*X_{a+B},\qquad
 \|D(B)\|\le p^{-1/2}\rho(a+B)^{1/2}.\tag{LC135}
$$
Thus the entries do define bounded operators, including for negative sets by adjunction. Put $D_0=D(\{0\})$ and $N=\|D_0\|$. We have $N>0$, for otherwise $X_a^* X_a=pD_0=0$, so both increments would have zero probability of equaling $a$, despite their minimum having positive mass there.

For every Borel $E$ of diameter at most $\delta$, integrate over the value $s\in E$ of the service in the update. When both increments are in $E$, the allowed differences form $\{0\}$ and two opposite copies of $(E-s)\cap(0,\infty)$. Consequently (LC135) yields
$$
 \|X_E\|^2\le (N+\epsilon_\delta)\rho(E),
 \qquad \epsilon_\delta=2p^{-1/2}\rho((a,a+\delta])^{1/2}\to0.\tag{LC136}
$$
The integration can first be done in entries between polynomials, then the bound extends by density.

Suppose the nonatomic part has positive mass. Take two separated bounded Borel sets $U,V$ of positive mass, with $\sup U<\inf V$, containing no atoms. Partition the real line into sets $E$ of diameter at most $\delta$, respecting $U$ and $V$, for example by splitting intervals of a fixed mesh into their intersections with $U$, $V$ and the complement. The positive sum
$$
 B_\delta=\sum_E X_E X_E^*
$$
converges in norm by (LC136) and satisfies $\|B_\delta\|\le N+\epsilon_\delta$. It converges weakly to $D_0$ as $\delta\downarrow0$, since membership of two numbers in the same cell tends pointwise to equality. This convergence holds in each word entry by bounded convergence and then for all vectors by the uniform norm bound.

Choose unit vectors $v_n$ with $\langle v_n,D_0 v_n\rangle\to N$ and choose meshes $\delta_n\downarrow0$ so that $\langle v_n,B_{\delta_n}v_n\rangle\to N$. Let $B_{U,n}$ and $B_{V,n}$ be the two subsums over cells in $U$ and $V$. By (LC136) the nonnegative deficits
$$
 (N+\epsilon_{\delta_n})\rho(E)-\|X_E^*v_n\|^2
$$
sum to $o(1)$. Hence $\langle v_n,B_{U,n}v_n\rangle\to N\rho(U)$ and $0\le B_{U,n}\le (N+\epsilon_{\delta_n})\rho(U)\,\mathrm{Id}$. This implies $B_{U,n}v_n-N\rho(U)v_n\to0$ in norm, and likewise for $V$. It follows that $\liminf_n\|B_{U,n}B_{V,n}\|\ge N^2\rho(U)\rho(V)>0$.

On the other hand, for each pair of cells $E\subseteq U$ and $G\subseteq V$,
$$
 X_E^* X_G=\int_E D(G-s)\,\rho(ds),\qquad
 \|X_E^*X_G\|^2\le p^{-1}\rho(E)\int_E \rho(a+G-s)\,\rho(ds)
$$
by the corner relation and (LC135). Summing over the disjoint $G$ and then over $E$ gives a bound of $p^{-1}\sum_{E\subseteq U}\rho(E)^2=o(1)$ for the sum of these squared norms. Here the largest cell mass in $U$ tends to zero by absence of atoms in the restricted measure. Cauchy-Schwarz and $\|X_E\|^2\le\rho(E)$ now give
$$
 \|B_{U,n} B_{V,n}\|
 \le \sum_{E\subseteq U,G\subseteq V}\|X_E\|\,\|X_G\|\,\|X_E^* X_G\|
 \longrightarrow0,
$$
a contradiction. This proves Corollary 23.
