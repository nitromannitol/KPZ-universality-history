# Attempts and their scope

This record distinguishes an invalid inference from an open estimate. The current target is in [checkpoint.md](checkpoint.md).

## Maximum speed does not determine the score

**Proved obstruction.** For ordinary deposition, the fastest trip through $n$ new columns reaches the $n$th at time $S_n$ equal to a sum of $n$ independent mean-one exponentials. The score need not be zero. Go right at the first possible times and take every vertical mark in the current column until moving. On each leg the joint law of the duration and the number of vertical marks is that of $E$ and a Poisson count of parameter $E$, for $E$ exponential with mean one. These pairs are independent by restarting the clocks. The score divided by $n$ tends to one almost surely. It can be improved even without delaying the front. On a pair of successive legs, suppose that after entering the second column there is one more arrival there and there are three arrivals at the previous column before this extra arrival, all before the next move. This has a fixed positive probability. Delaying the first lateral move to that extra arrival earns at least two extra vertical marks with the same final arrival. Use disjoint pairs. Thus counting lateral moves alone, and even counting stays on the earliest path, misses the optimum by linear order. This does not determine the limiting boundary value.

**Numerical.** [The ring calculation](notes/tilts.c) compares affine tilts. The outputs [for the standard reward](notes/tilts.txt) and [for unit lateral reward](notes/tilts1.txt) use $65536$ columns. The last row per time starts at a tilt of $10^9$ and reports the constant part after subtracting the nearest multiple of that tilt. The evidence is compatible with a smaller growth rate near the edge than at zero velocity. It is not a bound on the shape.

