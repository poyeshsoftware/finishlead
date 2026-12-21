# FinishLead for MATLAB and GNU Octave

Compare two discrete completion-time distributions without random sampling.
The full distribution of B minus A makes it possible to distinguish a
narrow win from a comfortable lead. Supply counts or probability masses,
including zero bins. Uses core numeric operations only.

## Start

Put finishlead.m on the path. Run help finishlead for the full signature.
Run check_finishlead to verify the arithmetic against direct enumeration
over 108 support pairs. Run demo_finishlead with a graphics-capable session
for a bar chart. Numerical tests passed in GNU Octave 7.3. MATLAB and the
interactive plot have not been independently tested.

## 1. Compare two attempts

~~~matlab
r = finishlead([0 3 1],[0 1 1]);
disp([r.aFirst r.tie r.bFirst]) % 0.375 0.5 0.125
~~~

Both players can finish in one or two turns. A finishes first with
probability 3/8. If A takes the first turn and ties therefore favor A,
the overall win probability becomes 7/8. Use this to study simplified
[backgammon](https://boardgammon.com/) races only where the two processes
are independent. Contact positions violate that assumption.

## 2. Allow for timing resolution

~~~matlab
r = finishlead([0 3 8 6 1],[0 1 3 5 7 2],1);
disp([r.aAhead r.within r.bAhead]);
~~~

For [chess](https://boardgammon.com/chess/) puzzle timing, a minute either
way may be indistinguishable. These three probabilities partition all pairs.
The strict win statistics still use zero tolerance. Both websites are
maintained by the publisher. All data in the examples are invented.

## 3. Compare against a fixed deadline

~~~matlab
r = finishlead([1 2 3 4],[0 0 1]);
disp(r.aFirst + r.tie) % 0.6
disp(r.meanLead)       % 0
~~~

The second vector represents a deadline at time 2. Finishing at time 2
counts as on time. For a lower-tail quantile, find the first index where
r.cdf reaches the desired probability and read r.margin at that index.

## Assumptions

Entry one represents time zero. Use common, equally spaced time units.
Inputs are finite nonnegative vectors with some positive weight. A scalar
represents a point mass at zero. Choose a nonnegative integer window.
The routine rescales by each vector's maximum before summing weights and
uses ordinary floating point convolution. Very small tails can underflow.
If observations are paired or censored, do not multiply their marginals.
Use the joint distribution or a censoring model instead. BSD 3-Clause.
