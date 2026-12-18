/*
Q28. Demonstrate the Bias-Variance tradeoff by testing a classifier with
varying thresholds/constraints.
*/

threshold_error([], _, 0).
threshold_error([X-Y|Rest], T, Err) :-
    Pred is (X >= T -> 1 ; 0),
    Mis is (Pred =:= Y -> 0 ; 1),
    threshold_error(Rest, T, RestErr),
    Err is Mis + RestErr.

main :-
    Dataset = [2-0, 4-0, 6-1, 8-1, 9-1],
    threshold_error(Dataset, 5, E1),
    threshold_error(Dataset, 7, E2),
    write('Error at threshold 5: '), write(E1), nl,
    write('Error at threshold 7: '), write(E2), nl.