/*
Q24. Implement Alpha-Beta Pruning to improve the efficiency of
Min-Max search on a game tree.
*/

alpha_beta(leaf(V), _, _, _, V) :- !.
alpha_beta(max_node(Children), Alpha, Beta, Depth, Val) :-
    ab_max(Children, Alpha, Beta, Depth, -1000000, Val).
alpha_beta(min_node(Children), Alpha, Beta, Depth, Val) :-
    ab_min(Children, Alpha, Beta, Depth, 1000000, Val).

ab_max([], _, _, _, Acc, Acc) :- !.
ab_max([C|Cs], Alpha, Beta, Depth, Acc, Val) :-
    D1 is Depth + 1,
    alpha_beta(C, Alpha, Beta, D1, V),
    Acc1 is max(Acc, V),
    Alpha1 is max(Alpha, Acc1),
    (Beta =< Alpha1 -> Val = Acc1 ; ab_max(Cs, Alpha1, Beta, Depth, Acc1, Val)).

ab_min([], _, _, _, Acc, Acc) :- !.
ab_min([C|Cs], Alpha, Beta, Depth, Acc, Val) :-
    D1 is Depth + 1,
    alpha_beta(C, Alpha, Beta, D1, V),
    Acc1 is min(Acc, V),
    Beta1 is min(Beta, Acc1),
    (Beta1 =< Alpha -> Val = Acc1 ; ab_min(Cs, Alpha, Beta1, Depth, Acc1, Val)).

main :-
    Tree = max_node([
        min_node([leaf(3), leaf(5)]),
        min_node([leaf(2), leaf(9)])
    ]),
    alpha_beta(Tree, -1000000, 1000000, 0, Val),
    write('Alpha-Beta Value: '),
    write(Val), nl.