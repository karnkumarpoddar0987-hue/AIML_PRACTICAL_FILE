/*
Q26. Apply Min-Max Scaling and Standardization techniques to numerical data.
*/

minmax_scale(List, Scaled) :-
    min_list(List, Min),
    max_list(List, Max),
    Range is Max - Min,
    findall(S, (member(X, List), S is (X - Min) / Range), Scaled).

mean(List, M) :-
    sum_list(List, Sum),
    length(List, N),
    M is Sum / N.

standardize(List, StdList) :-
    mean(List, M),
    findall(D2, (member(X, List), D2 is (X - M) ** 2), SqDiffs),
    mean(SqDiffs, Var),
    Sd is sqrt(Var),
    findall(Z, (member(X, List), Z is (X - M) / Sd), StdList).

main :-
    Data = [40, 55, 70, 85, 95],
    minmax_scale(Data, MM),
    standardize(Data, SD),
    write('Min-Max: '), write(MM), nl,
    write('Standardized: '), write(SD), nl.