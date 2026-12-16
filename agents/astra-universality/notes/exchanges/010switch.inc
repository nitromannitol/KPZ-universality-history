
\section{Switches between two fields}\label{exsec}

\step{The rule}
Fix $T\ge2$ with all coordinates in $K$ in $[-T,T]$ and
$t-s\ge1/T$. Take $m$ large, divide $[-T,T]$ equally,
and assign a source to each interval as on page one.
Use only cuts where the source changes. For $(x,s;y,t)\in K$
use the subintervals formed by these cuts strictly inside
$(s,t)$. Sum their scores and maximize over the intermediate
spatial positions in $[-m,m]$. On an interval $(u,v)$ of
length $d$ using source $U$ and endpoints $a,b$, use
\begin{equation}\label{exreg}
    \theta(m^{12}d)U(a,u;b,v)
             -(1-\theta(m^{12}d))(b-a)^2/d,\qquad
    \theta(r)=\min(1,(r-1)^+).
\end{equation}
The interpolation at very small lengths just puts the identity
at length zero. It never affects either unmixed field.
For a maximum on a graph or for a free energy, first compute
the model scores with their own rule throughout each run.
Only the joining rule at changes of source is a maximum.

This gives a continuous function on $K$. With the subdivision
fixed and lengths positive this follows by compact maximization.
At most two end intervals can shrink to zero, and the total
length stays positive. At a shrinking end the neighboring
position can be taken equal to the prescribed end. All other
terms with lengths bounded below are bounded on their compact
sets, so a maximizing choice tends to that end, by the quadratic
penalty. Uniform continuity of the remaining terms gives the
claim also when a cut enters or leaves. For fixed $m$ this is
a continuous map of the two fields in the topology of uniform
convergence on compacta. In fact a uniform input error on
$|a|,|b|\le m$, $|u|,|v|\le T$, $d\ge m^{-12}$ costs at
most $m$ times that error. It suffices to define both fields
on this larger compact.

\step{Reference}
One may use any independent $Z_n\tod\DL$. For example at
grid times $s,t\in n^{-1}\Z$ use
\begin{equation}\label{exbrown}
 Z_n(x,s;y,t)=n^{1/6}
 \left(B_n[(s+2xn^{-1/3},-sn)\to(t+2yn^{-1/3},-tn)]
     -2(t-s)\sqrt n-2(y-x)n^{1/6}\right)
\end{equation}
with standard Brownian last passage in the convention of
\citet[Theorem 1.5]{DOV}. Interpolate in times. On each fixed
compact the entries used are available for all large $n$.
The theorem gives the convergence, since interpolation
of the continuous limiting function has vanishing error
on that compact. If necessary extend to $\D$ by using the
same formula on a growing exhaustion and interpolating to zero
outside a slightly larger exhaustion. One may also choose $Z_n$
equal in law to $\DL$ throughout.

\step{Relation to other comparisons}
The starting point is the matrix of changes in
\citet[Theorem 1.1 and Section 1.1]{Wang}. There the operator
norm controls Gaussian approximation for a statistic of
independent inputs. Small norm in units of its standard deviation
would give a Gaussian at one point, whereas the one-point
landscape law at unit time is GUE Tracy--Widom
\citep[Definitions 1.2 and 10.1 and Theorem 2.3]{DOV}.
For exchanges of time intervals in an identification theorem
see \citet[Section 1, p.~10, and Section 3.2]{DZ}.

The signed trace and sum in \eqref{exswitch} and their calibration
for smooth tests are due to the independent criterion adviser
\citep{Adv}. We prove the equivalence for fields by the choice
of cuts above, including the converse, and use all bounded
Lipschitz tests even in the calibration. This removes a smoothing
power in the distance bound. The adviser's subsequent note
on blocks gives a related converse with a reconstruction
error and a sufficiently slow choice of meshes. Joining only
at changes keeps both unmixed scores exactly and yields
\eqref{exiff} on the displayed deterministic meshes.

If the topology requires simultaneous accessibility on the
underlying grid, assign the scaled score $n$ at any missing
point before interpolation. Tightness on a slightly larger
compact then forces the accessibility requirement. Any other
filling gives the same limit once this is known.

The changes are measured in a
common realization. For example if the four fields at two
switches are $z,z+a,z+b,z+a+b+c$, the mixed entry is
\[
 \{\phi(z+a+b+c)-\phi(z+a+b)\}
       +\{\phi(z+a+b)-\phi(z+a)-\phi(z+b)+\phi(z)\}.
\]
Only the first brace involves the mixed change $c$ in the score.
In a finite path maximum, resampling one site has zero effect
if some optimal path avoids that site in each environment.
For a logarithmic sum the derivative in a reward is the
fraction of mass paying it, by differentiation of the sum.
These observations alone give no bound on the signed total.

\begin{proof}[Proof of Theorem~\ref{exthm} for fields]
For a given test put $g(p)=\E b(S_p)$. If each switch has its
own probability then the expectation is affine in each of them
separately. Thus the trace and off-diagonal sum in
\eqref{exswitch} are $g'(0)$ and $g''(p)$, respectively,
counting ordered pairs. The integral formula for
$g(1)-g(0)$ proves the asserted bound. It gives in particular
\begin{equation}\label{excompare}
 \bl(\Law(Y_n|_K),\Law(\DL|_K))
 \le\mathcal E_{n,m}(K)+\bl(\Law(Z_n|_K),\Law(\DL|_K)).
\end{equation}
Here $\bl$ is the supremum over the tests on page one. No
independence among the model's own interval scores was used.
The right side of \eqref{exiff} therefore suffices. Indeed
bounded Lipschitz distance metrizes weak convergence on a
separable metric space \citep[Theorem 2.1 citing Dudley, Theorem 11.3.3]{Dud}. Compact
restrictions along a countable exhaustion give the assertion
in the local uniform topology. To see this, choose compact
sets of restrictions with summable failure probabilities.
The set satisfying all these constraints is compact by
diagonal selection, and the laws of the restrictions determine
the whole law.

\step{Necessity}
For each fixed $m$ the two fields converge jointly to independent
landscapes, by independence. The resulting fields for every
subset converge in law by the continuity already proved.
The expression \eqref{exswitch} changes by at most
$C m^2$ times the largest bounded Lipschitz distance between
corresponding subset laws. This follows by taking the triangle
inequality on the at most four expectations in a mixed change,
then averaging in $S_p$. It therefore suffices to evaluate
the test on two independent landscapes.

For a fixed choice of sources the restrictions used in different
runs are independent. Their joint law is that of the restrictions
of just one landscape on these intervals. Indeed use independence
of disjoint time increments and metric composition
\citep[Definition 10.1 and Theorem 10.9]{DOV} first on any
finite subdivision, then use countably many dense endpoints
and continuity. In that realization unrestricted joining without
\eqref{exreg} gives exactly $\DL|_K$.

We give the uniform error bounds. By
\citet[Proposition 10.6]{DOV} one may use for fixed $T$ a single random $C_T$
with moments of every order for which
\begin{equation}\label{exenv}
 \left|\DL(a,u;b,v)+(b-a)^2/d\right|
 \le C_T d^{1/3}\log^2(4r/d),\quad
    r\ge2,\quad |a|,|b|,|u|,|v|\le r,\quad d=v-u\in(0,2T] ,
\end{equation}
where $\log$ is the natural logarithm. Indeed we use the proposition on dyadic boxes. Its
constant has tail at most $c r^{12}e^{-c' w^{3/2}}$
above $w$ and the displayed logarithm there has power $4/3$.
Divide the constants by $\log^{2/3}(2r)$ and sum the tails.
For $d\le2T$ this proves \eqref{exenv}.

If the largest absolute value $r$ of any joining position
exceeds $m$, the sum of the quadratic costs is at least
$(r-T)^2/(2T)$ by Cauchy--Schwarz up to that position.
All fluctuations together are bounded by
$C_T m\log^2(4r)$, by \eqref{exenv} and the boundedness
of $d^{1/3}\log^2(2T/d)$ for $0<d\le2T$. The full score
on $K$ is bounded below by $-C'_T(1+C_T)$ with deterministic
$C'_T$. Thus the spatial restriction costs nothing
simultaneously on $K$, except with probability $O_{T,a}(m^{-a})$
for every $a$, by excluding $C_T>c_T m/\log^2(4m)$.
In the restricted problem only the first and last pieces can
use \eqref{exreg} with coefficient below one. Their total
change in uniform norm is at most
$C''_T C_T m^{-4}\log^2(4m)$ by \eqref{exenv}.

Consequently every subset law has bounded Lipschitz distance
$O_T(m^{-4}\log^2(4m))$ from the very same law.
For a constant table of laws both signed sums vanish.
Multiplication by $O(m^2)$ proves the converse.
\end{proof}
