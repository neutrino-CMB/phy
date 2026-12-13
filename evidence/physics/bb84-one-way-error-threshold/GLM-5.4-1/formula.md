# Exact rate formula (Renner-Gisin-Krauss, quant-ph/0502064, eq. (9) + BB84 section)

Eve's conditional states (Bell parametrization lambda_1..lambda_4):
  |th0,0> = (sqrt(l1)|n1> + sqrt(l2)|n2>)/sqrt2,  |th1,1> = (sqrt(l1)|n1> - sqrt(l2)|n2>)/sqrt2
  |th0,1> = (sqrt(l3)|n3> + sqrt(l4)|n4>)/sqrt2,  |th1,0> = (sqrt(l3)|n3> - sqrt(l4)|n4>)/sqrt2
  sigma_E^0 = 1/2 P|th0,0> + 1/2 P|th0,1>,  sigma_E^1 = 1/2 P|th1,0> + 1/2 P|th1,1>

In the {nu} basis sigma_E^x is block diagonal with two rank-1 blocks
[[l1,+-sqrt(l1 l2)],[...,l2]] and [[l3,+-sqrt(l3 l4)],[...,l4]];
each block has eigenvalues {l1+l2, 0} and {l3+l4, 0}, so sigma_E^x
has spectrum {l1+l2, l3+l4, 0, 0}.

BB84 constraints: l1 = 1-2Q+l4, l2 = l3 = Q-l4, l4 in [0,Q].
Hence l1+l2 = 1-Q, l3+l4 = Q: sigma_E^x spectrum {1-Q, Q, 0, 0}.

Noisy preprocessing: U = X flipped with prob q (V omitted).
  S(E|U) = S((1-q) sE0 + q sE1)   [both halves identical spectra]
  mixture block-1 eigenvalues: (1-Q +- sqrt((1-3Q+2l4)^2 + 4(1-2q)^2 (1-2Q+l4)(Q-l4)))/2
  mixture block-2 eigenvalues: (Q +- sqrt((Q-2l4)^2 + 4(1-2q)^2 l4(Q-l4)))/2
  S(E) = -l1 log l1 - l2 log l2 - l3 log l3 - l4 log l4
  H(Y|U) = h[q(1-Q)+(1-q)Q],  H(Y) = 1

  r(Q,q,l4) = S(mixture) - S(E) - h[q(1-Q)+(1-q)Q] + 1

Paper: minimum over l4 at l4 = Q^2 (independently of q);
optimize q -> positive rate iff Q <= 0.124 (refereed RGR value).
