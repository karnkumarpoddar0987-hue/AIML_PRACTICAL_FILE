/*
Q20. Implement a Bayesian Network (Burglary-Alarm problem) to
compute joint probabilities.
*/

p_b(true, 0.001).   p_b(false, 0.999).
p_e(true, 0.002).   p_e(false, 0.998).

p_a(true, true, true, 0.95).     p_a(true, true, false, 0.05).
p_a(true, false, true, 0.94).    p_a(true, false, false, 0.06).
p_a(false, true, true, 0.29).    p_a(false, true, false, 0.71).
p_a(false, false, true, 0.001).  p_a(false, false, false, 0.999).

p_j(true, true, 0.90).   p_j(true, false, 0.10).
p_j(false, true, 0.05).  p_j(false, false, 0.95).

p_m(true, true, 0.70).   p_m(true, false, 0.30).
p_m(false, true, 0.01).  p_m(false, false, 0.99).

joint_prob(B, E, A, J, M, P) :-
    p_b(B, PB),
    p_e(E, PE),
    p_a(B, E, A, PA),
    p_j(A, J, PJ),
    p_m(A, M, PM),
    P is PB * PE * PA * PJ * PM.

main :-
    joint_prob(true, false, true, true, true, P),
    write('Joint Probability: '),
    write(P), nl.