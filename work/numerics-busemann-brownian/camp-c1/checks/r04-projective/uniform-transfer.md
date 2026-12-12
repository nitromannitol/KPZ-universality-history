# Uniform transfer between the antidiagonal and an axis

Use the uniform model and notation $t=t_*,u=e_1-e_2$, $p_r(i)=(i,r-i)$, $\mu$, $S_m$, $A_r(i,j)$ of [Theorem 6](antidiagonal.md). Set $\rho=t/(1-t)$ and $q=1-t$. The processes below are step functions. Call a sequence of laws on $D[0,1]$ continuously tight if it is tight and all subsequential limits are supported on continuous paths. Equivalently for these processes starting at zero, the supremum norms are bounded in probability and for every $\epsilon>0$ the probability that the modulus on intervals of length at most $\delta$ exceeds $\epsilon$ has upper limit tending to zero as $\delta\downarrow0$.

## Theorem 13. Equivalence of continuous tightness

Author proof using [01, (M1) to (M3)](../../results/01-moments/proof.md), [05, (B7)](../../results/05-slab/proof.md) and [09, (L1)](../../results/09-labels/proof.md), with their stated hypotheses and preprint inputs. Consider the two sequences
$$
 \mathcal A_N(s)=N^{-1/2} A_0(0,\lfloor Ns\rfloor),\qquad
 \mathcal X_N(s)=N^{-1/2} S_{\lfloor Ns\rfloor}\qquad(0\leq s\leq1)\,.
$$
Continuous tightness for either sequence implies it for both and gives the following two approximations in the original environment.
$$
 \begin{aligned}
 N^{-1/2}\max_{0\leq i\leq N}
 |S_i-A_N(\lfloor tN\rfloor,i+\lfloor t(N-i)\rfloor)|
 &\longrightarrow0 \quad\text{in probability},\\
 N^{-1/2}\max_{0\leq i\leq N}
 |A_0(0,i)-S_{i+\lfloor\rho i\rfloor}|
 &\longrightarrow0 \quad\text{in probability}.
 \end{aligned}\tag{T1}
$$
Consequently, for every $\sigma\geq0$,
$$
 \mathcal A_N\ \Longrightarrow\ \sigma W
 \quad\Longleftrightarrow\quad
 \mathcal X_N\ \Longrightarrow\ \sqrt q\,\sigma W
 \qquad\text{in }D[0,1]\,.\tag{T2}
$$
No uniform integrability of the scaled maxima of the assumed process is required.

The proof compares a stationary characteristic increment with a tilted ordinary maximum over the same terminal line. Fresh weights give subgaussian concentration for the ordinary maximum. A translation to a disjoint tube shows that its centered fluctuation is small in the diffusive normalization. Its mean is also small by additivity of the stationary characteristic increment at two successive lengths and a telescoping argument. To handle all starting levels simultaneously, we first control a maximum over a line of starts and then partition every time interval into aligned dyadic intervals.

## Proof

**Step 1. Two choices of time and space, proved.** We give the argument for two coordinate systems, indexed below by $a$ and $h$. For a lattice site $x$ the time coordinate is $r=x_1+x_2$ in case $a$ and $r=x_2$ in case $h$. In both cases the spatial coordinate is $i=x_1$. Let
$$
 x_a(r,i)=p_r(i),\qquad x_h(r,i)=(i,r),\qquad
 \lambda_a=t,\qquad \lambda_h=\rho\,.
$$
Use a fixed choice of the coordinates for Steps 1 to 5, omitting the subscript. Write $C_r(i,j)=B(x(r,i),x(r,j))-\mu\cdot(x(r,j)-x(r,i))$. Its process of sums along the line has the law of the signed antidiagonal process in case $a$ and the horizontal process in case $h$. We assume continuous tightness for this line process. By stationarity and time rescaling it gives continuous tightness on every interval of length $K N$ with the same $\sqrt N$ normalization, for every fixed $K$ and every deterministic spatial origin and time.

For a start $x=x(r,i)$ and time length $n\geq1$ define $y_k=x(r+n,i+k)$. In case $a$ take $0\leq k\leq n$ and $G_n(x,k)=L(x,y_k)$. In case $h$ take $k\geq0$ and
$$
 G_n(x,k)=L(x,y_k-e_2)+\omega_{y_k-e_2}\,.
$$
The latter requires first arrival on the terminal row with a final vertical step. In both cases the last weight is omitted. Put $k_0=\lfloor\lambda n\rfloor$ and
$$
 \begin{aligned}
 R_n(x,k)&=G_n(x,k)-\mu\cdot(y_k-x),\qquad U_n(x)=\max_k R_n(x,k),\\
 H_n(x)&=B(x,y_{k_0})-\mu\cdot(y_{k_0}-x)
       =\max_k\{R_n(x,k)+C_{r+n}(i+k,i+k_0)\}\,.
 \end{aligned}\tag{T3}
$$
The last identity follows by domination, additivity and recovery, using finite entrance to the terminal row in case $h$ by (M1). Put $H_0=U_0=0$. The ordinary maximum in case $h$ is finite and attained. More precisely for $k\geq C_1 n$,
$$
 \mathbb P\{R_n(x,k)>-c_1(k+n)\}\leq C e^{-c(k+n)}\,,\qquad
 \mathbb P\{\text{some optimizer of } U_n(x)\text{ has displacement }>K\}
 \leq C e^{-cK}\quad(K\geq C_2 n)\,.\tag{T4}
$$
Indeed $G_n(x,k)\leq L(x,y_k)$, and the tangent deficit for the displacement $(k,n)$ is at least $(k-t(k+n))^2/(k+n)$ by (M2). For $k$ a large multiple of $n$ the deficit is at least a positive constant times $k+n$. Apply (M3). The vertical path gives $U_n(x)\geq-\mu_2 n$, so a union bound proves the second inequality after increasing the multiple. We may use (T4) with the obvious zero probability for $K\geq C_2n$ in case $a$. These inequalities and bounded weights give $\|U_n(x)\|_b\leq C_b n$ for every fixed $b\geq1$.

**Step 2. Tubes and the common terminal profile, proved under the tightness hypothesis.** Fix $C_3>C_2+2+\rho$. Let $\bar U_n$ be the restriction in case $h$ to $k\leq\lfloor C_3 n\rfloor$ and the unrestricted maximum in case $a$. Then
$$
 \|\bar U_n(x)-U_n(x)\|_b\leq C_b e^{-c_b n}\qquad(b\geq1)\tag{T5}
$$
by (T4), Hölder and the deterministic linear bound on the restriction. Changing all weights on one original antidiagonal level changes $\bar U_n(x)$ by at most one. There are at most $(C_3+2)n$ such levels. The same bound applies to the maximum of absolute values of $\bar U_n$ over any interval of at most $n+1$ consecutive starts at one time, with at most $(C_3+3)n$ original antidiagonal levels in total. This counting also applies in case $h$ where the initial levels vary with the spatial index. The bounded-differences inequality yields, for either quantity denoted $D_n$,
$$
 \mathbb P(|D_n-\mathbb E D_n|>z\sqrt n)\leq 2e^{-c z^2}\qquad(z>0)\,.\tag{T6}
$$

There is $b_n=\lceil C_4 n^{3/4}\log^{1/4}(2n)\rceil$ such that, except with probability $O(n^{-12})$, all paths optimizing $U_n(x)$ stay within
$$
 |i'-i-\lambda(r'-r)|\leq b_n
$$
at their vertices $x(r',i')$. To verify this first restrict the endpoints as in (T5), losing an exponentially small probability. For each possible vertex $x'$ on a path and terminal point $y_k$, compare the centered weight of any path through $x'$ with $L(x,x')+L(x',y_k)-\mu\cdot(y_k-x)$. All ordinary passage terms are within $C\sqrt{n\log(2n)}$ of the corresponding shapes outside probability $O(n^{-12})$ by (M3) and a polynomial union bound. The tangent deficit to $x'$ costs at least $c|i'-i-\lambda(r'-r)|^2/n$ by (M2), since in the two coordinates the characteristic discrepancy in the original displacement is respectively $i'-i-t(r'-r)$ and $q(i'-i-\rho(r'-r))$. The rest has nonnegative deficit. For the lower bound at the anchor, the shape of the displacement to $y_{k_0}$ in case $a$, or to $y_{k_0}-e_2$ in case $h$, differs from its tangent by $O(1)$ by interior local Lipschitz continuity. Thus on the same event $U_n(x)\geq-C\sqrt{n\log(2n)}$ for large $n$. The tube conclusion follows by increasing $C_4$. The argument at the endpoint also gives
$$
 R_n(x,k)-U_n(x)\leq -c |k-k_0|^2/n\qquad
 (|k-k_0|\geq b_n,\ k\leq C_3 n)\,.\tag{T7}
$$

For any fixed $K<\infty$ and fixed time $r$, in either coordinate system the common terminal profile gives
$$
 \max_{|i|\leq Kn}|H_n(x(r,i))-U_n(x(r,i))|
   =o_{\mathbb P}(\sqrt n)\,.\tag{T8}
$$
Indeed (T7) holds simultaneously by a union bound. In case $h$ the stationary first-entrance displacement also stays below $C_3n$ for all these starts except with probability tending to zero. Otherwise the horizontal fraction of the recovering path at a step $j\geq C_3 n$ on its entrance to the terminal row is at least $C_3/(C_3+1)>t$. Apply 09, (L1) using the fact $E_t=\{t\}$, summing over $j$ and starts. Use the recovering optimizer in (T3). On the common terminal line the maximum of all profile differences needed here is $O_{\mathbb P}(\sqrt n)$ by tightness. Therefore for every fixed $\delta>0$ both the ordinary and recovering displacements are within $\delta n$ of $k_0$ with probability tending to one, uniformly over these starts. On this event the difference of the two maxima is bounded in absolute value by the modulus of the one profile for distances at most $\delta n$ on an interval of length $O_K(n)$. Letting $\delta$ decrease proves (T8).

**Step 3. Removing the deterministic bias, proved under the tightness hypothesis.** Choose two starts $x=x(r,0)$ and $x'=x(r,2b_n+1)$. Their maxima restricted to their own deterministic tubes are independent and identically distributed by disjointness, and agree with $U_n(x),U_n(x')$ with probability tending to one. The restricted sets are nonempty for large $n$, for example by following the rounded characteristic and using a last vertical step in case $h$. The restrictions are bounded by $Cn$ since the tube also restricts $k$. Additivity gives
$$
 H_n(x)-H_n(x')=C_r(0,2b_n+1)-C_{r+n}(k_0,k_0+2b_n+1)\,.
$$
After division by $\sqrt n$ this tends to zero in probability by the line modulus, as $b_n=o(n)$. It follows by (T8) that the difference of the two tube maxima divided by $\sqrt n$ tends to zero in probability. Its squared values are uniformly integrable, since each centered restricted maximum satisfies (T6) by the same bounded-differences argument. Independence therefore gives variance $o(n)$ for either tube maximum. The tube failure probability $O(n^{-12})$ and the fourth moment of $U_n$ imply $\operatorname{Var}(U_n)=o(n)$ as well.

Write $a_n=\mathbb E U_n(x)$, independent of $x$. We now have $H_n(x)-a_n=o_{\mathbb P}(\sqrt n)$. Additivity at the anchor after $n$ steps gives
$$
 H_{2n}(x)=H_n(x)+H_n(y_{k_0})+O_{\mathbb P}(1)\,,
$$
because the two terminal anchors differ by at most one unit on their common terminal line. Hence $a_{2n}-2a_n=o(\sqrt n)$ as a deterministic sequence. We also have $a_n=o(n)$ by the ordinary bounds of Step 2, (T4) and the moment bound. Telescoping $a_{2^j n}/(2^j n)$ to infinity yields
$$
 \frac{|a_n|}{\sqrt n}
 \leq \sum_{j\geq0} 2^{-1-j/2}
 \frac{|a_{2^{j+1}n}-2a_{2^j n}|}{\sqrt{2^j n}}
 \ \longrightarrow\ 0\,.
$$
This argument uses no bound on a scaled moment of the assumed line process.

**Step 4. Uniform ordinary control, proved under the tightness hypothesis.** For $0\leq i\leq n$ the field $H_n(x(0,i))$ differs from its value at the origin by a difference of the two profile sums on the initial and terminal lines. Thus its scaled modulus is tight with continuous limits. By Step 3 each fixed mesh value divided by $\sqrt n$ tends to zero in probability. Taking a finite mesh and then decreasing the mesh size gives uniform convergence to zero in probability on these starts. By (T8) this holds for $U_n$ as well. Put
$$
 Y_n=\max_{0\leq i\leq n}|\bar U_n(x(0,i))|\,.
$$
Then $Y_n/\sqrt n\to0$ in probability by (T5), and this convergence holds in every finite $L^b$ by (T6). Indeed tightness forces the centered offsets $\mathbb E Y_n/\sqrt n$ to be bounded using (T6), giving bounded moments of every order and uniform integrability.

Fix any $K_0<\infty$. We claim
$$
 \max_{\substack{x\in[-K_0 N,K_0 N]^2\cap\mathbb Z^2\\ 0\leq n\leq N}}
 |U_n(x)|=o_{\mathbb P}(\sqrt N)\,.\tag{T9}
$$
Choose a larger fixed box $[-K N,K N]^2$ for the intermediate points below. The dynamic programming identity is
$$
 U_{s+h}(x)=\max_k\{R_s(x,k)+U_h(x(r+s,i+k))\}\,.
$$
In case $h$ as coordinate system this uses the first entrance to every row being crossed. For the upper bound on any partition, decompose an optimizing path into its consecutive pieces and bound each centered reward by its own point-to-line maximum. For the lower bound successively concatenate paths optimizing these individual maxima.

In case $a$ all intermediate points stay in the larger box for $K>K_0+2$. In the horizontal case take an event of probability tending to one on which for every start in the larger box and every $1\leq h\leq N$ all optimizing displacements are at most $C_2 h+C_5\log(2N)$. This follows by (T4) and a union bound, taking $C_5$ large. The upper path then has total displacement at most $C_2 N+C_5\log(2N)$. In the lower comparison we will use at most $2(1+\log_2 N)$ pieces. Their total displacement is bounded by $C_2 N+O(\log^2(2N))$ by induction over the pieces, so $K>K_0+C_2+3$ suffices at all large $N$. This fixes $K$ before taking the union bound.

Partition each time interval $[r,r+n)$ into maximal aligned dyadic subintervals, i.e. intervals $[j h,(j+1)h)$ for $h=1,2,4,\dots$ contained in $[r,r+n)$ whose dyadic parents are not contained in it. There are at most two at each length since any such parent crosses one boundary, and the subintervals cover the integer steps. Let $D_{N,h}$ be the maximum of $|U_h(x)|$ over all starts in the larger box whose time is a multiple of $h$. The two comparisons just proved bound the left side of (T9) by $2\sum_{h\leq N} D_{N,h}$ over dyadic $h$ on the good event.

For $h<C_6\log(2N)$ this sum is $O(\log^2(2N))$ there, by the displacement bound and bounded weights. For $h\geq C_6\log(2N)$ the maxima can be replaced by $\bar U_h$ with probability tending to one uniformly over the box and lengths, by (T4) for sufficiently large $C_6$. Denote the resulting maxima by $\bar D_{N,h}$. They are bounded by maxima of at most $C_K(N/h)^2$ variables each distributed as $Y_h$, since there are $O_K(N/h)$ starting times and the spatial starts on each time can be covered by $O_K(N/h)$ intervals of length $h$. By the subgaussian bound (T6), union and integration,
$$
 \mathbb E\bar D_{N,h}\leq \mathbb E Y_h+C_K\sqrt{h\log(2N/h)}\,.
$$
For $N/h$ bounded these expectations are $o(\sqrt h)$ by summing $\mathbb E Y_h$ directly. Index the dyadic lengths in descending order $h=2^{\lfloor\log_2 N\rfloor-j}$. The expectations divided by $\sqrt N$ tend to zero for every fixed $j$ and are bounded by $C_K 2^{-j/2}\sqrt{1+j}$ throughout. Dominated convergence of the series proves (T9).

**Step 5. Common terminal time and the two implications, proved under the tightness hypothesis.** Consider starts with time $r_i$, spatial coordinate $i$ and length $n_i$ where $0\leq i,n_i\leq N$, all ending at the same time $R=r_i+n_i$ and all starts in a fixed multiple of the box of size $N$. Then
$$
 \max_i |H_{n_i}(x(r_i,i))|=o_{\mathbb P}(\sqrt N)\,.\tag{T10}
$$
To see this, all ordinary displacements and the particular stationary displacements can be restricted to $k\leq C_3N$ except on an event of probability tending to zero by (T4) and the same use of 09 as in Step 2. For every fixed $\delta>0$ any displacement differing from its anchor by at least $\delta N$ costs a tangent deficit at least $c\delta^2 N$ by (M2), since the displacement has total length $O(N)$. By (M3) and a polynomial union bound, the ordinary rewards for all such endpoints are at most $-c\delta^2 N+C\sqrt{N\log(2N)}$ with probability tending to one. The anchor rewards are at least $-C-C\sqrt{N\log(2N)}$ by the same comparisons as in Step 2, including bounded lengths after adjusting $C$. Since the common terminal profile has oscillation $O_{\mathbb P}(\sqrt N)$ on the required interval, both ordinary and recovering maximizers are within $\delta N$ of their anchors with probability tending to one. Therefore $\max_i|H_{n_i}-U_{n_i}|=o_{\mathbb P}(\sqrt N)$ by the terminal modulus, as in (T8). Apply (T9) to conclude (T10).

With case $a$ and $\mathcal A_N$ continuously tight, use $x=ie_1$, $n_i=N-i$ and $R=N$. Formula (A9) in Theorem 6 and (T10) give the first line of (T1). By stationarity and the deterministic time change at speed $q$, this proves continuous tightness of $\mathcal X_N$ and the forward implication of (T2). With case $h$ and $\mathcal X_N$ continuously tight, use $x=(i,-i)$, $n_i=i$ and $R=0$. Additivity gives exactly
$$
 A_0(0,i)= S_{i+\lfloor\rho i\rfloor}-H_i((i,-i))\,.
$$
Now (T10) gives the second line of (T1), continuous tightness of $\mathcal A_N$ and the reverse implication of (T2), using time speed $1+\rho=1/q$. The integer roundings cost at most a bounded number of mesh steps and hence vanish by continuous tightness. This completes the proof. $\square$

## Scope

This gives a transfer from a functional limit or continuous tightness for one line. It proves neither of those hypotheses for the selected model. The argument also shows that either hypothesis of continuous tightness forces (T9) for both ordinary maxima, with no projected estimate or variance lower bound used.
