
\begin{proposition}\label{amarks}
\proved M's selection from Proposition~11.1 through
Corollary~11.2 holds in both conventions, with the
condition that $S_t\ge M t^\beta$ throughout the given
interval in the first convention and without it in the
sixth-power convention. Use the replacement in
\eqref{aheight} for all point moments. The second part of
M, Proposition~11.3, Proposition~12.1 including its three
crossing tests, Lemma~13.1 and Proposition~13.2 hold.
\end{proposition}

\begin{proof}
\step{Checks for the recurrent profiles}
Use M, Lemma~45.3 and Section~47, replacing its (45.3)
by \eqref{alow}. The deterministic proof on the profiles
uses (5.3)--(5.5), (8.1), the definition of $S_t$,
and the two signs and return estimates at recurrent
profiles. We verify the probabilistic steps and the
uses of point means.

At $r=6,\beta=1/4$ the required replacement for
negligibility is $\max_{h\le t}b_h\ge c_{A_0} S_t$.
Indeed if $S_t\le2A_0t^{1/4}$, then \eqref{awvol} gives
a positive lower bound on $\Var(U_t/S_t)$ and a bounded
$5/2$ moment. Hence $\E|U_t|\ge c_{A_0} S_t$ and we
can use \eqref{afreemean}. The other case follows from
the definition.

In M, (9.3) and (10.9)--(10.10), the window version
of \eqref{alow} applies at every fixed small multiple
of $s=S_t$ once the prefix and suffix tests there hold.
Indeed the lengths are comparable with $t$. Success
at loss $O(s)$ forces the existence of an interior
velocity in the windows, by the simultaneous upper
estimate of Lemma~\ref{aearly} on a whole square.
Choose the window widths sufficiently small fixed
multiples of $t$ so all velocities are interior, as
for clocks in M. In (10.9) the moving frame used when
the third slope vanishes is an endpoint of a limiting
sublevel at depth tending to zero, hence is uniformly
interior by Lemma~\ref{apressure}. In (9.3) the constants
in \eqref{alow} for the exponential term are independent
of the small multiple in the test. The other terms
tend to zero in the integral of the tail when $t$ tends to
infinity first. Thus all the required estimates on small
window losses persist. We have uniformly integrable
squares from the $5/2$ moments. The list bounds for
unusually high total variation and the upper truncation
argument of M, (10.9), use the ceiling with diameter bonus
and \eqref{awalk} just proved. At the sixth power keep
the upper truncation $R$ in M, Section~47, and remove it
after the list bound, since the $C z^{-3}$ tail there
still gives the summable dyadic cost $C n z^{-1/2}$ in
$n$-slab lists. The symmetrization of M, Lemma~45.3,
uses just uniform integrability of squares.

At any bounded number of joins of lengths comparable
with $t$, the probability that any of the capped point
moments replaces a value is $O(t^{-5})$. This holds
also for a selected window maximum since a single fixed
interior pair suffices for the lower bound. If all
links at the cell faces are desired, even $O(t^2)$
prescribed pairs give a vanishing probability. On
failure use the deterministic $O(t)$ cap for the
combined negative part, or the $O(t)$ second norm
of a greedy trial for the free negative part, giving
$o(1)$ in first mean. In subtracting other scores on
such an event, positive parts have second norm $O(t)$
by \eqref{acount}. All concatenated displacements with
fixed positive success probability at loss $O(s)$
are eligible in the minimum in \eqref{aheight}, by the
interior estimate. For the interpolation between two
displacements in M, (10.16), use \eqref{alargemean}
at the duration in question. At the fixed finite floor
the expected score is concave on the lattice interval by
planarity between starts $0,1$ and ends $y,y+1$. Thus
the expected score with our replacement is concave up to
$O(t^{-4})$ over the entire interval by comparing the
two extremes and the desired value, without summing
second differences. Changes of price act on the replacement
by the same deterministic affine change as on any score
because the replacement is made before centering.

These facts give precisely the alternatives in M,
Lemmas~9.2 and 10.1 and the subsequent return and
two-sided tests. Its count of records and the proof
of Corollary~11.2 then apply. In particular writing
$s=S_t,w=W_t$, at a retained duration we have for some
$\kappa>0$
\begin{equation}\label{achainbase}
   S_d/s+W_d/w\le C(d/t)^\kappa,\qquad 1\le d\le C_1 t,
\end{equation}
by M, (11.6), decreasing the exponent by the bounded
ratios and monotonicity down to one. Every duration
comparable with $t$ and displacement within $D w$
of the contact line has a score above $-C_D s$
with probability arbitrarily close to one by choice
of $C_D$, and above $H s$ in a fixed larger tube
with positive probability for any fixed $H$.

\step{Links to all stations}
Here is the extra check needed in the proof of M,
Proposition~46.1. Use the two dyadic chains of the
proof of Proposition~11.3 there, taking the first
length $d_0$ a power of two in
$[\log^2 t,2\log^2 t]$. At each duration $d$ end on
a grid of spacing $\lfloor c W_d\rfloor$ using a
displacement in the hull of $I_d$. For $c$ sufficiently
small this is possible by \eqref{awvol}. Starting from
all stations in moving windows of radius $D w$ gives
$O_D(t/d)$ links per duration after the first,
by M, (5.5) and \eqref{achainbase}. There are $O_D(t)$
first links. Their endpoints and all subsequent ones
lie within $C_D w$ of the original moving center by
geometric summation. All link velocities are in $I$.

Take $0<\rho<\kappa/2$ small. For a link at $d$
allow loss
\[
        L_d=C z s(d/t)^{\rho/2},\qquad z\ge1.
\]
The first link, and any link with $L_d\ge C_2 d$ for
large fixed $C_2$, can use \eqref{acheap}. For these
links the sum of the failure bounds is
$O(t\log t\, (s t^{-\rho})^{-5})$ plus a rapid error,
which tends to zero. For all others apply \eqref{alow}
to the true score using base size
$C s(d/t)^\rho$ and multiplier $z(t/d)^{\rho/2}$.
The base size dominates $2K_*S_d$ by
\eqref{achainbase}. In particular in that estimate
$a\ge c s t^{-\rho}$ and $d\ge c s t^{-\rho}$.
Summing the power terms with $w$ there equal to one,
over $O_D(t/d)$ tests per length, gives at most
\[
 C\log t\left\{t^2(s t^{-\rho})^{-1.97(r-1)}
                    +t (s t^{-\rho})^{1-.985r}\right\}
                      =o(1).
\]
This uses $\beta\ge1/(r-2)$ and strict slack in both
exponents. The exponential terms sum to at most
$C e^{-c z^\epsilon}$ by geometric spacing.
The middle connections in each chain construction have
boundedly many ends, so the preceding one-point result
and a union bound suffice. Sum the allowed losses on
a chain to get $O_D(z s)$. This proves the simultaneous
lower test at arbitrarily high fixed probability on
one whole pair of windows.

For the simultaneous high test use the three intervals
of P, Section~2. Require the simultaneous lower estimate
just proved on the outer thirds, connecting to fixed
central stations, and the single high trial on the
middle third. They are independent. We can confine
all resulting scores at once by increasing the required
gain by $s$ and using M, (4.8) with (45.8), then taking
a large enough tube. This gives the required fixed
positive probability with the original rewards,
without association of the pairs.

\step{Longer paths and nearby prices}
Use the same clipped upper calculation with diameter bonus
as in M, Proposition~46.1. For clarity the pathwise
correction after modifying a block score $R$ by
$g(R)=R+\epsilon R^+$ is at most
\[
    \max_{\text{paths at given cuts}}
      \{(1+\epsilon)\cdot\text{upper excess}
                       -\lambda S_t\cdot\text{moving diameter}\}
\]
relative to $g$ of the clipped score with that bonus,
measuring diameters in $W_t$ units. This follows from
the two slopes of $g$, including when the correction is
negative. Use \eqref{awalk} on a concatenation of paths
maximizing the corrections, at the new label, with $u$
equal to the number of slabs. This gives the three
crossing tests of M, Proposition~12.1. At the sixth power
the choices of $\delta,A_0$ need only the uniform constants
of the upper calculation in Proposition~\ref{ascaleprop}.
Apply P, Proposition~2.1, proof, to the simultaneous high
test on the true medium to obtain M, (12.2). P uses the
orientation in which the updates have independent outputs
given the current profile. The rest of M, Section~12, and
the proof of Lemma~13.1 and Proposition~13.2 are
deterministic in the sublevels, height ratios, record
counts and free variances. Their only exponent requirement
on the added term in \eqref{aheight} is $\beta<1/3$.
\end{proof}
