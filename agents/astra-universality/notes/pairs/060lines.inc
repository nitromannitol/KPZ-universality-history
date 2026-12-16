
\section{The changes along prescribed lines}\label{plines}

M, Section~33, constructs a confined path of high score close
to each prescribed line. A step is marked if it reads the
region of a designated box, whether or not its data actually
change. The argument uses connections between anchors on the
line and arbitrary states within a box, including inside its
time interval. When a replacement can lower scores these
connections have to be checked after the change.

\begin{proposition}\label{plinesprop}
\proved All conclusions of M, Proposition~33.1,
hold with a randomized replacement of bounded output density.
The increase of the data themselves is omitted.
\end{proposition}
\begin{proof}
Keep the notation of that proof. In particular the row in
question consists of $K$ intervals of duration $s$, with
$K$ large within fixed bounds. A candidate box is in the
middle quarter of its interval, with moving radius $D_2 W_s$.
Set $P_K=C(1+\log K)^C$. Increase the constant and exponent
in $P_K$ in advance to pay for a fixed number of estimates
of that form below. We use the original tests on both fields
in M, the paragraph before (33.3) and that display.

\step{The law of one change}
For a level $h$ use precisely the construction in the proof
of M, (33.2). Divide the middle quarter into
$J=s/(4l)$ equal intervals of an earlier retained length
$l$, taking $J$ between $(C_3 h)^{1/\eta}$ and
$C(1+h)^{C'}$. We can require $J\ge 4$. In each of the
$J$ intervals the designated crossing between rounded
center stations uses data in a tube of radius $C_6 W_l$
about the moving center and scores at least $S_l$ on a
test of probability at least $p>0$. Choose $C_6$ fixed
as in M and $D_2$ large enough to contain these tubes.
Choose the tests to be internal existence tests for the
indicated confined crossings. Replace just the data of
each tube by an independent draw conditional on its test.
This change on one candidate has density at most $p^{-J}$
and the concatenated crossing gains at least $h S_s$.
On any deterministic time interval meeting at most three
successive small intervals in steps the output has marginal
density at most $p^{-3}$ by independence. This latter
bound is independent of $h$.

\step{Links through a changed tube}
In the changed field fix a state within distance
$(C_6+2)W_l$ of the center in one small interval, at
an arbitrary cut. Going forward, join it to the rounded
center at the end of the \emph{next} small interval.
If it is in the last small interval use the center at
time $l$ after the last face of the box. Thus the link
has duration in $[l,2l]$. Use the reflected time
prescription going backwards. Require these links
simultaneously with scores at least $-P_K S_l$ and
range at most $P_K W_l$ about the center. At a common
cut either prescription suffices.

For each small interval this requirement fails with
probability at most $K^{-40}$, for large $n$. Indeed in
the original law the estimate follows from M,
Lemma~15.1 at $l$, (17.3) and
(25.2), by the same bounded velocity argument
as for the first original test. Apply the marginal density
bound to these actual link events, separately in each
time direction. We may require the same bounds in both
fields. The events need only their indicated times.
In the original law require also the links from either
outer anchor to the corresponding center one duration $l$
outside the box, of score at least $-P_K S_s$ and range
at most $P_K W_s$. These have duration between $s/4$
and $3s/8$ and are unchanged. Use the same argument at
$s$ for all anchors allowed in M. The bounds refer to
the directed graph and to the permitted step data, with
the usual $o(W_l)$ margin. They are events on the row.

We claim that the original anchor comparison after the
change holds at cost $C P_K S_s$ for every cut state in
the enlarged candidate box. For a connection from such
a state to the later anchor take its old connection. If
a step reads a changed tube, keep the prefix before the
first such step. The discarded old suffix scores at most
$P_K S_s$ by M, (33.3). The retained prefix
therefore scores at least $-2P_K S_s$. Its end fits the
link prescription above since $R_0/W_l=o(1)$. Join to
the specified center. If it lies in the box use the
remaining designated crossings and the unchanged link
from the last face to the later anchor. Otherwise use
the extra unchanged link. The new total loss is at most
$C P_K S_s$ using $S_l\le S_s$. The reverse construction
keeps the old suffix after the last step reading a changed
tube for a connection from the earlier anchor. Ranges are
at most $C P_K W_s$ since $W_l\le C W_s$. All these paths
and the crossings used in the increment comparison stay
within the permitted tube of the prescribed line, by M,
(33.1), as $K$ grows. In particular the
connections for a selected box are unaffected by a change
on the other separated line in the same interval.

\step{Two levels and the density}
Enlarge $P_K$ by a fixed factor in the numerical
comparisons of M to cover these costs. Use $h_1=P_K^2$,
then the cap $B_1$, $h_2=20 B_1$ and the cap $B_2$ of
M, (33.4). The same estimate follows by the
full density $p^{-J}$ and the diameter tail. The levels,
caps and the numbers $J$ are bounded by fixed powers
of $1+\log K$. Hence the union bound for the link tests
with error $K^{-40}$ suffices over all candidates, both
levels and all their small intervals, even though the
levels were chosen after the constants in those tests.
Keep the two original bounds and require that with
conditional probability at least $1/2$ all individually
generated changes have their link and cap conclusions.
This gives the required input probability by Markov's
inequality. Use the uniform mixture over lists of disjoint
candidates of M. The conditional draws for a fixed list
are independent, and the output density is bounded by
$\exp(C K(1+h_2)^{C'})$, including on inputs failing
the tests. No list is selected as a function of the
input in this change of law.

The rest of M, Proposition~33.1, now applies.
In (33.5) use the new connections at
the last marked step in an earlier interval. In
(33.7) use the new connections at both ends.
Old pieces between groups read no designated boxes, as
before. Their scores have precisely the bounds
(33.3), including the comparison of pieces
crossing from one line to the other. The two levels
therefore allow the tracking construction of M on each
line. At least one list works on the joint success event,
which suffices for the uniform mixture.
\end{proof}

\subsection{Use in the exterior comparison}

\proved The proof in M, Sections~34--35, requires no
further order hypothesis. To specify this point, replace
the word increasing in the statement of Proposition~34.1
and the use of the resulting operation $\Xi_r$ by the
bounded density conclusion of Proposition~\ref{plinesprop}.
In M, Lemma~34.2, the lower bound via the four
line crossings uses the initial prefix up to $-2$, the
suffix from $2$, and connectors in $[-1/2,1/2]$. These
three parts are unchanged since every designated box
is strictly inside one of the four rows. The remaining
lower estimates come from the new prescribed lines.
For upper estimates every piece between consecutive
removed pieces reads no changed data. The comparison
using the wrong incoming line and the restoration of
the middle are in the old data. The matching of prices
uses common data on the two bands of (34.10),
also disjoint in time from all the changes. Thus the
same choices give all comparisons for the four assignments,
simultaneously over admissible fillings. In M,
Lemma~35.2 and Theorem~35.1 the
requirements on larger radii are preserved by the
separate test (35.6), using only locality,
the row laws and the bound (35.5). Neither
a sign of the change in the maxima nor preservation
of any other old connections is used.

