/*
Q25. Develop a simple Naive Bayes classifier for a small dataset.
*/

prior_class(yes, 0.5).
prior_class(no, 0.5).

likelihood(yes, high, 0.8).
likelihood(no, high, 0.2).

nb_score(Class, Feat, Score) :-
    prior_class(Class, P),
    likelihood(Class, Feat, L),
    Score is P * L.

main :-
    nb_score(yes, high, SYes),
    nb_score(no, high, SNo),
    write('Score Yes: '), write(SYes), nl,
    write('Score No: '), write(SNo), nl.