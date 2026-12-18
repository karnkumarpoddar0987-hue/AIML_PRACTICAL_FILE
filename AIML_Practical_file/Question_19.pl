/*
Q19. Calculate conditional and posterior probabilities using Bayes'
Theorem for a diagnostic scenario.
*/

bayes_posterior(PD, PPosGivenD, PPosGivenNotD, Posterior) :-
    PNotD is 1 - PD,
    PPos is (PPosGivenD * PD) + (PPosGivenNotD * PNotD),
    Posterior is (PPosGivenD * PD) / PPos.

main :-
    bayes_posterior(0.01, 0.95, 0.05, Post),
    write('Posterior Probability: '),
    write(Post), nl.