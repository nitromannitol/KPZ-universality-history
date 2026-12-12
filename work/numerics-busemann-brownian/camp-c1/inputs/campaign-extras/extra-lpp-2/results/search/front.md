# An exact algebraic test for a physical-time front

**Status at 23:57 UTC.** Exploratory route for an alternative law. No stationary infinite-volume model has been obtained yet. This note concerns the continuous-time corner growth front on a ring and its local equations.

Give every site an i.i.d. phase-type holding time after its two incoming neighbors have completed. A transient state starts with row law $\alpha$, has subgenerator $Q$ and exit rates $t=-Q\mathbf1$. Code a front by a cyclic binary word. The active pairs $10$ are replaced by single colored letters $X_a$, with $a$ the current phase. Unpaired $1,0$ are called $D,E$. The only forbidden adjacency in the resulting cyclic word is $DE$. The active pair $10$ flips to $01$ at absorption, and newly active pairs start with independent law $\alpha$.

Use the same symbols for matrices in candidate word weights given by traces. Set
$$
 R=\sum_b t_b X_b,\qquad Y_a=-\sum_b Q_{ba} X_b,\qquad Y_E=Y_D=0.
$$
In the forward balance equation for a word, the phase generator contributes the negative sum of the traces with $Y_a$ in place of a single $X_a$. Inverse flips arise exactly at the following neighboring pairs. Each occurrence contributes the trace with that pair replaced by the indicated matrix.
$$
 ED\mapsto R,\qquad X_aD\mapsto\alpha_a D R,\qquad
 E X_c\mapsto\alpha_c R E,\qquad
 X_a X_c\mapsto\alpha_a\alpha_c D R E.
$$
Indeed a resulting $01$ can straddle precisely these pairs in the contracted word. Its left bit is part of a newly active pair if it belongs to $X_a$ and similarly on its right. Undoing the flip recovers the corresponding one, two or three letters. The outside matching of $10$ is unchanged. Use rings of at least five bits so all these neighborhoods have distinct positions.

A sufficient finite matrix product test is as follows. For each letter $i$ with matrix $M_i$ choose $A_i,B_i$ with $A_i-B_i=Y_i$. Require $A_i M_j-M_i B_j$ to equal the replacement matrix above when the pair occurs, and zero on all other allowed pairs. The sum over all cuts then telescopes by cyclic trace. If the candidate trace weights are nonnegative and have positive sum in the sector, this gives a stationary distribution on that sector.

A convenient subcase uses $A_D=B_D=DU$, $A_E=B_E=EV$ with $[D,U]=[E,V]=0$ and $A_a=X_a V$, $B_a=U X_a$. Write $W=V-U$. The conditions reduce to
$$
 \begin{gathered}
 X_a V-U X_a=-\sum_b Q_{ba} X_b,\qquad R=E W D,\\
 X_a=\alpha_a DE+N_a,\qquad WN_a=N_a W=0.
 \end{gathered}
$$
This follows by testing $ED,X_aD,E X_a$ first and substituting into the fourth equation. In particular the phase equation becomes
$$
 \alpha_a D W E+[N_a,U]=-\sum_b Q_{ba}(\alpha_b DE+N_b).
$$
The other allowed pairs have zero replacement by the commutations. If $D,E$ are invertible this subcase is forced within the indicated two-letter cancellation test. A nontrivial solution would have to do more than realize stationary ring weights. One must obtain an infinite front with a spatial invariance principle, construct the stationary LPP heights, identify the corrector with a directional point-to-point cocycle and check the direction and the limit along horizontal edges.

## An obstruction for the invertible two-letter test

**Proposition.** For a genuinely nonexponential phase-type holding time, the two-letter cancellation test with finite matrices and invertible $D,E$ cannot give nonnegative trace weights of positive sum on a ring with at least five bits and at least two bits of each kind.

**Proof.** The zero replacement pairs $DD,EE$ give the commutations after defining $U=D^{-1}A_D,V=E^{-1}A_E$. The pairs $D X_a,X_a E$ then force $B_a=U X_a$ and $A_a=X_aV$. Consequently $ED$ gives $R=E W D$, and $X_aD,E X_a$ give $N_a W=W N_a=0$ by cancellation of $D,E$. Define the survival function and weighted matrices
$$
 h(s)=\alpha e^{sQ}\mathbf1,\qquad X(s)=\sum_a (e^{sQ}\mathbf1)_a X_a.
$$
The phase equation gives $X'(s)=U X(s)-X(s)V$, so $X(s)=e^{sU} X(0)e^{-sV}$. In addition $X(s)W=h(s)DEW$ and $WX(s)=h(s)WDE$. Sandwiching $e^{sU} X(0)e^{-t V}$ between two copies of $W$ therefore gives
$$
 h(t)\,W e^{(s-t)U} D E W=h(s)\, W D E e^{(s-t)V}W\qquad(s,t\ge0).
$$
If $WDEW$ has any nonzero entry, that entry on the right after removing the scalar remains nonzero at $s=t+u$ for $u\ge0$ small. Thus $h(t+u)/h(t)$ is independent of $t$ for each such $u$. Differentiating at $u=0$ gives $h'(t)=h'(0)h(t)$, forcing an exponential law since $h(0)=1$ and the holding time is proper.

In the nonexponential case this yields $WDEW=0$ and hence $R^2=0$. Every stationary distribution on the finite front gives positive mass to a configuration with two consecutive contracted letters $X_a X_b$ with $t_a t_b>0$. Indeed the underlying swaps $10\to01$ on the ring can reach any binary configuration with the given bit counts. To see this, the undirected adjacent-swap graph is connected, and each vertex has equally many outgoing and incoming edges by equality of the numbers of $01$ and $10$. Every swap can occur next with positive probability by advancing the chosen phase to an absorbing transition and keeping the others fixed. Thus the binary word can reach one containing $1010$. With positive probability both active pairs advance to phases with positive absorption rate before either absorbs. Such a state is therefore accessible from every starting state, allowing phases to depend on the start. Since the state space is finite the set of such states has positive stationary probability. Unreachable phases may throughout be removed, or one can assume the usual transient subgenerator on the full phase space.

Fix all other letters of a word of positive stationary mass in this set and sum the proposed trace weights over $a,b$ with coefficients $t_a t_b$. The result is positive by nonnegativity, but cyclicity makes it a trace with a factor $R^2=0$. This contradiction proves the proposition. $\square$

This obstruction concerns the stated matrix cancellation test only. It does not rule out other spatial invariant measures, singular auxiliary matrices, or a Brownian limit. In particular, it cannot be used as a negative solution of the LPP question.
